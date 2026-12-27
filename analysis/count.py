import glob,re,sys
t=f=e=s=0
for p in glob.glob(sys.argv[1]+'/*.xml'):
    h=open(p).read(600)
    m=re.search(r'tests="(\d+)" skipped="(\d+)" failures="(\d+)" errors="(\d+)"',h)
    t+=int(m[1]);s+=int(m[2]);f+=int(m[3]);e+=int(m[4])
print('files',len(glob.glob(sys.argv[1]+'/*.xml')),'tests',t,'skipped',s,'failures',f,'errors',e)
