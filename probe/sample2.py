# usage: sample.py <pid> <out.tsv> <seconds>  -- samples per-thread utime+stime (ticks) every 250 ms
import os,sys,time
pid=int(sys.argv[1]); out=open(sys.argv[2],'w'); dur=float(sys.argv[3])
hz=os.sysconf('SC_CLK_TCK'); t0=time.time()
out.write('epoch_ms\ttid\tname\tcpu_ms\n')
while time.time()-t0<dur:
    now=int(time.time()*1000)
    try: tids=os.listdir(f'/proc/{pid}/task')
    except FileNotFoundError: break
    for tid in tids:
        try:
            st=open(f'/proc/{pid}/task/{tid}/stat').read()
            name=st[st.index('(')+1:st.rindex(')')]; f=st[st.rindex(')')+2:].split()
            out.write(f'{now}\t{tid}\t{name}\t{(int(f[11])+int(f[12]))*1000//hz}\n')
        except Exception: pass
    try:
        f=open(f"/proc/{pid}/stat").read(); f=f[f.rindex(")")+2:].split()
        out.write(f"{now}\tchildren\tchildren\t{(int(f[13])+int(f[14]))*1000//hz}\n")
    except Exception: pass
    out.flush(); time.sleep(0.25)
