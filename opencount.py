import sys,collections
L=[x for x in (l.rstrip('\n').split('\t') for l in open(sys.argv[1],errors='replace')) if len(x)>2 and x[0] in ('MARK','SQL','REQ') and x[1].isdigit()]
segs=[];cur=None
for r in L:
    if r[0]=='MARK':
        if r[2]=='open': cur=[int(r[1]),None]
        elif r[2]=='open-end' and cur: cur[1]=int(r[1]); segs.append(cur); cur=None
out=[]
for a,b in segs:
    rows=[r for r in L if r[0]!='MARK' and a<=int(r[1])<=b]
    lr=sum(1 for r in rows if r[0]=='REQ' and r[2]=='linksRange')
    big=[r for r in rows if r[0]=='SQL' and ('WITH win(id, bookId)' in r[6] or 'WITH window_anchors' in r[6])]
    summ=[r for r in rows if r[0]=='SQL' and 'WITH anchors(linkId) AS' in r[6]]
    out.append((lr,len(big),sum(int(r[4]) for r in big)/1000,sum(int(r[5]) for r in big),len(summ),sum(int(r[4]) for r in rows if r[0]=='SQL')/1000))
print('per open: linksRange requests, window SQL count, window SQL ms, window rows, summary SQL count, all SQL ms')
for o in out: print(' ',o)
import statistics
print('median window SQL ms', statistics.median(o[2] for o in out), 'median all SQL ms', statistics.median(o[5] for o in out), 'n', len(out))
