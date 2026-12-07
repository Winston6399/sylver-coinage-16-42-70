"""Layered game search using sorted normalized ideals of the even half.

The result for the parent is settled when a winning odd move is found.
A finite failure to find one is reported with its tested bound.
"""
import argparse
from array import array
import ctypes as C
import gzip
import json
import mmap
from pathlib import Path
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from ideal_index import halves, gap_mask, IdealIndex, adjoin


class Arena(C.Structure):
    _fields_ = [(key,C.c_void_p) for key in (
        "halves","ideals","offset","table","roots","earliest","even_next","active","hash_base","layers"
    )] + [(key,C.c_uint) for key in ("groups","states","mask","radius")] + [("imported",C.c_void_p)]


def group_layout(dll,h):
    if hasattr(dll,"set_layer_columns"):
        width=dll.set_layer_columns()
        if h<=0 or h.bit_length()>width or (h>>8)&1:
            raise ValueError("column layers need 8 in the half and Frobenius below 256")
        groups=sorted(halves(h),key=lambda g:(g.bit_count(),g))
        lane=((1<<width)-1)//255
        keys=array("Q",(sum((g & (lane<<r)).bit_count()<<(8*(r-1))
                            for r in range(1,8)) for g in groups))
        return width,groups,keys
    if h<=0 or h.bit_length()>128:raise ValueError("half Frobenius number outside 1..127")
    if hasattr(dll,"set_shape"):
        dll.set_shape.argtypes=[C.c_uint64,C.c_uint64]
        width=dll.set_shape(h&((1<<64)-1),h>>64)
    else:width=64 if h.bit_length()<=63 else 0
    if not width:raise ValueError("compile with -DSPARSE -mbmi2 for this domain (at most 63 gaps)")
    actual=sorted(halves(h),key=lambda g:(g.bit_count(),g))
    if width==64:return width,actual,array("Q",actual)
    coords=[d for d in range(h.bit_length()) if h>>d&1]
    packed=array("Q",(sum(1<<j for j,d in enumerate(coords) if g>>d&1) for g in actual))
    return width,actual,packed


