import json,re,collections
from db import *
from ana import num
rows=json.load(open('blank_rows.json'))
# group by dep DB line
bydep=collections.defaultdict(list)
for dep,b,homes,ci,loc in rows: bydep[tuple(loc)].append((dep,b,homes,ci))
st=collections.Counter(); perbook=collections.Counter(); left0=[]; still_multi=0
def pnum(ref):
    m=re.search(r' (\d+):(\d+)$',ref); return (int(m.group(1)),int(m.group(2))) if m else None
for (bid,lid),items in bydep.items():
    inc=c.execute("""select l.id,s.heRef from link l join line s on s.id=l.sourceLineId join connection_type ct on ct.id=l.connectionTypeId
      where l.targetLineId=? and ct.name='COMMENTARY' and l.sourceBookId in (382,383,384,385)""",(lid,)).fetchall()
    def addr(he):
        p=[x.strip() for x in he.split(',')]; return (num(p[-2]),num(p[-1]))
    incaddr={lk:addr(he) for lk,he in inc}
    drop=set()
    for dep,b,homes,ci in items:
        a=pnum(b)
        hit=[lk for lk,ad in incaddr.items() if ad==a]
        if hit: drop.update(hit); st['db_link_dropped']+=len(hit); perbook[bid]+=len(hit)
        else: st['csv_row_not_in_db']+=1
    remain=[lk for lk in incaddr if lk not in drop]
    st['lines']+=1
    if not remain: left0.append((bid,lid)); st['lines_left_without_link']+=1
    elif len({incaddr[x] for x in remain})>1: still_multi+=1
print(dict(st),"still multi among affected:",still_multi); json.dump(sorted(bydep_keys:=[list(k) for k in bydep]),open("affected.json","w"))
for b,n in perbook.most_common(): print(n,b,c.execute('select title from book where id=?',(b,)).fetchone()[0])
print('left0',left0[:10])
