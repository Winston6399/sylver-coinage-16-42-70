"""Compare the two high odd replies and the 76 exclusions with versioned P tables."""
from argparse import ArgumentParser
from pathlib import Path
import json

from compare_pair_tables import pair_facts, old_label
from audit_frontier_priority import minimal, record_keys, transfers


def audit(cache, frozen, scan, mn):
    c,f,sp,sn,old=record_keys(cache,frozen,scan)
    facts,added=pair_facts(json.loads(mn.read_text(encoding="utf8")))
    pool=old|added
    rows={}
    for e,t in ((4,6),(8,12),(12,8),(20,34),(24,10),(28,34),(36,50),(44,30),(60,82)):
        k=minimal((16,40,76,e,t))
        if k not in pool:
            raise ValueError(("missing earlier P label",e,t,k))
        rows[e]={"reply":t,"minimal_generators":k}
    ray={}
    for e,t in ((4,6),(8,14),(12,14),(20,34),(24,10),(28,34),(36,50),(44,30),(60,82)):
        target=minimal((16,40,76,e,t))
        if target not in pool:
            raise ValueError(("missing uniform reply",e,t,target))
        ray[e]={"reply":t,"minimal_generators":target}
    if minimal((16,40,76,36,58)) not in pool:
        raise ValueError("missing the alternate response 58")
    ray[36]["alternate_58"]=minimal((16,40,76,36,58))
    if minimal((16,40,76,60,54))!=minimal((16,40,54,60)):
        raise ValueError("the local 54 transfer failed")
    ray[60]["alternate_54_local"]=minimal((16,40,54,60))
    large={}
    for e,t in ((190,10581),(194,12133)):
        parent=minimal((16,20,28,e))
        target=minimal((*parent,t))
        large[e]={"first_odd":t,"canonical":target,"parent_direct":c.get(parent) or f.get(parent),
                  "target_direct":c.get(target) or f.get(target),"target_old_P":target in pool,
                  "target_old_N":target in sn,"older_pair_implication":old_label(target,facts),
                  "known_replies":transfers(parent,pool)}
    return {"base76":rows,"uniform76":ray,"high_replies":large}


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    for name in ("cache","frozen","scan","mn","out"):
        p.add_argument(name,type=Path)
    a=p.parse_args()
    a.out.write_text(json.dumps(audit(a.cache,a.frozen,a.scan,a.mn),indent=2)+"\n",encoding="utf8")