def search(libpath, h, top, report=None, checkpoint=None, discoveries=None, reuse=None,
           watch=(), hits=None, backing=None, all_odd=False, workers=1, save_every=10,
           resume_odd=None, even_odd_rows=()):
    if resume_odd and (not all_odd or reuse):
        raise ValueError("an odd-window continuation requires --all-odd and its own checkpoint")
    if even_odd_rows and (not all_odd or resume_odd):
        raise ValueError("complete child odd rows require a run from the first anchor")
    if any(m<2 or m%2 or not (h>>(m//2))&1 for m in even_odd_rows):
        raise ValueError("expected legal even child moves")
    dll=C.CDLL(str(Path(libpath).resolve()))
    dll.walk.argtypes=[C.c_uint64,C.c_void_p]
    dll.walk.restype=C.c_uint
    dll.setup.argtypes=[C.POINTER(Arena)]
    dll.setup.restype=None
    dll.advance.argtypes=[C.POINTER(Arena),C.c_uint]
    dll.advance.restype=C.c_int
    radius=h.bit_length()-1
    width,actual,groups=group_layout(dll,h)
    offset=array("I",[0])
    for k in actual:
        offset.append(offset[-1]+IdealIndex(k).count(k))
    n=offset[-1]
    masks=array("Q",[0])*n
    address=masks.buffer_info()[0]
    for j,k in enumerate(groups):
        count=dll.walk(k,address+offset[j]*8)
        if count!=offset[j+1]-offset[j]:
            raise ValueError(f"inconsistent ideal counts for half {k}")
    hash_base=array("I",[0])
    for left,right in zip(offset,offset[1:]):
        hash_base.append(hash_base[-1]+(1<<(3*(right-left)//2).bit_length()))
    size=hash_base[-1]
    hash_table=array("I",[0])*size
    roots=array("I",[0])*len(groups)
    wins=array("I",[0])*len(groups)
    children=array("I",[0])*(len(groups)*width)
    active=array("I",[0])*(len(groups)*(radius+1))
    files=[]
    def byte_table(length):
        if backing is None:
            return array("B",[0])*length
        f=tempfile.TemporaryFile(dir=backing)
        f.truncate(length)
        files.append(f)
        return mmap.mmap(f.fileno(),length)
    def address_at(buffer):
        if isinstance(buffer,mmap.mmap):
            return C.addressof(C.c_ubyte.from_buffer(buffer))
        return buffer.buffer_info()[0]
    layers=byte_table(((n+3)//4)*(radius+1))
    storage=[groups,masks,offset,hash_table,roots,wins,children,active,hash_base,layers]
    arena=Arena(*(address_at(a) for a in storage),len(groups),n,size-1,radius)
    dll.setup(C.byref(arena))
    if workers<1 or save_every<2 or save_every%2:
        raise ValueError("positive worker count and positive even checkpoint interval required")
    pool=None
    if workers>1:
        if not hasattr(dll,"packed_atomic"):
            raise ValueError("parallel layers require a THREADED build")
        from concurrent.futures import ThreadPoolExecutor
        from itertools import groupby
        pool=ThreadPoolExecutor(workers)
        dll.advance_range.argtypes=[C.POINTER(Arena),C.c_uint,C.c_uint,C.c_uint]
        dll.finish_layer.argtypes=[C.POINTER(Arena),C.c_uint]
        batches=[]
        for _,entries in groupby(range(len(actual)),key=lambda k:actual[k].bit_count()):
            group=list(entries)
            begin=group[0]
            end=group[-1]+1
            target=max(8000,(offset[end]-offset[begin])//(2*workers))
            ranges=[]
            for k in group:
                if offset[k+1]-offset[begin]>=target or k+1==end:
                    ranges.append((begin,k+1))
                    begin=k+1
            batches.append(ranges)
    out=dict(half=h,halves=len(groups),states=n,bytes=sum(memoryview(a).nbytes for a in storage))
    if reuse:
        with gzip.open(reuse,"rb") as fp:
            tag,base,src_n,src_r,src_t=json.loads(fp.readline())
            if tag!="profile-v2" or src_t>=2*(src_r+1)+3:
                raise ValueError("the donor snapshot must still contain every initial layer")
            src_h=sorted(halves(base),key=lambda g:(g.bit_count(),g))
            src_offset=array("I",[0])
            for g in src_h:
                src_offset.append(src_offset[-1]+IdealIndex(g).count(g))
            if src_offset[-1]!=src_n:raise ValueError("inconsistent donor domain")
            index={g:i+1 for i,g in enumerate(src_h)}
            imports=array("I",[index.get(g,0) for g in actual])
            src_stride=(src_n+3)//4
            fp.seek(4*len(src_h)*(src_r+2),1)
            src_layers=byte_table(src_stride*(src_r+1))
            source_view=memoryview(src_layers)
            for offset_byte in range(0,len(src_layers),8<<20):
                chunk=source_view[offset_byte:offset_byte+(8<<20)]
                if fp.readinto(chunk)!=len(chunk):
                    raise ValueError("truncated donor layer data")
            if fp.read(1):raise ValueError("trailing donor data")
        dll.import_layer.argtypes=[C.POINTER(Arena),C.c_uint,C.c_void_p,C.c_void_p]
        dll.import_layer.restype=None
        out["reused_profiles"]=sum(offset[k+1]-offset[k] for k,i in enumerate(imports) if i)
    first=3
    source_checkpoint=resume_odd[0] if resume_odd else checkpoint
    if resume_odd or (source_checkpoint and source_checkpoint.exists() and not all_odd):
        with gzip.open(source_checkpoint,"rb") as fp:
            header=json.loads(fp.readline())
            if header[:4]!=["profile-v2",h,n,radius]:
                raise ValueError("checkpoint belongs to a different game")
            first=header[4]+2
            for buf in (wins,active,layers):
                view=memoryview(buf).cast("B")
                if fp.readinto(view)!=len(view):
                    raise ValueError("short checkpoint")
            if fp.read(1):
                raise ValueError("trailing checkpoint bytes")
    watch_groups={}
    if watch:
        index={g:j for j,g in enumerate(actual)}
        for e in watch:
            if e<2 or e%2 or not (h>>(e//2))&1:
                raise ValueError(f"illegal watched even move {e}")
            watch_groups[e]=index[adjoin(h,e//2)]
    observed={}
    group_index={g:j for j,g in enumerate(actual)} if all_odd else {}
    monitored={m:adjoin(h,m//2) for m in even_odd_rows}
    child_odds={m:[] for m in monitored}
    odd_wins=[]
    if resume_odd:
        prefix=json.loads(resume_odd[1].read_text(encoding="utf8"))
        last=first-2
        if (prefix["half"],prefix["states"],prefix["through"])!=(h,n,last) or top<=last:
            raise ValueError("odd prefix does not match the checkpoint and extension")
        odd_wins=prefix["odd_wins"]
        prefix_first=odd_wins[0] if odd_wins else 0
        if (odd_wins!=sorted(set(odd_wins)) or any(t<3 or t>last or not t%2 for t in odd_wins)
                or prefix_first!=wins[-1]):
            raise ValueError("inconsistent winning-odd prefix")
        for t in range(max(3,last-2*radius),last+1,2):
            j=roots[group_index[adjoin(h,t)]]
            byte=layers[(t//2%(radius+1))*((n+3)//4)+j//4]
            if ((byte>>(2*(j%4)))&3)!=int(t in odd_wins):
                raise ValueError(("stored odd layer disagrees with the supplied prefix",t))
        out["resumed_through"]=last
    def report_hits(t):
        for e,j in watch_groups.items():
            if wins[j] and e not in observed:
                observed[e]=wins[j]
                line=json.dumps(dict(even_move=e,first_odd=wins[j],through=t))
                print(line,flush=True)
                if hits:
                    with hits.open("a",encoding="utf-8") as f:print(line,file=f)
    report_hits(first-2)
    def save_checkpoint(t):
        if checkpoint:
            temp=checkpoint.with_suffix(".partial")
            with gzip.open(temp,"wb",compresslevel=1) as fp:
                fp.write((json.dumps(["profile-v2",h,n,radius,t])+"\n").encode())
                for buf in (wins,active,layers):
                    fp.write(buf)
            temp.replace(checkpoint)
        if discoveries:
            temp=discoveries.with_suffix(".partial")
            with temp.open("w",encoding="ascii") as fp:
                fp.write("half_gap_mask,first_winning_odd\n")
                for half,move in zip(actual,wins):
                    if move:
                        fp.write(f"{half},{move}\n")
            temp.replace(discoveries)
    start=time.monotonic()
    for t in range(first,top+1,2):
        if reuse and t<=src_t:
            arena.imported=imports.buffer_info()[0]
            source=address_at(src_layers)+src_stride*((t//2)%(src_r+1))
            dll.import_layer(C.byref(arena),t,source,src_offset.buffer_info()[0])
        else:
            arena.imported=None
        if pool is None:
            answer=dll.advance(C.byref(arena),t)
        else:
            # An even-half change strictly decreases genus. Within one
            # half, the native loop still evaluates ideals in their order.
            for batch in batches:
                if len(batch)==1:
                    results=[dll.advance_range(C.byref(arena),t,*batch[0])]
                else:
                    futures=[pool.submit(dll.advance_range,C.byref(arena),t,*r) for r in batch]
                    results=[f.result() for f in futures]
                if min(results)<0: raise ValueError(("invalid parallel edge",t,results))
            answer=dll.finish_layer(C.byref(arena),t)
        if answer<0:
            raise ValueError(f"invalid game edge at layer {t}, error {answer}")
        if all_odd:
            row_offset=(t//2%(radius+1))*((n+3)//4)
            def pure_wins(parent):
                j=roots[group_index[adjoin(parent,t)]]
                tag=(layers[row_offset+j//4]>>(2*(j%4)))&3
                if tag>1:raise ValueError('invalid normalized pure odd position')
                return tag==1
            if pure_wins(h):odd_wins.append(t)
            for m,child_half in monitored.items():
                if pure_wins(child_half):child_odds[m].append(t)
        report_hits(t)
        out.update(through=t,least_odd_win=answer or None,seconds=round(time.monotonic()-start,2))
        if (not all_odd and (t-3)%save_every==0) or t+2>top or (answer and not watch_groups and not all_odd):
            save_checkpoint(t)
        if report:
            report(out)
        if not all_odd and ((answer and not watch_groups) or (watch_groups and len(observed)==len(watch_groups))):
            break
    if all_odd:
        out['odd_wins']=odd_wins
        if monitored:out['child_odd_wins']=child_odds
        cutoff=None
        if odd_wins:
            w=odd_wins[0]
            cutoff=w+2*max(0,adjoin(h,w).bit_length()-1)
        elif 2*h.bit_count()==radius+1:
            cutoff=radius
        out['odd_cutoff']=cutoff
        out['complete_odd']=cutoff is not None and top>=cutoff
    if pool is not None: pool.shutdown()
    return out


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("lib",type=Path)
    parser.add_argument("generators",type=int,nargs="+")
    parser.add_argument("--through",type=int,default=201)
    parser.add_argument("--log",type=Path)
    parser.add_argument("--checkpoint",type=Path)
    parser.add_argument("--discoveries",type=Path)
    parser.add_argument("--reuse",type=Path,help="reuse identical game positions in another arena snapshot")
    parser.add_argument("--watch",type=int,nargs="+",default=(),help="track the least winning odd at each specified even move")
    parser.add_argument("--hits",type=Path,help="append newly discovered watched witnesses as JSON lines")
    parser.add_argument("--backing",type=Path,help="directory for temporary memory-mapped odd-layer tables")
    parser.add_argument("--all-odd",action="store_true",help="start at three and read every pure odd outcome through the bound")
    parser.add_argument("--child-odd",nargs="+",type=int,default=[],help="also record all odd wins of specified even children")
    parser.add_argument("--resume-odd",nargs=2,type=Path,metavar=("CHECKPOINT","RESULT"),
                        help="continue a completed all-odd window and verify its retained layers")
    parser.add_argument("--result",type=Path,help="save the final outcome including completed odd exclusions")
    parser.add_argument("--workers",type=int,default=1)
    parser.add_argument("--save-every",type=int,default=10,help="checkpoint interval in odd-anchor units")
    args=parser.parse_args()
    from math import gcd
    if min(args.generators)<1 or gcd(*args.generators)!=1:
        parser.error("positive generators of gcd one required")
    def report(row):
        if args.log:
            with args.log.open("a",encoding="utf-8") as f:
                f.write(json.dumps(row)+"\n")
        if row["through"]%10==3:
            print(row,flush=True)
    result=search(args.lib,gap_mask(args.generators),args.through,report,args.checkpoint,args.discoveries,args.reuse,
                  args.watch,args.hits,args.backing,args.all_odd,args.workers,args.save_every,args.resume_odd,args.child_odd)
    if args.result:args.result.write_text(json.dumps(result)+'\n',encoding='utf-8')
    print(result,flush=True)

