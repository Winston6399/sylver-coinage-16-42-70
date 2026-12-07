"""Compare canonical roots with a public cache and parsable reply-40 search rows."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import re
from ledger import minimal

TARGETS = ((11,16,52,56), (16,21,40,68,70), (16,33,40,44,68,86),
           (16,21,40,52,86), (13,16,56,92))
BASES = {"odd_answers.out": (16,40), "odd_answers2.out": (16,40),
         "odd_16-40-30.out": (16,30,40), "odd_16-40-38.out": (16,38,40)}
BASES.update({f"alt_{e}.out": (16,40,44,66,e) for e in (68,70)})
BASES.update({f"q_finite_{e}.out": (16,20,46,e) for e in (8,24,26,30)})
BASES.update({f"b78_finite_{e}.out": (16,36,40,78,e) for e in (20,34,46)})
BASES["b78_finite_20b.out"] = (16,36,40,78,20)
BASES["b54_finite_24.out"] = (16,40,52,54,24)
BASES["odd_16-20-22-46.out"] = (16,20,22,46)
BASES["odd_16-20-46.out"] = (16,20,46)


def rows(folder):
    found = {}
    skipped = []
    for path in sorted(folder.glob("*.out")):
        data = path.read_text(errors="replace").splitlines()
        if not any(x.startswith("move=") for x in data):
            continue
        base = BASES.get(path.name)
        err = path.with_suffix(".err")
        if err.exists():
            bases = re.findall(r"--odd-list \S+ ((?:\d+ ?)+?)(?:;|\)|$)",
                               err.read_text(errors="replace"), re.M)
            if bases:
                base = tuple(map(int,bases[-1].split()))
        if not base:
            skipped.append(path.name)
            continue
        for i, row in enumerate(data,1):
            m = re.match(r"move=(\d+) (P|N)(?: winning_move=(\d+))?",row)
            if m:
                extra = (int(m[1]),) if m[2]=="P" else (int(m[1]),int(m[3]))
                found.setdefault(minimal((*base,*extra)),(path.name,i))
    for path in sorted(folder.glob("*.jsonl")):
        for i, line in enumerate(path.read_text().splitlines(),1):
            r = json.loads(line)
            if r.get("status")=="resolved" and r.get("child") and r.get("reply"):
                coins = (*map(int,r["child"].split(",")),int(r["reply"]))
            elif r.get("refuted") and isinstance(r.get("child"),str):
                coins = tuple(map(int,r["child"].split(",")))
            else:
                continue
            found.setdefault(minimal(coins),(path.name,i))
    return found, skipped


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("cache",type=Path)
    p.add_argument("scan",type=Path)
    p.add_argument("--frozen",type=Path)
    a = p.parse_args()
    raw = a.cache.read_bytes()
    sha = hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()
    if sha!="62f5c160e3052b2fe5cae7f9dcdd47982675d047":
        raise ValueError("unexpected public cache version")
    db = dict(line.split() for line in raw.decode().splitlines())
    found, skipped = rows(a.scan)
    print("cache keys",len(db),"reconstructed P destinations",len(found))
    for target in TARGETS:
        print(target,"cache",db.get(",".join(map(str,target))),"scan",found.get(target))
    print("move files without a reconstructed base:",skipped)
    if a.frozen:
        raw = gzip.decompress(a.frozen.read_bytes())
        if hashlib.sha256(raw).hexdigest()!="a12be34887e78877314dbaed3ee7e23546c50e16365f17b25a9661911ea30092":
            raise ValueError("unexpected frozen snapshot")
        facts = json.loads(raw)["facts"]
        hits = [(r["position"],r["outcome"]) for r in facts.values()
                if tuple(r["position"]) in TARGETS]
        print("frozen facts",len(facts),"matched targets",hits)
