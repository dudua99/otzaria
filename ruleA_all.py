import pickle,re,sys,collections
sys.path.insert(0,'/tmp/w/h')
from txt import text
fin=pickle.load(open('/tmp/w/q/kfin.pkl','rb'))
HEB={c:v for c,v in zip('אבגדהוזחטיכלמנסעפצקרשת',[1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400])}
hn=lambda s:sum(HEB.get(ch,0) for ch in re.sub('[\'"״׳]','',s))
def rng(b):
    m=re.match(r'(.*) (\d+):(\d+)(?:-(\d+))?$',b); return m[1],int(m[2]),int(m[3]),int(m[4] or m[3])
L=set(); by=collections.Counter(); ex=[]
for x in fin:
    t,ch,va,vb=rng(x[1]); c=re.sub(r'[\u0591-\u05C7]','',text(x[4]))
    if any(hn(m[1])<=vb and va<=hn(m[2]) for m in re.finditer(r'[\[(]\s*([א-ת]{1,3})\s*[-–־]\s*([א-ת]{1,3})\s*[\])]',c)):
        for l in x[5]:
            if l not in L: L.add(l); by[re.sub(r' on .*','',x[2])]+=1
        if len(ex)<12: ex.append(f'{x[0]} -> {x[1]}')
print('rule A (range header anywhere in the comment) would keep',len(L),'links:',by.most_common(10))
print('\n'.join(ex))
