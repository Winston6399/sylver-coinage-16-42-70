"""Restrict a completed layer checkpoint to a smaller closed family of half-semigroups."""
from argparse import ArgumentParser
from array import array
from pathlib import Path
import gzip
import json
import tempfile

from search import IdealIndex, gap_mask, halves


def sizes(root):
    groups=sorted(halves(root),key=lambda h:(h.bit_count(),h))
    offsets=[0]
    for h in groups:offsets.append(offsets[-1]+IdealIndex(h).count(h))
    return groups,offsets


def slice_labels(source, spans, n):
    out=bytearray((n+3)//4)
    for src,dst,length in spans:
        src_byte,src_bit=divmod(src,4)
        dst_byte,dst_bit=divmod(dst,4)
        width=(length+dst_bit+3)//4
        raw=source[src_byte:(src+length+3)//4]
        value=(int.from_bytes(raw,'little')>>(2*src_bit))&((1<<(2*length))-1)
        saved=out[dst_byte]
        out[dst_byte:dst_byte+width]=(value<<(2*dst_bit)).to_bytes(width,'little')
        out[dst_byte]|=saved&((1<<(2*dst_bit))-1)
    return out


def restrict(source,output,target):
    if source.resolve()==output.resolve():raise ValueError('select a distinct destination')
    with gzip.open(source,'rb') as fin:
        tag,base,n,r,top=json.loads(fin.readline())
        if tag!='profile-v2' or target&~base:raise ValueError('outside the checkpoint domain')
        src,old=sizes(base)
        dst,new=sizes(target)
        if old[-1]!=n:raise ValueError('incorrect source profile count')
        radius=target.bit_length()-1
        index={h:i for i,h in enumerate(src)}
        ids=[index[h] for h in dst]
        spans=[]
        for j,i in enumerate(ids):
            length=new[j+1]-new[j]
            if length!=old[i+1]-old[i]:raise ValueError('inconsistent group size')
            if spans and spans[-1][0]+spans[-1][2]==old[i]:
                spans[-1][2]+=length
            else:spans.append([old[i],new[j],length])
        def select():
            b=array('I')
            b.frombytes(fin.read(4*len(src)))
            if len(b)!=len(src) or b.itemsize!=4:raise ValueError('bad checkpoint integer vector')
            return array('I',(b[i] for i in ids)).tobytes()
        wins=select()
        remap={t//2%(r+1):t//2%(radius+1) for t in range(max(3,top-2*radius),top+1,2)}
        active=[bytes(4*len(dst))]*(radius+1)
        for oldslot in range(r+1):
            block=select()
            if oldslot in remap:active[remap[oldslot]]=block
        stride=(new[-1]+3)//4
        with tempfile.TemporaryFile(dir=output.parent) as layers:
            layers.truncate(stride*(radius+1))
            for oldslot in range(r+1):
                raw=fin.read((n+3)//4)
                if len(raw)!=(n+3)//4:raise ValueError('truncated source layer')
                if oldslot in remap:
                    layers.seek(remap[oldslot]*stride)
                    layers.write(slice_labels(raw,spans,new[-1]))
            if fin.read(1):raise ValueError('unexpected data after final layer')
            layers.seek(0)
            temp=output.with_suffix('.partial')
            with gzip.open(temp,'wb',compresslevel=1) as out:
                out.write((json.dumps([tag,target,new[-1],radius,top])+'\n').encode())
                out.write(wins)
                for row in active:out.write(row)
                while data:=layers.read(8<<20):out.write(data)
            temp.replace(output)
    return dict(half=target,through=top,groups=len(dst),profiles=new[-1],ranges=len(spans))


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('source',type=Path)
    p.add_argument('output',type=Path)
    p.add_argument('generators',type=int,nargs='+')
    args=p.parse_args()
    print(restrict(args.source,args.output,gap_mask(args.generators)))
