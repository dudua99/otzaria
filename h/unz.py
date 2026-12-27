import zstandard,sys,tarfile
mode=sys.argv[1]
if mode=='db':
    with open('/tmp/w/data/v44.db','wb') as out:
        d=zstandard.ZstdDecompressor(max_window_size=2**31)
        class Cat:
            def __init__(s,fs): s.fs=[open(f,'rb') for f in fs]; s.i=0
            def read(s,n):
                while s.i<len(s.fs):
                    b=s.fs[s.i].read(n)
                    if b: return b
                    s.i+=1
                return b''
        d.copy_stream(Cat(['/tmp/w/data/v44.part-000','/tmp/w/data/v44.part-001']),out)
else:
    d=zstandard.ZstdDecompressor(max_window_size=2**31)
    with open('/tmp/w/data/sef.tar.zst','rb') as f, d.stream_reader(f) as r:
        t=tarfile.open(fileobj=r,mode='r|')
        n=0
        for m in t:
            if '/links/' in m.name or '/schemas/' in m.name or m.name.startswith(('links/','schemas/')):
                t.extract(m,'/tmp/w/data/sefx',filter='data'); n+=1
        print('extracted',n)
