"""Record exact agreements between the independent layer run and the full root proof."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sqlite3
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/"arena"))
from parity import close,half_gaps


def update(database,log):
    rows=json.loads((HERE/"R-final-nine.json").read_text())
    expected={r["coins"][-1]:min(r["winning_odd"]) for r in rows}
    root=half_gaps((8,20,34,43))
    hits={}
    with sqlite3.connect(f"{database.resolve().as_uri()}?mode=ro",uri=True) as db:
        domain,=db.execute("SELECT domain FROM metadata").fetchone()
        if int(domain.split("/")[1])!=root: raise ValueError("expected the R database")
        for line in log.read_text().splitlines():
            record=json.loads(line)
            e,w=record["even_move"],record["first_odd"]
            if e not in expected: continue
            h=close(root,e//2)
            got,=db.execute("SELECT win FROM blocks WHERE h=?",(str(h),)).fetchone()
            if not (got==w==expected[e] and record["through"]>=w):
                raise ValueError((e,w,got))
            hits[e]=dict(reply=w,half=h)
    if not {162,178}<=hits.keys(): raise ValueError("incomplete independent log")
    state=dict(dual=12+len(hits),remaining=sorted(expected.keys()-hits.keys()),matches=hits)
    (HERE/"R-replay.json").write_text(json.dumps(state,indent=2)+"\n",encoding="utf8")
    text=["# 四手 R 的独立复核进度","",
          f"原 21 个未决偶数走法中，已有 {state['dual']} 项取得独立复核。完整的半群优先计算已覆盖全部 21 项。",
          "","| 最后九项中的第五手 | 两套算法共同得到的最小奇数反击 |","|---:|---:|"]
    text.extend(f"| {e} | {v['reply']} |" for e,v in sorted(hits.items()))
    text.extend(["","尚待分层复核的第五手为 "+("、".join(map(str,state["remaining"])) or "零项")+"。",
                 "","[逐行数据](R-replay.json) · [全部 77 项证明义务](R的完整判定.md)"])
    (HERE/"R独立复核.md").write_text("\n".join(text)+"\n",encoding="utf8")
    print(state["dual"],state["remaining"])


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("database",type=Path)
    p.add_argument("log",type=Path)
    opts=p.parse_args()
    update(opts.database,opts.log)
