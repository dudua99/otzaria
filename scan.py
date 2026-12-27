import sqlite3,sys,collections
con=sqlite3.connect(':memory:')
con.executescript(open(sys.argv[1],encoding='utf8').read())
tract="ברכות שבת עירובין פסחים שקלים יומא סוכה ביצה תענית מגילה חגיגה יבמות כתובות נדרים נזיר סוטה גיטין קידושין סנהדרין מכות שבועות הוריות זבחים מנחות חולין בכורות ערכין תמורה כריתות מעילה תמיד נדה".split()+["ראש השנה","מועד קטן","בבא קמא","בבא מציעא","בבא בתרא","עבודה זרה"]
Q=set('"״\'׳')
def norm(s): return ''.join(c for c in s if c not in Q).strip()
rows=con.execute("select a.acronym,b.id,b.title from Acronyms a join BookAcronyms ba on a.id=ba.acronym_id join Books b on b.id=ba.book_id").fetchall()
by=collections.defaultdict(set)
for a,i,t in rows:
    if any(c in Q for c in a) and ' ' not in a.strip(): by[norm(a)].add((a,i,t))
hits=[]
for n,s in sorted(by.items()):
    for tr in tract:
        if len(n)>=2 and tr.startswith(n) and n!=tr:
            titles={t for _,_,t in s}
            if all(tr not in t for t in titles):
                hits.append((n,tr,sorted(s)))
for n,tr,s in hits:
    print(f"{n}\t<{tr}>\t"+" | ".join(f"{a}->{i}:{t}" for a,i,t in s))
print("multi-book single-word quoted acronyms:",file=sys.stderr)
for n,s in sorted(by.items()):
    ids={i for _,i,_ in s}
    if len(ids)>=4: print(n,len(ids),file=sys.stderr)
