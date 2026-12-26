import re,sys
exec(open('cmp.py').read().split("b=load(")[0])
B=load(sys.argv[1]); A=load(sys.argv[2])
m={'ב"ק':'בבא קמא','בק':'בבא קמא','ב"מ':'בבא מציעא','במ':'בבא מציעא','ב"ב':'בבא בתרא','בב':'בבא בתרא','ר"ה':'ראש השנה','רה':'ראש השנה','ע"ז':'עבודה זרה','עז':'עבודה זרה','מו"ק':'מועד קטן','מוק':'מועד קטן','ט"י':'טבול יום','מע"ש':'מעשר שני'}
bav=["ברכות","שבת","עירובין","פסחים","שקלים","יומא","סוכה","ביצה","ראש השנה","תענית","מגילה","מועד קטן","חגיגה","יבמות","כתובות","נדרים","נזיר","סוטה","גיטין","קידושין","בבא קמא","בבא מציעא","בבא בתרא","סנהדרין","מכות","שבועות","עבודה זרה","הוריות","זבחים","מנחות","חולין","בכורות","ערכין","תמורה","כריתות","מעילה","תמיד","נדה"]
def tract(q):
  for t in q.split():
    if t in m: return m[t]
  for t in bav:
    if t in q: return t
  return None
for i in B:
  q=B[i]['q']; rb=B[i]['rows']; ra=A[i]['rows']
  if [r[1:4] for r in rb]==[r[1:4] for r in ra]: continue
  t=tract(q)
  sb=set(r[1:4] for r in rb); sa=set(r[1:4] for r in ra)
  gone=[r for r in rb if r[1:4] not in sa]; new=[r for r in ra if r[1:4] not in sb]
  rel=lambda r: t is not None and t in r[1]
  gr=sum(map(rel,gone)); nr=sum(map(rel,new))
  print(f"{q}\tB1={rb[0][1] if rb else '-'}\tA1={ra[0][1] if ra else '-'}\tgone {len(gone)} (rel {gr})\tnew {len(new)} (rel {nr})\ttract={t}")
