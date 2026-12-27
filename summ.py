import re,sys,collections
for f in sys.argv[1:]:
    L=open(f).read().split('\n')
    cur=None;n=0;bad=[];sel=None
    for l in L:
        m=re.match(r"DPR(\S+) L(\d+) word=\[(.*?)\] next=\[(.*?)\] at=(\S+)",l)
        if m: cur=m.groups(); continue
        m=re.match(r"PROBE8332 sel=\[(.*?)\] rs=",l)
        if m and cur:
            n+=1; sel=m.group(1)
            # extra letter = selection contains a letter of next word that the user did not reach
            word,nxt,at=cur[2],cur[3],cur[4]
            s=sel.strip()
            ok = s in (word, word.rstrip(".,:'"), word.rstrip('.,:')) or (at=='dbldrag' and s.startswith(word.rstrip(".,:")) and s.endswith(nxt.rstrip(".,:'")) ) or (at=='dbldrag' and nxt.startswith(s.split(' ')[-1]) and len(s.split(' ')[-1])>1)
            if not ok: bad.append((cur,sel))
        m=re.match(r"PROBE8332 target=\[(.*?)\] tpl=",l)
        if m and cur and m.group(1)!='null' and m.group(1)!=sel: bad.append((cur,'target',m.group(1)))
    print(f,'cases',n,'bad',len(bad)); [print(' ',b) for b in bad[:10]]
