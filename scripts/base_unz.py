import sys, hashlib, time, resource, zstandard as z
t=time.time(); h=hashlib.sha256(); d=z.ZstdDecompressor()
fs=[open(f,'rb') for f in sys.argv[1:3]]
class C:
    def read(self,n):
        r=fs[0].read(n)
        return r if r else fs[1].read(n)
r=d.stream_reader(C(), read_size=1<<20)
with open(sys.argv[3],'wb') as o:
    while True:
        c=r.read(1<<24)
        if not c: break
        h.update(c); o.write(c)
print('sha256',h.hexdigest(),'seconds',round(time.time()-t,1),'peakRSS_MB',resource.getrusage(resource.RUSAGE_SELF).ru_maxrss//1024)
