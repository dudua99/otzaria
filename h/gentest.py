import sys,pickle,csv,re
sys.argv=['x','1']
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('/tmp/w/h/rules.py').read())
rows=list(csv.DictReader(open('/tmp/w/h/RANGE-HEADERS.tsv'),delimiter='\t'))
byp={(x[0],x[1]):x for x in f}
out=[]
for r in rows:
    x=byp[(r['comment'],r['demoted_base'])]
    t=clean(text(x[4])).strip()
    t=re.sub(r'\s+',' ',t)[:40].replace('"','\\"')
    hs=sorted(homes[x[0]])
    out.append(f'        Case("{x[0]}", "{x[1]}", setOf({", ".join(chr(34)+h+chr(34) for h in hs)}), "{t}"),')
print('\n'.join(out))
