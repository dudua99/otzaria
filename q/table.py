import sys,os,pickle,re,collections,io,contextlib
sys.argv=['x','1',os.environ['EXEMPT']]
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('/tmp/w/h/rules_d.py').read())
book=lambda dt: re.sub(r' on .*','',dt)
kept_ex=collections.Counter(); 
for r,x in kept:
    if r=='exempt': kept_ex[book(x[2])]+=len(x[5])
# sample labels
lab=collections.defaultdict(collections.Counter)
for s in ('s1','s2','s3'):
    L=dict(l.split() for l in open(f'/tmp/w/q/{s}.labels'))
    for e in open(f'/tmp/w/q/{s}.txt').read().split('\n'):
        m=re.match(r'#(\d+) (\d+) (.*?)( on .*| \d.*) -> ',e)
        if m: lab[m[3]][L[m[1]]]+=1
qa=collections.defaultdict(collections.Counter)
for line in open('/tmp/w/q/MY-SAMPLE.tsv').readlines()[1:]:
    f=line.rstrip('\n').split('\t'); qa[book(re.sub(r' \d.*','',f[2]))][{'reference':'R','doubt':'D','REAL HOME':'H'}[f[5]]]+=1
print('| מפרש | קישורים שנשארים פירוש | מדגם שלי (בית/ספק/הפניה) | מדגם ה-QA (בית/ספק/הפניה) |')
print('|---|---|---|---|')
for b,n in kept_ex.most_common():
    a=lab.get(b,collections.Counter()); q=qa.get(b,collections.Counter())
    print(f'| {b} | {n:,} | {a["H"]}/{a["D"]}/{a["R"]} | {q["H"]}/{q["D"]}/{q["R"]} |')
print('total exempt-kept',sum(kept_ex.values()))
print()
for b in sorted(set(lab)|set(qa)):
    if b in kept_ex: continue
    a=lab.get(b,collections.Counter()); q=qa.get(b,collections.Counter())
    print(f'| {b} (נשאר בשער) | | {a["H"]}/{a["D"]}/{a["R"]} | {q["H"]}/{q["D"]}/{q["R"]} |')
