"""Compile the Lean 4.24.0 modules selected for the submitted paper."""
from argparse import ArgumentParser
from pathlib import Path
import os
import re
import shutil
import subprocess
import tempfile

TARGETS = """TypeTwoCount OpeningFamilyCount EdgeSources Window76Packing QuarterWindow
OddFourth Gluing Reply38 Window76Antichain Opening42 Reply42Finite Reply42Parents
Reply82 Opening42Width Reply62Parents SymmetricMax Reply42Tails Reply70Pairs
Reply70Outcome Reply70Diagonal Reply70ParentCounts""".split()

def compile_release(lean):
    command=shutil.which(lean)
    if command is None:raise ValueError(f"Lean executable missing: {lean}")
    command=str(Path(command).resolve())
    if "version 4.24.0," not in subprocess.check_output([command,"--version"],text=True):
        raise ValueError("Lean 4.24.0 required for this release")
    project=Path(__file__).resolve().parents[2]
    sources={}
    for folder in (project/"frontier-note"/"lean",project/"advance"/"lean",
                   project/"advance"/"records"/"formal",project/"advance"/"theory",
                   project/"advance"/"theory"/"period"):
        for path in folder.glob("*.lean"):
            sources.setdefault(path.stem,[]).append(path)
    seen=set()
    with tempfile.TemporaryDirectory() as d:
        env=dict(os.environ,LEAN_PATH=d)
        def visit(name):
            if name in seen:return
            if len(sources[name])!=1:raise ValueError(f"ambiguous imported module {name}")
            source=sources[name][0]
            for mod in re.findall(r"^import (\w+)\s*$",source.read_text(encoding="utf8"),re.M):
                if mod in sources:visit(mod)
            print(f"Checking {name}",flush=True)
            result=subprocess.run([command,"-j","1","-o",str(Path(d)/(name+".olean")),str(source)],
                env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
            out=result.stdout.decode("utf8",errors="replace")
            if result.returncode or "sorryAx" in out:raise RuntimeError(out)
            seen.add(name)
        for name in TARGETS:visit(name)
    print(f"Verified {len(seen)} modules")
    return seen

if __name__=="__main__":
    p=ArgumentParser(description=__doc__);p.add_argument("--lean",default="lean")
    a=p.parse_args();compile_release(a.lean)
