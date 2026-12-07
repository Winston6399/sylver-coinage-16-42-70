"""Regenerate the 45 even obligations and insert newly verified responses."""
import csv
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
OLD=HERE.parents[1]/"frontier-note"/"ledger.csv"
NEW={
    58:(87,"16 40 58 68 86 87","packed layers and independent exhaustive enumeration"),
    60:(127,"16 40 60 68 86 127","independent half-first and layer-first recurrences through 127"),
    62:(85,"16 40 62 68 85 86","half-first recurrence and independent exhaustive enumeration"),
    66:(515,"16 40 66 68 86 515","two independent parity and ideal recurrences through 515"),
    74:(91,"16 40 68 74 86 91","packed layers and independent exhaustive enumeration"),
    76:(83,"16 40 68 76 83 86","packed layers and independent exhaustive enumeration"),
    78:(83,"16 40 68 78 83 86","both parity recurrences and independent exhaustive enumeration"),
    82:(53,"16 40 53 68 82 86","cold proof and independent exhaustive enumeration"),
    90:(89,"16 40 68 86 89 90","packed layers and independent exhaustive enumeration"),
    114:(67,"16 40 67 68 86 114","discovery scan and fresh exhaustive enumeration"),
    122:(109,"16 40 68 86 109 122","independent half-first and layer-first recurrences through 109"),
    130:(59,"16 40 59 68 86 130","discovery scan and fresh exhaustive enumeration"),
    162:(137,"16 40 68 86 137 162","independent half-first and layer-first recurrences through 137"),
    178:(139,"16 40 68 86 139 178","independent half-first and layer-first recurrences through 139"),
}


def emit():
    verified=dict(NEW)
    replay=HERE/"R-replay.json"
    if replay.exists():
        for key,hit in json.loads(replay.read_text(encoding="utf8"))["matches"].items():
            e,w=int(key),hit["reply"]
            if e in verified and verified[e][0]!=w: raise ValueError((e,w,verified[e]))
            coins=" ".join(map(str,sorted((16,40,68,86,e,w))))
            verified[e]=(w,coins,"independent half-first and layer-first recurrences")
    with OLD.open(encoding="utf-8-sig",newline="") as file:
        old=list(csv.reader(file))
    old[0][-1]="ender_sixths_on_originally_open_rows"
    with (HERE/"updated-ledger.csv").open("w",encoding="utf-8",newline="") as file:
        out=csv.writer(file,lineterminator="\n")
        out.writerow(old[0])
        remaining=[]
        for row in old[1:]:
            e=int(row[0])
            if e in verified:
                assert not row[1] and row[3]=="unresolved here", row
                row[1:4]=verified[e]
            if not row[1]:remaining.append(e)
            out.writerow(row)
    print(len(remaining),remaining)


if __name__=="__main__":emit()

