import sqlite3, sys, re, collections
db = sqlite3.connect('/root/lib43/seforim.db')
HEB = {'א':1,'ב':2,'ג':3,'ד':4,'ה':5,'ו':6,'ז':7,'ח':8,'ט':9,'י':10,'כ':20,'ך':20,'ל':30,'מ':40,'ם':40,'נ':50,'ן':50,'ס':60,'ע':70,'פ':80,'ף':80,'צ':90,'ץ':90,'ק':100,'ר':200,'ש':300,'ת':400}
def gem(s):
    s = re.sub(r'[^א-ת]', '', s)
    return sum(HEB.get(c,0) for c in s) if s else None
for book in (7919, 5966):
    title = db.execute('select title from book where id=?',(book,)).fetchone()[0]
    rows = db.execute('''select ml.lineIndex, bl.heRef, bl.lineIndex from link k join connection_type c on c.id=k.connectionTypeId
      join line ml on ml.id=k.targetLineId join line bl on bl.id=k.sourceLineId
      where k.sourceBookId=383 and k.targetBookId=? and c.name='COMMENTARY' and bl.heRef is not null
      order by ml.lineIndex, bl.lineIndex, k.sourceBookId, k.id''',(book,)).fetchall()
    toc = db.execute('''select e.level, t.text, l.lineIndex from tocEntry e join tocText t on t.id=e.textId join line l on l.id=e.lineId where e.bookId=? order by l.lineIndex, e.level''',(book,)).fetchall()
    simans = [(li, gem(t.replace('סימן',''))) for lv,t,li in toc if t.startswith('סימן')]
    sk = [(li, t) for lv,t,li in toc if not t.startswith('סימן') and lv>=2 and li>simans[0][0]] if simans else []
    def siman_at(li):
        cur=None
        for sli,n in simans:
            if sli<=li: cur=n
            else: break
        return cur
    # markers per existing algorithm (first row per comment line)
    seen=set(); markers=[]; prev=None; first_by_line={}
    for li, ref, bli in rows:
        if li in first_by_line: continue
        first_by_line[li]=ref
        if ref!=prev:
            markers.append((li, ref)); prev=ref
    # stats
    total_lines = db.execute('select count(*) from line where bookId=?',(book,)).fetchone()[0]
    sk_lines = len(sk)
    linked = len(first_by_line)
    multi = sum(1 for li,c in collections.Counter(r[0] for r in rows).items() if len(set(r[1] for r in rows if r[0]==li))>1)
    # siman mismatch and monotonic
    mism=[]; back=[]
    last = {}
    for li, ref in sorted(first_by_line.items()):
        m = re.match(r'שולחן ערוך, יורה דעה, (\S+), (\S+)$', ref)
        s_ref, seif = gem(m.group(1)), gem(m.group(2))
        s_book = siman_at(li)
        if s_ref != s_book: mism.append((li, s_book, ref))
        if s_book in last and seif < last[s_book][1]: back.append((li, s_book, last[s_book], ref))
        last[s_book]=(li, seif)
    # ס"ק (h3) whose following text line has no link
    textlines = {li+1 for li,t in sk}
    unlinked = sorted(textlines - set(first_by_line))
    print(f'== {book} {title}: lines={total_lines} simanim={len(simans)} sk_headings={sk_lines} linked_comment_lines={linked} lines_with_>1_seif={multi} markers={len(markers)}')
    print(f'   siman mismatch (link siman != book siman heading): {len(mism)}', mism[:8])
    print(f'   backwards seif within siman: {len(back)}', back[:8])
    print(f'   sk text lines without link: {len(unlinked)}', unlinked[:30])
    print('   first markers:', markers[:6])
