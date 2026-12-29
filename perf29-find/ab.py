import sys
rows=[l.rstrip('\n').split('\t') for l in open(sys.argv[1],encoding='utf-8')]
off=sum(int(r[2]) for r in rows); on=sum(int(r[3]) for r in rows)
print(sys.argv[1],'prefixes',len(rows),'sum ms: without filter %.0f, with %.0f, change %.1f%%'%(off/1000,on/1000,100*(on-off)/off))
print('identical results:',all(r[4]=='true' for r in rows))
sel=[r for r in rows if 'רמב"ם הל' in r[1] or 'משנה ת' in r[1] or 'שולחן ערוך' in r[1]]
o=sum(int(r[2]) for r in sel); n=sum(int(r[3]) for r in sel)
print('rambam/MT/SA prefixes',len(sel),'%.0f -> %.0f ms (%.1f%%)'%(o/1000,n/1000,100*(n-o)/o))
