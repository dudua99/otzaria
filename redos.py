import json, sys, re
from regexploit.ast.sre import SreOpParser
from regexploit.redos import find
regs=json.load(open(sys.argv[1]))
res=[]
for r in regs:
    p=re.sub(r"\\[pP]\{[A-Za-z_]+\}", r"\\w", r["pattern"]); p=re.sub(r"\\u\{([0-9a-fA-F]{1,4})\}", lambda m: "\\u"+m.group(1).rjust(4,"0"), p); p=re.sub(r"\\u\{([0-9a-fA-F]{5,6})\}", "x", p)
    try:
        parsed=SreOpParser().parse_sre(p)
    except Exception as e:
        res.append((r,'PARSEFAIL '+str(e)[:60])); continue
    try:
        found=list(find(parsed))
    except Exception as e:
        res.append((r,'FINDFAIL '+str(e)[:60])); continue
    for x in found:
        if x.starriness>=2 or True:
            res.append((r,f'star={x.starriness} {x.example()[:60]!r}'))
for r,msg in res:
    print(f"{r['file']}:{r['line']}\t{msg}\t{r['pattern'][:90]}")
