import sys,pickle,re
sys.argv=['x','1']
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('/tmp/w/h/rules.py').read())
seen=set(); out=[]
for r,x in kept:
    if r!='header' or (x[0],x[1]) in seen: continue
    seen.add((x[0],x[1]))
    t=re.sub(r'\s+',' ',clean(text(x[4])).strip())[:40].replace('"','\\"')
    hs=sorted(homes[x[0]])
    out.append(f'        Case("{x[0]}", "{x[1]}", setOf({", ".join(chr(34)+h+chr(34) for h in hs)}), "{t}"),')
print('\n'.join(out))
print(len(out),file=sys.stderr)
