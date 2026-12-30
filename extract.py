import re, sys, os, json, subprocess
root = sys.argv[1]
files = subprocess.check_output(['git','-C',root,'ls-files','lib','packages'],text=True).split()
files=[f for f in files if f.endswith('.dart')]
def parse_lits(src,i):
    s='';interp=False;n=0
    while True:
        while i<len(src) and src[i] in ' \t\r\n': i+=1
        if src.startswith('//',i):
            i=src.index('\n',i); continue
        raw=False
        if src[i]=='r' and i+1<len(src) and src[i+1] in '\'"': raw=True; i+=1
        if i>=len(src) or src[i] not in '\'"': break
        q=src[i:i+3] if src[i:i+3] in ("'''",'"""') else src[i]
        i+=len(q)
        while not src.startswith(q,i):
            c=src[i]
            if c=='\\' and not raw:
                d=src[i+1]
                if d in '\\\'"$': s+=d
                elif d=='n': s+='\n'
                elif d=='t': s+='\t'
                else: s+='\\'+d   # \u etc keep as regex escape
                i+=2; continue
            if c=='$' and not raw: interp=True
            s+=c; i+=1
        i+=len(q); n+=1
    return s,interp,n
out=[];dyn=[]
for f in files:
    src=open(os.path.join(root,f),encoding='utf-8').read()
    for m in re.finditer(r'\bRegExp\(',src):
        s,interp,n=parse_lits(src,m.end())
        line=src.count('\n',0,m.start())+1
        if n==0: dyn.append({'file':f,'line':line,'arg':src[m.end():m.end()+80].split('\n')[0]})
        else:
            j=m.end();d=1
            # approximate matching paren scan for flags
            k=j
            while k<len(src) and d>0 and k<j+3000:
                if src[k]=='(': d+=1
                elif src[k]==')': d-=1
                k+=1
            seg=src[j:k]
            fl={x:bool(re.search(x+r'\s*:\s*true',seg)) for x in ['multiLine','unicode','dotAll']}
            fl['caseSensitive']=not re.search(r'caseSensitive\s*:\s*false',seg)
            out.append({'file':f,'line':line,'pattern':s,'interp':interp,**fl})
json.dump(out,open(sys.argv[2],'w'),ensure_ascii=False)
json.dump(dyn,open(sys.argv[3],'w'),ensure_ascii=False)
print(len(out),len(dyn))
