import glob,sys,xml.etree.ElementTree as E
t=f=e=s=0
for p in glob.glob(sys.argv[1]+'/*.xml'):
    r=E.parse(p).getroot(); t+=int(r.get('tests'));f+=int(r.get('failures'));e+=int(r.get('errors'));s+=int(r.get('skipped'))
print(f'tests={t} failures={f} errors={e} skipped={s}')
