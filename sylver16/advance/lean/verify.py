"""Build the research theorems from source in a fresh directory with Lean 4.24.0."""
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import tempfile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", default="lean", help="Lean 4.24.0 executable")
    args = parser.parse_args()
    program = shutil.which(args.lean)
    if not program:
        parser.error(f"cannot find {args.lean}")
    lean = str(Path(program).resolve())
    version = subprocess.check_output([lean, "--version"], text=True)
    if "version 4.24.0," not in version:
        parser.error(f"expected Lean 4.24.0, found {version.strip()}")
    here = Path(__file__).resolve().parent
    project = here.parents[1]
    previous = project / "frontier-note" / "lean"
    inputs = [
        *(previous / f"{name}.lean" for name in ("Sylver","Enders","Game","Bound","Threshold","Replay","Model","Terminal")),
        *(here / f"{name}.lean" for name in ("ApModel","Costs","ApTables","FourGenerators")),
        here.parent / "theory" / "OddSurvivors.lean",
        here / "Actual.lean",
        here / "Parity.lean",
        here / "G4Counting.lean",
        here / "G4Reflection.lean",
        here / "FourthAtlas.lean",
        here / "Fourth76.lean",
        here / "Fourth76Count.lean",
        here / "SymmetricHalf.lean",
        here / "Reply38.lean",
        here / "Five26.lean",
        here / "FourAt70.lean",
        here / "LastEven.lean",
        here / "TypeTwo.lean",
        here / "TypeTwoCount.lean",
        here / "OpeningFamily.lean",
        here / "OddFourth.lean",
        here / "Gluing.lean",
        here / "OpeningFamilyCount.lean",
        here / "LateOdd.lean",
        here / "EdgeTen.lean",
        here / "EdgeEight.lean",
        here / "QuarterWindow.lean",
        here / "Window76.lean",
        here / "Window76Transfers.lean",
        here / "Window76Packing.lean",
        here / "RootConsequences.lean",
        here / "RootFour.lean",
        here / "RootModelRows.lean",
        here / "RootModels.lean",
        here.parent / "records" / "formal" / "Long22.lean",
        here.parent / "records" / "formal" / "OpeningReductions.lean",
        here.parent / "records" / "formal" / "EvenP.lean",
        here.parent / "theory" / "period" / "Tail.lean",
        here / "HighReply.lean",
        here / "FrontierData.lean",
        here.parent / "records" / "formal" / "FiniteStrategy.lean",
        here / "EdgeSources.lean",
        here / "RootLocalSteps.lean",
        here / "RootSmall.lean",
        here / "RootRemaining.lean",
        *(here.parent / "records" / "formal" / f"{name}.lean"
          for name in ("AtlasCertificate","AtlasThree","AtlasFive")),
        here.parent / "records" / "formal" / "WinFive.lean",
        *sorted((here.parent / "records" / "formal").glob("ThirteenBlock*.lean")),
        here.parent / "records" / "formal" / "WinThirteen.lean",
        here.parent / "records" / "formal" / "DoubleWin.lean",
        *sorted(here.glob("RootExtension*.lean")),
        here / "RootMore.lean",
        here / "Root54Targets.lean",
        here / "Audit.lean",
    ]
    with tempfile.TemporaryDirectory() as build:
        env = {**os.environ, "LEAN_PATH": build}
        for source in inputs:
            print(f"Checking {source.name}", flush=True)
            subprocess.run([lean, "-j", "1", "-o", str(Path(build)/f"{source.stem}.olean"), str(source)],
                           cwd=project, env=env, check=True)


if __name__ == "__main__":
    main()
