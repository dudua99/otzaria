import json,re,subprocess,sys,os
root='/home/user/otzaria'
regs=json.load(open('/tmp/w/regs.json'))
fuzz={}
for f in ['/tmp/w/fuzz0.txt','/tmp/w/fuzz_70.txt','/tmp/w/fuzz_330.txt','/tmp/w/fuzz_600.txt']:
    for l in open(f):
        p=l.rstrip('\n').split('\t')
        if p[0]=='SUPER': fuzz[int(p[1])]=(p[3],p[4],p[5])
real={}
for f in ['/tmp/w/real_0.txt','/tmp/w/real_300.txt','/tmp/w/real_600.txt']:
    for l in open(f):
        p=l.rstrip('\n').split('\t')
        if len(p)>8: real[int(p[1])]=dict(kv.split('=') for kv in p[3:9])
out=[]
for i,r in enumerate(regs):
    src=open(os.path.join(root,r['file']),encoding='utf-8').read().split('\n')
    ln=r['line']-1
    # assigned name
    name=None
    for k in range(ln,max(ln-3,-1),-1):
        m=re.search(r'(?:final|const|static|var|RegExp\??)\s+(?:RegExp\??\s+)?(_?\w+)\s*=\s*(?:\n|RegExp|$)',src[k]) or re.search(r'(_?\w+)\s*=\s*$',src[k])
        if m: name=m.group(1); break
    uses=[]
    if name:
        for j,l in enumerate(src):
            if re.search(r'\b'+re.escape(name)+r'\b',l) and j!=ln and not re.search(r'(final|static|const)\s.*\b'+re.escape(name)+r'\s*=',l):
                uses.append(f"{j+1}:{l.strip()[:90]}")
    else:
        uses.append(f"{ln+1}:inline:{' '.join(s.strip() for s in src[max(ln-1,0):ln+2])[:150]}")
    iso='isolate-file' if re.search(r'Isolate\.run|compute\(|Isolate\.spawn','\n'.join(src)) else ''
    rr=real.get(i,{})
    out.append([f"{r['file']}:{r['line']}", r['pattern'].replace('\t','\\t').replace('\n','\\n'), 'interp' if r['interp'] else '', fuzz.get(i,('','',''))[0], fuzz.get(i,('','',''))[1].replace('t(1.5k)=','').replace(' t(6k)=','/'), fuzz.get(i,('','',''))[2], rr.get('mix1M',''), rr.get('longMax',''), name or '', iso, ' | '.join(uses[:4])])
with open('/tmp/w/ledger_auto.tsv','w') as f:
    f.write('\t'.join(['site','pattern','dynamic','fuzz_growth','fuzz_ms_1.5k/6k','fuzz_input','real_ms_per_1MB','real_longest_line_ms','name','file_uses_isolate','uses'])+'\n')
    for o in out: f.write('\t'.join(map(str,o))+'\n')
print(len(out))
