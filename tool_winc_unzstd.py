import sys, zstandard
class Cat:
    def __init__(self, paths): self.files=[open(p,'rb') for p in paths]; self.i=0
    def read(self, n=-1):
        while self.i < len(self.files):
            b=self.files[self.i].read(n)
            if b: return b
            self.i+=1
        return b''
src=Cat(sys.argv[1:-1])
with open(sys.argv[-1],'wb') as out:
    zstandard.ZstdDecompressor().copy_stream(src, out, read_size=1<<22, write_size=1<<22)
print('ok')
