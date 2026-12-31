import sqlite3,time,sys
db=sqlite3.connect('file:/root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db?mode=ro',uri=True)
dep=['COMMENTARY','SUPER_COMMENTARY','TARGUM','MIDRASH','PARSHANUT','DIBUR_HAMATCHIL','ELUCIDATION','EXPLICATION','FOOTNOTES']
ref=['REFERENCE','QUOTATION','MESORAT_HASHAS','EIN_MISHPAT','MISHNAH_IN_TALMUD','RELATED','OTHER','SIFREI_MITZVOT','ESSAY','ALLUSION','LITURGY','LAW','SUMMARY']
types=dep+ref
refq=','.join("'%s'"%t for t in ref)
ph=','.join('?'*len(types))
arm1='''WITH win AS (SELECT id, bookId, lineIndex FROM line WHERE bookId = ? AND lineIndex BETWEEN ? AND ?)
SELECT w.lineIndex AS sourceLineIndex FROM win w CROSS JOIN link l ON l.sourceLineId = w.id AND +l.sourceBookId = w.bookId
JOIN line tl ON tl.id = l.targetLineId JOIN book tb ON tb.id = l.targetBookId
WHERE EXISTS (SELECT 1 FROM link_anchor la WHERE la.linkId = l.id AND la.side = 0 AND la.charStart IS NOT NULL)
AND NOT EXISTS (SELECT 1 FROM link_suppressed_side ss WHERE ss.linkId = l.id AND ss.side = 0)'''
arm2='''WITH win AS (SELECT id, bookId, lineIndex FROM line WHERE bookId = ? AND lineIndex BETWEEN ? AND ?)
SELECT w.lineIndex FROM connection_type ct CROSS JOIN win w
CROSS JOIN link l ON l.connectionTypeId = ct.id AND l.targetLineId = w.id
JOIN line sl ON sl.id = l.sourceLineId JOIN book sb ON sb.id = l.sourceBookId
WHERE ct.name IN (%s)
AND (l.sourceBookId != l.targetBookId OR (ct.name IN (%s) AND (EXISTS (SELECT 1 FROM link_suppressed_side sourceSuppressed WHERE sourceSuppressed.linkId = l.id AND sourceSuppressed.side = 0) OR (w.id != l.sourceLineId AND NOT EXISTS (SELECT 1 FROM link_coverage sourceCoverage WHERE sourceCoverage.linkId = l.id AND sourceCoverage.side = 0 AND sourceCoverage.lineId = w.id)))))
AND NOT EXISTS (SELECT 1 FROM link_suppressed_side ss WHERE ss.linkId = l.id AND ss.side = 1)
AND EXISTS (SELECT 1 FROM link_anchor la WHERE la.linkId = l.id AND la.side = 1 AND la.charStart IS NOT NULL)'''%(ph,refq)
for title in sys.argv[1:]:
  bid=db.execute('select id from book where title=?',(title,)).fetchone()[0]
  for name,sql,args in [('arm1',arm1,[bid,0,60]),('arm2',arm2,[bid,0,60]+types),('arm1 count rows', 'select count(*) from ('+arm1+')',[bid,0,60]),('links from win','WITH win AS (SELECT id FROM line WHERE bookId=? AND lineIndex BETWEEN ? AND ?) select count(*) from win w join link l on l.sourceLineId=w.id',[bid,0,60]),('links to win','WITH win AS (SELECT id FROM line WHERE bookId=? AND lineIndex BETWEEN ? AND ?) select count(*) from win w join link l on l.targetLineId=w.id',[bid,0,60])]:
    for rep in range(2):
      t=time.time(); r=db.execute(sql,args).fetchall(); dt=(time.time()-t)*1000
    print(title,name,len(r),r[0] if len(r)==1 else len(set(r)),'%.1fms'%dt)

def run(title, label, sql, args):
  ts=[]
  for rep in range(4):
    t=time.time(); r=db.execute(sql,args).fetchall(); ts.append((time.time()-t)*1000)
  print(title,label,len(r),' '.join('%.1f'%x for x in ts))
