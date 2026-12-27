import json,re,glob,os,sqlite3
c=sqlite3.connect('file:/root/db/seforim.db?mode=ro',uri=True)
rows=[]
# .sq
for f in sorted(glob.glob('/home/user/otzaria/lib/migration/database/sql/*.sq')):
    txt=open(f).read()
    for m in re.finditer(r'^(\w+):\s*\n(.*?);',txt,re.S|re.M):
        name,sql=m.group(1),m.group(2)
        clean=re.sub(r'/\*.*?\*/','',re.sub(r'--[^\n]*','',sql))
        line=txt[:m.start()].count('\n')+1
        kind='write' if not re.match(r'\s*(SELECT|WITH)',clean,re.I) else 'read'
        plan='-'; st='write (not run on the read-only library)'
        if kind=='read':
            try:
                plan=' ; '.join(r[3] for r in c.execute('EXPLAIN QUERY PLAN '+clean,[None]*clean.count('?')))
                st='EQP ok'
            except Exception as e:
                st='not in v44 schema: '+str(e)[:60]
        rows.append((f'{name}: '+' '.join(clean.split())[:160], f'lib/migration/database/sql/{os.path.basename(f)}:{line}', st, plan[:300]))
for r in json.load(open('/root/ldb/dart_sql.json')):
    st='EQP ok' if r['status']=='ok' else ('other DB (user state / notes / plugins / attached)' if r['plan'][0].startswith('no such table') else 'dynamic SQL: '+r['plan'][0][:60])
    rows.append((r['sql'][:180], f"{r['file']}:{r['line']}", st, ' ; '.join(r['plan'])[:300] if r['status']=='ok' else '-'))
def verdict(p,st):
    if not st.startswith('EQP ok'): return '-'
    big=('link ','line ','tocEntry','line_content','alt_toc_entry')
    if re.search(r'SCAN (l|link|line|tocEntry|tocText|alt_toc_entry|n|a)\b(?! USING COVERING)',p): return 'CHECK: scan (see measured)'
    return 'fine: indexed'
with open('/root/ldb/LOADS.tsv','w') as o:
    o.write('what\tasked by (file:line)\twhen\ttimes per action\tms (v44, warm/cold)\tthread\twho uses the result\tEQP status\tplan (v44)\tverdict\n')
    for what,by,st,plan in rows:
        o.write('\t'.join([what.replace('\t',' '),by,'-','-','-','-','-',st,plan,verdict(plan,st)])+'\n')
print(len(rows))
