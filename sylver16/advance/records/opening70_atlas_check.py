"""Compare every ordinary reply at the 25 odd gaps with an independent layer snapshot."""
from argparse import ArgumentParser
from array import array
from functools import cache
from hashlib import sha256
from pathlib import Path
import gzip
import json
import sqlite3
import sys

from fixed76_lookup import adjoin, components, indices, initial_gaps
from opening70_projection import ROOT, ordered
from ideal_index import IdealIndex

HERE = Path(__file__).resolve().parent


def read_half_database(path):
    sys.path.insert(0,str(HERE.parent/"arena"))
    from read_boards import FiniteBoards
    with sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True) as db:
        reader=FiniteBoards(db)
        if reader.root!=ROOT or reader.top<97:raise ValueError("wrong half domain or coverage")
        rows={q:reader.responses(initial_gaps((16,42,70,q))) for q in indices(ROOT) if q>1 and q%2}
    if not all(v["outcome"]=="N" and v["winning"] and not v["unknown"] for v in rows.values()):
        raise ValueError("incomplete ordinary classification")
    return dict(coins=[16,42,70],F=97,genus=ROOT.bit_count(),rows=rows)


def audit(snapshot):
    reference = json.loads((HERE / "42-70-odd-atlas.json").read_text())["rows"]
    first = json.loads((HERE / "42-70-first97.json").read_text())
    groups = ordered(ROOT)
    offsets = {}
    count = 0
    for h in groups:
        offsets[h] = count
        count += IdealIndex(h).count(h)
    @cache
    def rank(h, i):
        return IdealIndex(h).rank(i)

    expected = {}
    def put(g, label):
        if g in expected and expected[g] != label:
            raise ValueError("duplicate board with inconsistent labels")
        expected[g] = label
    assert sorted(map(int,reference)) == [n for n in indices(ROOT) if n>1 and n%2]
    for q0, row in reference.items():
        g = initial_gaps((16,42,70,int(q0)))
        put(g,False)
        moves = list(indices(g & ~2))
        assert len(moves)==row["legal"] and row["winning"] and not row["unknown"]
        for m in moves:
            put(adjoin(g,m),m in row["winning"])

    with gzip.open(snapshot,"rb") as stream:
        tag, root, n, r, top = json.loads(stream.readline())
        if (tag,root,n,r,top) != ("profile-v2",ROOT,count,97,97):
            raise ValueError("incorrect snapshot")
        values = array("I")
        values.frombytes(stream.read(4*len(groups)))
        if sys.byteorder!="little":values.byteswap()
        assert values.tolist()==first["hits"] and values[-1]==0
        start = stream.tell() + 4*len(groups)*(r+1)
        stride = (n+3)//4
        tasks = []
        for g,label in expected.items():
            h,t,i = components(g)
            index = offsets[h]+rank(h,i)
            addr = start+(t//2%(r+1))*stride+index//4
            tasks.append((addr,index%4,label,g))
        tasks.sort()
        last = -1
        digest = sha256()
        for addr,slot,label,g in tasks:
            if addr!=last:
                stream.seek(addr)
                raw = stream.read(1)
                if not raw:raise ValueError("short layer buffer")
                byte=raw[0]
                last=addr
            actual=(byte>>(2*slot))&3
            if actual!=int(label):
                raise ValueError(("ordinary board disagrees",g,actual,label))
            digest.update(f"{g}:{actual}\n".encode())
    return dict(coins=[16,42,70],halves=len(groups),profiles=count,matched_first_hits=len(groups),
                odd_gaps=len(reference),ordinary_options=sum(x["legal"] for x in reference.values()),
                winning_replies=sum(len(x["winning"]) for x in reference.values()),distinct_boards=len(expected),
                coordinate_label_sha256=digest.hexdigest(),odd_winning_moves=[])


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("snapshot",type=Path,nargs="?")
    p.add_argument("--database",type=Path,help="rebuild the complete ordinary atlas from the half-first run")
    p.add_argument("--out",type=Path)
    a=p.parse_args()
    if bool(a.snapshot)==bool(a.database):p.error("provide a layer snapshot or a half-first database")
    record=read_half_database(a.database) if a.database else audit(a.snapshot)
    print(json.dumps(record) if not a.database else "Half-first ordinary atlas regenerated")
    if a.out:a.out.write_text(json.dumps(record,indent=2)+"\n")
