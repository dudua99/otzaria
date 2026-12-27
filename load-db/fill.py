import csv,sys
rows=list(csv.reader(open('/root/ldb/LOADS.tsv'),delimiter='\t'))
F={
'lib/migration/database/sql/TocTextQueries.sq:15':('library stats (seforim_repository.dart:1793)','once','2 / 8','worker','statistics only','fine: whole-table count by design, rare'),
'lib/data/cache/acronyms_cache.dart:195':('find-ref / library warm-up','once per DB load','30 / 30','DB worker (find_ref_db_isolate bookAcronymCache)','AcronymsCache (find-ref, library search)','NEEDED NOW: whole table by design, 41,579 rows, covering index'),
'lib/indexing/utils/book_facet_metadata_cache.dart:32':('search facets','once per index load','<5','worker','facet author names','fine: 2 small tables'),
'lib/migration/database/repository/alt_toc_flat_index.dart:476':('find-ref AltToc prewarm','once','4 / 4','find-ref isolate','chapter slots of the AltToc index','fine: 9,417 rows'),
'lib/migration/database/repository/seforim_repository.dart:1504':('personal-books DB only (user_books_database_holder.dart:68)','once per index format version (db_meta flag)','-','worker','line_ref backfill','fine: not the library DB; guarded by db_meta'),
'lib/migration/database/repository/alt_toc_flat_index.dart:433':('find-ref AltToc prewarm','once','19 / 16','find-ref isolate','AltToc texts','fine: covering index, 43,005 ids'),
'lib/migration/database/repository/alt_toc_flat_index.dart:385':('find-ref AltToc prewarm','once','2 / 1','find-ref isolate','array sizes','fine'),
'lib/migration/database/sql/LinkQueries.sq:4':('opening a text book (TextBookBloc._loadCommentatorsInBackground -> worker commentatorsByBook)','1 per book open','Genesis 44 / 84 cold; OC 54 / 66 cold; Berakhot 16 / 28; Shabbat 19 / 33; Psalms 18 / 21','DB worker','commentators list + default commentators','NEEDED NOW, >5 ms: next = library index link(sourceBookId, connectionTypeId, targetBookId): 7 books 161 -> 57 ms warm, 5 books 230 -> 65 ms cold, +112 MB DB (size: owner decides)'),
'lib/migration/database/sql/LinkQueries.sq:50':('commentators of a section (text_book_repository.dart:709, find-ref)','per section','Genesis 0-60: 12; Berakhot 1; OC 1.5','DB worker','commentators of the range','fine: official variant drives from line (CROSS JOIN)'),
'lib/migration/database/sql/LinkQueries.sq:30':('same, non-official DBs (attached)','per section','Genesis 0-60: 43 (in v44)','DB worker','-','fine for attached DBs (small); the official DB uses the Official variant'),
}
for r in rows[1:]:
    if r[1] in F:
        w,t,ms,th,u,v=F[r[1]]
        r[2],r[3],r[4],r[5],r[6],r[9]=w,t,ms,th,u,v
csv.writer(open('/root/ldb/LOADS.tsv','w'),delimiter='\t',lineterminator='\n').writerows(rows)
print(sum(1 for r in rows if r[1] in F))
