# size-db — how to reproduce every number (library v44-20261218123905)

```
# 1. the release file (2 parts, 2,168,657,753 bytes), unpacked = 4,441,571,328 bytes, page 16384, 271,092 pages
for p in 000 001; do curl -sL -o part-$p https://github.com/Otzaria/SeforimLibrary/releases/download/v44-20261218123905/seforim-schema7.db.zst.part-$p; done
cat part-000 part-001 > seforim.db.zst && zstd -d seforim.db.zst -o seforim.db        # 6 s here
sqlite3 -readonly seforim.db "select name from sqlite_master where type='index' and tbl_name='link'"   # the 6 release indexes

# 2. breakdown per table/index (dbstat-v44.txt) and download share (perobj.tsv)
sqlite3 -readonly seforim.db "select name, count(*), sum(pgsize)/1e6, sum(unused)/1e6 from dbstat group by name order by 3 desc"
scripts/perobj.sh seforim.db perobj     # pages of each b-tree > 3MB, each compressed alone with zstd -19 (the release level)

# 3. line_content frames
python3 scripts/frames.py seforim.db                  # header bytes per frame (magic, dict id, content size)
python3 scripts/lc.py seforim.db 50 1,3,9,19          # re-encode every 50th row: level and "bare" frame sizes (needs pip zstandard)

# 4. the three redundant indexes (the patch)
cp seforim.db copy.db
sqlite3 copy.db < scripts/plans_toc.sql > before.txt
sqlite3 copy.db "DROP INDEX idx_toc_text; DROP INDEX idx_toctext_text_length; DROP INDEX idx_toc_text_id;"   # 171 ms
sqlite3 copy.db < scripts/plans_toc.sql > after.txt ; diff before.txt after.txt
python3 scripts/timing.py seforim.db copy.db
sqlite3 copy.db VACUUM && ls -l copy.db               # 4,386,324,480 (-55,246,848)
zstd -19 -T4 copy.db -o copy.db.zst                   # download after the patch

# 5. WITHOUT ROWID copies of link_anchor, link_range, link_coverage, line_alt_toc (+ version_line, rejected)
sqlite3 wor.db < scripts/wor.sql && sqlite3 wor.db "select name, sum(pgsize)/1e6 from dbstat group by name"

# 6. heRef without the book title prefix
sqlite3 heref_a.db < scripts/heref_a.sql; sqlite3 heref_b.db < scripts/heref_b.sql; ls -l heref_*.db; zstd -19 -T4 -c heref_a.db | wc -c; zstd -19 -T4 -c heref_b.db | wc -c

# 7. the download with a long window
zstd -19 --long=27 -T4 seforim.db -o l19long27.zst    # 2,148,191,791 (release: 2,168,657,753)
```
