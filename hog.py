import sys, time, mmap
mb=int(sys.argv[1]); n=mb*1024*1024
b=bytearray(n)
for i in range(0,n,4096): b[i]=1
print("hog ready",mb,flush=True)
# keep touching like active apps: sweep all pages every ~2s
while True:
    t=time.time()
    for i in range(0,n,4096): b[i]=(b[i]+1)&255
    time.sleep(max(0,2-(time.time()-t)))
