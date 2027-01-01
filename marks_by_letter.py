import re,glob,collections,sys
MN='\u0591-\u05C7\u034F'  # approx \p{Mn} in Hebrew block (05BE maqaf,05C0,05C3,05C6 are not Mn)
mn=r'[\u0591-\u05BD\u05BF\u05C1\u05C2\u05C4\u05C5\u05C7\u034F]'
pat=re.compile(r'י('+mn+r'*)ה('+mn+r'*)ו('+mn+r'*)ה('+mn+r'*)')
TAAM=lambda c: 0x591<=ord(c)<=0x5AF
stat=collections.Counter()
tot=0
for f in sorted(glob.glob('/tmp/tanach/p_*.txt')):
    s=open(f,encoding='utf-8').read()
    for m in pat.finditer(s):
        g=[m.group(i) for i in range(1,5)]
        if not any(TAAM(c) for x in g for c in x): continue
        tot+=1
        for i,x in enumerate(g,1):
            for c in x:
                if TAAM(c) or c=='\u05BD':
                    stat[(i,'U+%04X'%ord(c))]+=1
print('names with teamim:',tot)
for k,v in sorted(stat.items()): print(k,v)
