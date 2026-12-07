"""Replay the three main certificates from the archived tables."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile


RECORDS = Path(__file__).resolve().parent / "sylver16/advance/records"
CHECKS = (
    ("opening70_close.py", ["42-70-layer513.json"], "42-70-complete-check.json"),
    ("opening70_bounds.py", [], "42-70-sharp-bounds.json"),
    ("opening70_reverse.py", [], "70-reverse-even.json"),
)


def main():
    with tempfile.TemporaryDirectory() as folder:
        for script, inputs, reference in CHECKS:
            output = Path(folder) / reference
            cmd = [sys.executable, "-E", "-B", script, *inputs, "--out", str(output)]
            result = subprocess.run(cmd, cwd=RECORDS, stdout=subprocess.PIPE)
            result.check_returncode()
            if json.loads(output.read_bytes()) != json.loads((RECORDS / reference).read_bytes()):
                raise SystemExit(f"Replay differs from {reference}")
            print(f"Verified {reference}", flush=True)


if __name__ == "__main__":
    main()
