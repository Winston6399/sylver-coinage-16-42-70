"""Extend the finite atlas to every safe fourth move through a given odd bound."""
import argparse
import json
from pathlib import Path
import sqlite3
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "arena"))
from read_boards import FiniteBoards, initial_gaps
from parity import bits, half_gaps


def scan(path, atlas, last):
    rows = atlas["rows"]
    half = half_gaps((8, 19, 36))
    obligations = {2*d for d in bits(half)} | {d for d in bits(half) if d > 1 and d % 2}
    if set(map(int, rows)) != obligations or not all(r["complete"] for r in rows.values()):
        raise ValueError("the complete finite atlas is required")
    threshold = max(max(r["wins"]) for r in rows.values())
    with sqlite3.connect(path.resolve().as_uri() + "?mode=ro", uri=True) as db:
        reader = FiniteBoards(db)
        if reader.root != half or last > reader.top or last % 2 == 0:
            raise ValueError("invalid domain or upper bound")
        index, layers = reader.group(half)
        # At the lower odd generator t, the odd row is t+2(H union (d+H)).
        ranks = {d: index.rank(half & ((half << d) | ((1 << d)-1))) for d in bits(half)}
        results = {}
        for q in range(threshold+2, last+1, 2):
            wins = []
            for d, rank in ranks.items():
                for m in (q-2*d, q+2*d):
                    row = layers.get(min(q, m))
                    if row is not None and row[rank//8] & (1 << (rank%8)):
                        wins.append(m)
            if not wins:
                raise ValueError(("the symmetric fourth move must have a winning reply", q))
            results[q] = sorted(wins)
        early = {}
        for q in range(3, min(threshold,last)+1, 2):
            direct = reader.responses(initial_gaps((16,38,72,q)))
            if direct["unknown"] or not direct["winning"]:
                raise ValueError(("open odd row", q))
            early[q] = sorted(direct["winning"])
            if str(q) in rows and early[q] != rows[str(q)]["wins"]:
                raise ValueError(("finite atlas disagreement", q))
        for q in (threshold+2, min(threshold+4,last), last):
            if q not in results:
                continue
            # Ordinary generation of the entire legal move list at these endpoints.
            direct = reader.responses(initial_gaps((16,38,72,q)))
            if direct["unknown"] or sorted(direct["winning"]) != results[q]:
                raise ValueError(("endpoint disagreement", q, direct))
    return dict(threshold=threshold, last=last, rows=results, early_odd=early)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("database", type=Path)
    parser.add_argument("atlas", type=Path)
    parser.add_argument("--last", type=int, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    report = scan(args.database, json.loads(args.atlas.read_text()), args.last)
    args.out.write_text(json.dumps(report, separators=(",", ":"))+"\n", encoding="utf8")
    print(len(report["rows"]), sum(map(len,report["rows"].values())))
