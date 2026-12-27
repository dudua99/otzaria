import re,glob,sqlite3,os,sys,json
c=sqlite3.connect('file:/root/db/seforim.db?mode=ro',uri=True)
ROOT='/home/user/otzaria/'
lit=re.compile(r"(?:r?'''(.*?)'''|r?\"\"\"(.*?)\"\"\"|r?'((?:[^'\\\n]|\\.)*)'|r?\"((?:[^\"\\\n]|\\.)*)\")",re.S)
res=[]
for f in sorted(glob.glob(ROOT+'lib/**/*.dart',recursive=True)):
    src=open(f).read()
    # find literal runs (adjacent literals separated only by whitespace/comments/+)
    pos=0; runs=[]
    for m in lit.finditer(src):
        s=m.group(1) or m.group(2) or m.group(3) or m.group(4) or ''
        if runs and re.fullmatch(r'[\s+]*',src[runs[-1][1]:m.start()]):
            runs[-1][1]=m.end(); runs[-1][2]+=s
        else:
            runs.append([m.start(),m.end(),s])
    for a,b,s in runs:
        if not re.search(r'^\s*(SELECT|WITH)\b',s,re.I|re.S) or not re.search(r'\bFROM\b',s,re.I): continue
        line=src[:a].count('\n')+1
        sql=re.sub(r'\$\{[^}]*\}|\$\w+','?',s)  # interpolations -> ?
        sql=sql.replace('\\n',' ')
        try:
            plan=[r[3] for r in c.execute('EXPLAIN QUERY PLAN '+sql,[None]*sql.count('?'))]
            st='ok'
        except Exception as e:
            plan=[str(e)]; st='err'
        res.append(dict(file=f[len(ROOT):],line=line,sql=' '.join(s.split())[:400],status=st,plan=plan))
json.dump(res,open('/root/ldb/dart_sql.json','w'),ensure_ascii=False,indent=0)
ok=[r for r in res if r['status']=='ok']; err=[r for r in res if r['status']=='err']
print(len(res),'statements; ok',len(ok),'err',len(err))
import collections
print(collections.Counter(r['plan'][0].split(':')[0] for r in err).most_common(15))
big={'line','link','tocEntry','line_content','alt_toc_entry','line_note','line_alt_toc','line_toc','tocText','link_anchor','link_range','link_coverage','line_divine_name','version_line','line_ref','line_dh','book_acronym','alt_toc_entry_number','line_note_divine_name'}
for r in ok:
    bad=[p for p in r['plan'] if (re.match(r'SCAN (\w+)',p) and re.match(r'SCAN (\w+)',p).group(1) in big and 'COVERING' not in p) ]
    if bad: print('FULLSCAN',r['file'],r['line'],bad,'::',r['sql'][:150])
