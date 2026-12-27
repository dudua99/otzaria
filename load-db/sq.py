import re,glob,sqlite3,time,sys,os
c=sqlite3.connect('file:/root/db/seforim.db?mode=ro',uri=True)
tables={r[0] for r in c.execute("select name from sqlite_master where type='table'")}
out=[]
for f in sorted(glob.glob('/home/user/otzaria/lib/migration/database/sql/*.sq')):
    txt=open(f).read()
    for m in re.finditer(r'^(\w+):\s*\n(.*?);',txt,re.S|re.M):
        name,sql=m.group(1),m.group(2)
        sql=re.sub(r'/\*.*?\*/','',sql)
        sql=re.sub(r'--[^\n]*','',sql)
        line=txt[:m.start()].count('\n')+1
        if not re.match(r'\s*(SELECT|WITH)',sql,re.I):
            out.append((os.path.basename(f),line,name,'write','',0)); continue
        try:
            plan=[r[3] for r in c.execute('EXPLAIN QUERY PLAN '+sql, [None]*sql.count('?') if ':' not in sql else {})]
        except Exception as e:
            plan=['ERR '+str(e)]
        flags=[p for p in plan if p.startswith('SCAN') and 'USING' not in p or 'TEMP B-TREE' in p or p.startswith('ERR')]
        out.append((os.path.basename(f),line,name,'select',' ; '.join(plan),' | '.join(flags)))
for o in out:
    if o[5]: print(o[0],o[1],o[2],'::',o[5])
print(len(out),'statements;',sum(1 for o in out if o[5]),'flagged')
