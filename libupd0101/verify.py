import json,re,sys
exec(open('/tmp/w/diff.py').read().split('for b in map')[0])
marks=json.load(open('/tmp/w/marks.json'))
log=open(sys.argv[1]).read()
def strip(s): return re.sub(r'\s+',' ',re.sub('<[^>]+>','',s)).strip()
for m in marks:
    z=lines(n,m['id'])
    for mk in m['marks']:
        tag=f"{m['id']}:{mk['old']}"
        exp=mk['new']+1
        found=re.findall(r'NOTE-PLACED .* line=(\d+) end=\S+ status=(\S+) .*"libupd '+mk['kind']+' '+tag+'"',log)
        txt=lambda ln: strip(z[ln-1])[:50] if 0<ln<=len(z) else None
        for ln,st in found:
            ln=int(ln); print(f"NOTE {m['title']} {mk['kind']} old={mk['old']+1} expected={exp} got={ln} status={st} {'OK' if ln==exp else 'WRONG'} sel_in_line={mk['sel'] in strip(z[ln-1]) if 0<ln<=len(z) else None}")
        if mk['kind']=='moved':
            b=re.findall(r'BOOKMARK "libupd '+tag+r'" .* index=(\d+)',log)
            for i in b:
                i=int(i); print(f"BOOKMARK {m['title']} index={i} expected={mk['new']} {'OK' if i==mk['new'] else 'WRONG'} text_at_index={strip(z[i])[:40]!r} expected_text={strip(z[mk['new']])[:40]!r}")
        else:
            b=re.findall(r'HISTORY "libupd hist '+tag+r'" .* index=(\d+)',log)
            for i in b:
                i=int(i); print(f"HISTORY {m['title']} index={i} expected={mk['new']} {'OK' if i==mk['new'] else 'WRONG'}")
