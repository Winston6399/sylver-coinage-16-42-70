"""Test whether published keys already directly or by one move answer either second move."""
from argparse import ArgumentParser
import json
from pathlib import Path
from audit_frontier_priority import record_keys, minimal


def compare(cache, frozen, scan):
    cache_labels, frozen_labels, scan_p, scan_n, public = record_keys(cache, frozen, scan)
    assert all(tuple(sorted(p)) == p for p in public)
    result = {}
    for base in ((16, 42), (16, 70), (16, 42, 70)):
        wins = []
        for key in public:
            extra = set(key).difference(base)
            # Any legal new move is indispensable: it cannot be made from the old base.
            if len(extra) == 1 and minimal((*base, *extra)) == key:
                wins.append(extra.pop())
        result[",".join(map(str,base))] = dict(cache=cache_labels.get(base),
                frozen=frozen_labels.get(base), scan_P=base in scan_p, scan_N=base in scan_n,
                public_P=base in public, direct_wins=sorted(wins))
    return dict(distinct_public_P=len(public),positions=result)


if __name__ == "__main__":
    p=ArgumentParser(description=__doc__)
    for key in ("cache","frozen","scan","output"):
        p.add_argument(key,type=Path)
    a=p.parse_args()
    result=compare(a.cache,a.frozen,a.scan)
    a.output.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result)
