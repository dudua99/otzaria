import pickle,collections
meta,tot,typ,blank=pickle.load(open('/tmp/sx/pairs.pkl','rb'))
def g(c,a,b): return c.get(tuple(sorted((a,b))),0)
works=['Chidushei Halachot','Chokhmat Shlomo','Penei Yehoshua','Maharam Schiff','Rashash','Maharam','Gilyon HaShas','Haggahot Ya\'avetz','Arukh LaNer','Chiddushei Rabbi Akiva Eiger','Korban Netanel','Maharsha']
for w in works:
  for sib in ['Tosafot','Rashi']:
    vols=0;chained=0;unch=0;typed_unch=0;typed_ch=0
    for d,m in meta.items():
      if m['coll']!=w or not m['dep'] or len(m['base'])!=1: continue
      p=m['base'][0]; s=f'{sib} on {p}'
      if s not in meta: continue
      nds=g(tot,d,s); ndp=g(tot,d,p)
      if g(typ,d,s)==0: continue
      vols+=1
      if ndp and nds/ndp>=0.8: chained+=1; typed_ch+=g(typ,d,s)
      else: unch+=1; typed_unch+=g(typ,d,s)
    if vols: print(f"{w:28} -> {sib:8} vols {vols:3} chained-by-volume {chained:3} not {unch:3} | typed rows in chained {typed_ch:5} in not-chained {typed_unch:5}")
