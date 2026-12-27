import sys,re
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text
def nn(s): return re.sub(r'[\u0591-\u05C7]','',s.replace('\u05be',' ')).replace('&nbsp;',' ')
import pickle
f=pickle.load(open('/tmp/w/h/found.pkl','rb'))
for a in sys.argv[1:]:
    if ' on ' in a:
        x=[x for x in f if x[0]==a]; print(a, '|', nn(text(x[0][4]))[:150] if x else 'NA')
    else:
        t,ad=a.rsplit(' ',1); ch,v=map(int,ad.split(':')); _,li=lid(t,[ch,v]); print(a,'|',nn(text(li)))
