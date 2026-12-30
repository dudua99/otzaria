import pickle,bisect
rows,calls,retinfo=pickle.load(open('/tmp/w/aot2/calls.pkl','rb'))
starts=[r[0] for r in rows]
def fn(a):
    i=bisect.bisect_right(starts,a-1)-1
    return rows[i]
name2={r[2]:r for r in rows}
def rets_in(f): return sorted(r for r in retinfo if f[0]<r<=f[0]+f[1])
fm=name2['_RegExp.firstMatch']; em=name2['_RegExp._ExecuteMatch']
print('firstMatch rets:',[(hex(r),hex(retinfo[r] or 0)) for r in rets_in(fm)])
print('ExecuteMatch rets:',[(hex(r),hex(retinfo[r] or 0)) for r in rets_in(em)], 'report 0x13fc0fa')
# A/B search for several regex entry points
targets=[r for r in rows if r[2] in ('_RegExp.firstMatch','_RegExp.hasMatch','_RegExp.matchAsPrefix','_RegExp.stringMatch','_StringBase.replaceAll','_StringBase.replaceFirst','_StringBase.replaceAllMapped','_StringBase.split','_StringBase.contains','_AllMatchesIterator.moveNext','_StringBase.splitMapJoin','_StringBase.replaceFirstMapped')]
for t in targets:
    for retA in calls.get(t[0],[]):
        A=fn(retA)
        for retB in calls.get(A[0],[]):
            if retA-retB==0x10c:
                B=fn(retB)
                print('HIT',t[2],'A=',A[2],hex(retA),'B=',B[2],hex(retB))
                for retC in calls.get(B[0],[]):
                    C=fn(retC)
                    for retD in calls.get(C[0],[]):
                        D=fn(retD)
                        print('   C=',C[2],hex(retC),'D=',D[2],hex(retD),'dCD=',hex(retC-retD))
