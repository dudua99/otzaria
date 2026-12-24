import json, random, sqlite3, re
random.seed(20261224)
# whole-library sample of windows (every 200th)
W=[]
with open('plan/embed.jsonl',encoding='utf-8') as f:
    for i,l in enumerate(f):
        if i%200==57: W.append(json.loads(l)["embedding_text"])
random.shuffle(W)
Q=[]; heb=re.compile(r'[\u05d0-\u05ea]')
def words(t): return [w for w in t.split() if heb.search(w)]
for t in W:
    ws=words(t)
    if len(ws)<12: continue
    n=random.randint(5,10); s=random.randint(0,len(ws)-n)
    Q.append({"kind":"quote","embedding_text":" ".join(ws[s:s+n])})
    if len(Q)>=1500: break
c=sqlite3.connect('file:db/seforim.db?mode=ro',uri=True)
H=[r[0] for r in c.execute("select text from tocText where length(text) between 6 and 60")]
random.shuffle(H)
for h in H[:900]: Q.append({"kind":"heading","embedding_text":h})
T=["מה הדין ב","האם מותר ","מה הטעם ש","מי אמר ","מהו ","למה ","איך מברכים על ","מתי ","מה פירוש ","מה ההבדל בין "]
for t in W[3000:]:
    ws=words(t)
    if len(ws)<6: continue
    s=random.randint(0,len(ws)-3); Q.append({"kind":"question","embedding_text":random.choice(T)+" ".join(ws[s:s+random.randint(2,4)])+"?"})
    if sum(q["kind"]=="question" for q in Q)>=600: break
random.shuffle(Q)
with open('s/queries.jsonl','w',encoding='utf-8') as o:
    for q in Q: o.write(json.dumps(q,ensure_ascii=False)+"\n")
print(len(Q), len(W))
