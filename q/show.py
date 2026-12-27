import sys,re
t=open(sys.argv[1]).read().split('\n#')
a,b=int(sys.argv[2]),int(sys.argv[3])
for e in t:
    e=e.lstrip('#'); m=re.match(r'(\d+) ',e)
    if not m or not a<=int(m[1])<=b: continue
    L=e.split('\n'); print('#'+L[0]); 
    for x in L[1:]:
        n=int(sys.argv[4]) if x.startswith('  C') else 95
        print(x[:n])
