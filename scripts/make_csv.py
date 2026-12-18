# Proposed Meiri -> Bavli links (text evidence only) for Meiri paragraphs that have NO link in the Otzaria v41 DB.
import json,csv,re,sys,collections,os
from buckets import *
EN={'ברכות':'Berakhot','שבת':'Shabbat','עירובין':'Eruvin','פסחים':'Pesachim','יומא':'Yoma','סוכה':'Sukkah','ביצה':'Beitzah','ראש השנה':'Rosh Hashanah','תענית':'Taanit','מגילה':'Megillah','מועד קטן':'Moed Katan','חגיגה':'Chagigah','יבמות':'Yevamot','כתובות':'Ketubot','נדרים':'Nedarim','נזיר':'Nazir','סוטה':'Sotah','גיטין':'Gittin','קידושין':'Kiddushin','בבא קמא':'Bava Kamma','בבא מציעא':'Bava Metzia','בבא בתרא':'Bava Batra','סנהדרין':'Sanhedrin','מכות':'Makkot','שבועות':'Shevuot','עבודה זרה':'Avodah Zarah','הוריות':'Horayot','חולין':'Chullin','נדה':'Niddah','תמיד':'Tamid'}
EST={}  # filled from eval: bucket -> pooled precision on Pesachim/Bava Batra/Bava Metzia
def plain(t,n=14):
    t=re.sub(r'<[^>]+>',' ',t); t=re.sub(r'[\u0591-\u05C7]','',t)
    return ' '.join(t.split()[:n])
def eref(tr,r,meiri):
    a=f"{r[0]}{r[1]}:{r[2]}"
    return f"Meiri on {EN[tr]} {a}" if meiri else f"{EN[tr]} {a}"
D=json.load(open('data.json'))
os.makedirs('out',exist_ok=True)
# precision per bucket, measured on the three fully linked tractates
cal=collections.Counter(); calok=collections.Counter()
for tr in ['פסחים','בבא בתרא','בבא מציעא']:
    out,gem=run(D[tr])
    for o in out:
        if not o['linked']: continue
        b,riv=best(o); k=bucket(b,riv) or 'none'
        cal[k]+=1; calok[k]+=bool(b) and b['g'] in set(o['linked'])
for k in cal: EST[k]=calok[k]/cal[k]
summary=[]
for tr in sys.argv[1:] or list(EN):
    t=D[tr]; out,gem=run(t)
    mtext={m['id']:m['text'] for m in t['meiri']}
    main=[];rev=[]; cnt=collections.Counter(); total=0; unlinked=0
    for o in out:
        total+=1
        if o['linked']: continue
        unlinked+=1
        b,riv=best(o); k=bucket(b,riv)
        if not k: cnt['none']+=1; continue
        cnt[k]+=1
        g=gem[b['g']]
        row=[eref(tr,o['r'],True),eref(tr,g['r'],False),'commentary',k,f"{EST.get(k,0):.3f}",
             'shared-bigrams-same-amud',b['u'],b['ufirst'],len(riv),o['mref'],g['ref'],plain(mtext[o['mid']]),plain(g['text'])]
        (main if k=='A' else rev).append(row)
    hdr=['Ref1','Ref2','Type','bucket','est_precision','method','unique_shared_bigrams','first_match_pos','rivals','heRef1','heRef2','meiri_start','gemara_start']
    slug=EN[tr].replace(' ','_')
    if main:
        with open(f'out/meiri_links_{slug}.csv','w',newline='',encoding='utf-8') as f:
            w=csv.writer(f); w.writerow(hdr[:3]); w.writerows(r[:3] for r in main)
        with open(f'out/meiri_links_{slug}_evidence.csv','w',newline='',encoding='utf-8') as f:
            w=csv.writer(f); w.writerow(hdr); w.writerows(main)
    if rev:
        with open(f'out/meiri_review_{slug}.csv','w',newline='',encoding='utf-8') as f:
            w=csv.writer(f); w.writerow(hdr); w.writerows(sorted(rev,key=lambda r:(r[3],)))
    summary.append((tr,EN[tr],total,total-unlinked,unlinked,cnt['A'],cnt['A2']+cnt['B'],cnt['C'],cnt['D'],cnt['none']))
with open('out/summary.tsv','w',encoding='utf-8') as f:
    f.write('tractate\ten\tparagraphs\tlinked\tunlinked\tmain(A)\treview_B(A2+B)\treview_C\treview_D\tno_evidence\n')
    for s in sorted(summary,key=lambda s:-s[4]): f.write('\t'.join(map(str,s))+'\n')
print({k:(cal[k],round(EST[k],3)) for k in sorted(cal)})
