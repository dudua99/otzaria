import pickle,collections,re,json,random
homes,blanks=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
ADDR=re.compile(r'^(\d+):(\d+)(?:-(\d+))?$')
def ta(ref):
    i=ref.rstrip().rfind(' '); return ref[:i], ref[i+1:]
def chrange(ref):
    t,a=ta(ref); m=ADDR.match(a)
    if not m: return None
    ch,f=int(m[1]),int(m[2]); l=int(m[3]) if m[3] else f
    return None if l<f else (ch,f,l)
def top(ref): return ta(ref)[1].split(':')[0].split('-')[0]
def depaddr(ref):
    a=ta(ref)[1].split(':'); 
    try: return int(a[0]),int(a[1])
    except: return None
KNOWN={("Genesis 7:1","Rashi on Genesis 7:11:1"),("Genesis 7:5","Rashi on Genesis 7:7:2"),("Genesis 9:1","Rashi on Genesis 9:7:1"),("Genesis 9:1","Rashi on Genesis 9:9:1"),("Genesis 26:16","Rashi on Genesis 26:29:1"),("Deuteronomy 31:23","Ramban on Deuteronomy 31:14:1")}
def gate(dep,base):
    # mirrors patched isSameChapterMishnahCitation(segmentAligned=false)
    import re as _
    if not _.match(r'^\d+:\d+(:\d+)*$', ta(dep)[1]): return False
    cr=chrange(base)
    if not cr: return False
    bt=ta(base)[0]; has=False
    for h in homes.get(dep,()):
        if ta(h)[0]!=bt: continue
        has=True; hr=chrange(h)
        if not hr: return False
        if hr[0]==cr[0] and hr[1]<=cr[2] and cr[1]<=hr[2]: return False
    return has
stats=collections.Counter(); demoted=[]
for dep,base,dt,bt in blanks:
    if (base,dep) in KNOWN: stats['known']+=1; continue
    dtok,btok=top(dep),top(base)
    if not(dtok.isdigit() and btok.isdigit()): stats['nonnum']+=1; continue
    if dtok!=btok: stats['otherchapter_ref']+=1; continue
    stats['samechapter']+=1
    if gate(dep,base): demoted.append((dep,base,dt,bt))
    else:
        stats['kept_nohome' if not homes.get(dep) else 'kept_overlap_or_shape']+=1
print(stats,'demoted',len(demoted),'books',len({d[2] for d in demoted}))
pickle.dump(demoted,open('/tmp/w/h/demoted.pkl','wb'))
# red flags
own=[d for d in demoted if depaddr(d[0]) and chrange(d[1]) and depaddr(d[0])[0]==chrange(d[1])[0] and chrange(d[1])[1]<=depaddr(d[0])[1]<=chrange(d[1])[2]]
print('RED own-address verse demoted:',len(own)); [print('  ',x[:2],sorted(homes[x[0]])) for x in own[:15]]
oth=[d for d in demoted if not any(chrange(h) and chrange(h)[0]==chrange(d[1])[0] for h in homes[d[0]])]
print('homes only in other chapters:',len(oth)); [print('  ',x[:2],sorted(homes[x[0]])) for x in oth[:10]]
multi=[d for d in demoted if len(homes[d[0]])>1]; print('multi-home demoted',len(multi))
rng=[d for d in demoted if any(chrange(h) and chrange(h)[1]!=chrange(h)[2] for h in homes[d[0]])]; print('range-home demoted',len(rng))
brng=[d for d in demoted if chrange(d[1])[1]!=chrange(d[1])[2]]; print('base-range demoted',len(brng))
num=[d for d in demoted if d[3][0] in 'I' and d[3].split()[0] in ('I','II')]; print('numbered books demoted',len(num), collections.Counter(d[3] for d in num).most_common(5))
print(collections.Counter(d[2] for d in demoted).most_common(25))
