import re,sys,json
F=sys.argv[1]
words={}
for l in open('/tmp/olib/words.tsv',encoding='utf8'):
    w,c=l.rstrip('\n').split('\t'); words[w]=int(c)
G={'א':1,'ב':2,'ג':3,'ד':4,'ה':5,'ו':6,'ז':7,'ח':8,'ט':9,'י':10,'כ':20,'ל':30,'מ':40,'נ':50,'ס':60,'ע':70,'פ':80,'צ':90,'ק':100,'ר':200,'ש':300,'ת':400}
def gem(s):
    s=s.replace('"','').replace("'",'')
    if not s or any(ch not in G for ch in s): return None
    v=[G[c] for c in s]
    if v!=sorted(v,reverse=True): return None
    return sum(v)
lines=open(F,encoding='utf8').read().split('\n')
out=[]
for i,l in enumerate(lines):
    for m in re.finditer(r'(\S*?)דף ([^ ]*)',l):
        pre,nxt=m.group(1),m.group(2)
        core=re.sub(r'<[^>]*>','',nxt)
        corel=re.match(r'^([א-ת\'"]*)(.*)$',core)
        letters,tail=corel.group(1),corel.group(2)
        prel=re.sub(r'^.*?([א-ת]*)$',r'\1',pre)
        joined=prel+'דפ'+letters
        jf=words.get(joined.rstrip("'"),0) if letters else 0
        g=gem(letters)
        ctx=l[max(0,m.start()-45):m.end()+35]
        out.append(dict(line=i+1,pre=pre,next=nxt,letters=letters,tail=tail,joined=joined,jf=jf,gem=g,head='<h3>' in l,ctx=ctx,start=m.start()))
json.dump(out,open('/tmp/olib/work/occ.json','w',encoding='utf8'),ensure_ascii=False,indent=0)
