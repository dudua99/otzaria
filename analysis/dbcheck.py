from map import *
import random
lines_cache={}
def lines(bid):
    if bid not in lines_cache:
        d=collections.defaultdict(list)
        for lid,li,h in c.execute('select id,lineIndex,heRef from line where bookId=?',(bid,)):
            if h: d[re.sub(r'\s+',' ',h)].append((lid,li))
        lines_cache[bid]=d
    return lines_cache[bid]
def find_line(ref):
    r=he_ref(ref)
    if r[0] is None or r[0] not in tb: return None,None
    ht,nums,pre=r; bid=tb[ht]; L=lines(bid)
    hits=[x for h,v in L.items() if h.endswith(', '+nums) or h==ht+', '+nums for x in v]
    if pre:
        hn=heT.get(pre)  # node is a base book name like Genesis
        hits=[x for h,v in L.items() if (', '+nums) in h+'$' and h.endswith(', '+nums) and hn and (', '+hn+',') in h for x in v] or hits
    if len(hits)!=1: return bid,None
    return bid,hits[0][0]
COM=1
st=collections.Counter(); found=[]; per_dep=collections.defaultdict(set)
for dep,base,homes,dt,k in cand:
    dbid,dl=find_line(dep)
    bbid,_=None,None
    btitle,baddr=base.rsplit(' ',1); bh=heT.get(btitle); bb=tb.get(bh)
    if dl is None or bb is None: st['unmapped']+=1; continue
    ch,v=baddr.split(':'); v1=int(v.split('-')[0])
    bl=[x[0] for x in lines(bb).get(f"{bh}, {heb(int(ch))}, {heb(v1)}",[])]
    if len(bl)!=1: st['base_unmapped']+=1; continue
    lk=c.execute('select id,connectionTypeId from link where ((sourceLineId=? and targetLineId=?) or (sourceLineId=? and targetLineId=?))',(bl[0],dl,dl,bl[0])).fetchall()
    types=collections.Counter(t for _,t in lk)
    if types.get(COM): st['found_COMMENTARY']+=1; found.append((dep,base,dl,bl[0],[i for i,t in lk if t==COM],k)); per_dep[dl].update(i for i,t in lk if t==COM)
    elif lk: st['found_other_type']+=1
    else: st['no_db_link']+=1
print(dict(st))
# remaining commentary links per dep line
left0=[]
for dl,dem in per_dep.items():
    allc={i for (i,) in c.execute('select id from link where connectionTypeId=1 and (sourceLineId=? or targetLineId=?)',(dl,dl))}
    if not (allc-dem): left0.append(dl)
print('dep lines demoted:',len(per_dep),'left with no COMMENTARY:',len(left0))
json.dump(dict(found=found,left0=left0),open('/home/user/data/found.json','w'),ensure_ascii=False)
