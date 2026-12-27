import json,statistics as S,sys
rows=[json.loads(l) for l in open(sys.argv[1]) if l.startswith('{')]
def med(v): v=[x for x in v if x is not None]; return (round(S.median(v)),len(v),round(min(v)),round(max(v))) if v else None
for side in ['before','after']:
  for kind in ['cold','warm']:
    r=[x for x in rows if x['phase'].startswith(side) and (x['run']=='cold')==(kind=='cold')]
    print(side,kind,'n=',len(r))
    for k in ['textOnScreenMs','markedOnScreenMs','commentaryOnScreenMs','revealObservedMs','maxGapMs','maxBuildMs']:
      vals=[x[k] for x in r]
      if side=='before' and k=='markedOnScreenMs': vals=[x[k] for x in r if x['phase'].endswith('B') or x['phase'].endswith('C')]
      print('   ',k,'median,n,min,max =',med(vals))
