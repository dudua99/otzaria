import os, time, sys, collections
out=open(sys.argv[1],'w')
hz=os.sysconf('SC_CLK_TCK')
prev={}
while True:
    pids=[p for p in os.listdir('/proc') if p.isdigit()]
    app=None
    for p in pids:
        try:
            if open(f'/proc/{p}/comm').read().strip()=='otzaria': app=p
        except: pass
    if not app: time.sleep(0.5); continue
    now=time.time(); agg=collections.Counter()
    try:
        for t in os.listdir(f'/proc/{app}/task'):
            try:
                st=open(f'/proc/{app}/task/{t}/stat').read()
                name=st[st.index('(')+1:st.rindex(')')]
                f=st[st.rindex(')')+2:].split()
                cpu=int(f[11])+int(f[12])
                key=(app,t)
                d=cpu-prev.get(key,cpu); prev[key]=cpu
                if d: 
                    import re
                    agg[re.sub(r'[-:]?\d+$','',name)]+=d*1000//hz
            except Exception: pass
    except Exception: pass
    if agg:
        out.write(time.strftime('%H:%M:%S',time.gmtime(now))+'.%03d '%int(now%1*1000)+' '.join(f'{k}={v}' for k,v in agg.most_common(8))+'\n'); out.flush()
    time.sleep(0.5)
