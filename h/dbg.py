import sys; sys.argv=['x','1']
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('/tmp/w/h/rules.py').read())
x=[x for x in f if x[0]=="Ibn Ezra on Leviticus 4:28:2"]
print(x)
for y in x:
    print(repr(text(y[4])), words(clean(text(y[4]))), vwords(y[3],4,26), homeset(y[0],y[3],4))
