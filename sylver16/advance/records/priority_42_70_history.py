"""Inspect reachable content in a local bare clone for explicit target strings."""
from argparse import ArgumentParser
import gzip
import itertools
import json
from pathlib import Path
import re
import subprocess


def scan(repo):
    git = ["git", "--git-dir", str(repo)]
    def read(*args):
        return subprocess.check_output([*git, *args])
    refs = read("for-each-ref", "--format=%(refname) %(objectname)").decode().splitlines()
    objects = read("rev-list", "--objects", "--all").splitlines()
    paths = {r.split(b" ", 1)[0]: r.partition(b" ")[2].decode(errors="replace") for r in objects}
    sep = rb"(?:[ \t]*[,;][ \t]*|[ \t]+)"
    patterns = []
    for triple in ((16, 42, 70), (8, 21, 35)):
        patterns.extend(sep.join(str(i).encode() for i in p) for p in itertools.permutations(triple))
    rx = re.compile(rb"(?<!\d)(?:" + b"|".join(patterns) + rb")(?!\d)")
    manifest = read("cat-file", "--batch-all-objects", "--batch-check=%(objectname) %(objecttype) %(objectsize)")
    hits = []
    counts = {"blobs":0, "gzip":0, "binary_skipped":0, "text_searched":0}
    with subprocess.Popen([*git, "cat-file", "--batch"],stdin=subprocess.PIPE,stdout=subprocess.PIPE) as proc:
        for row in manifest.splitlines():
            oid, typ, size = row.split()
            if typ != b"blob" or oid not in paths: continue
            counts["blobs"] += 1
            proc.stdin.write(oid+b"\n"); proc.stdin.flush()
            header = proc.stdout.readline().split()
            data = proc.stdout.read(int(header[2]))
            assert proc.stdout.read(1)==b"\n"
            if data.startswith(b"\x1f\x8b"):
                data=gzip.decompress(data); counts["gzip"]+=1
            if b"\0" in data[:8192]:
                counts["binary_skipped"]+=1
                continue
            counts["text_searched"]+=1
            for m in rx.finditer(data):
                hits.append({"blob":oid.decode(),"path":paths[oid],"at":m.start(),
                             "context":data[max(0,m.start()-60):m.end()+60].decode(errors="replace")})
        proc.stdin.close()
    return {"refs":refs,"commits":int(read("rev-list","--count","--all")),"counts":counts,"hits":hits}


if __name__ == "__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("repo",type=Path);p.add_argument("output",type=Path)
    args=p.parse_args()
    result=scan(args.repo)
    args.output.write_text(json.dumps(result,indent=2,ensure_ascii=False),encoding="utf8")
    print(len(result["refs"]),result["commits"],result["counts"],len(result["hits"]))
