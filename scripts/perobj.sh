#!/bin/bash
# Download share per b-tree: raw pages of each object compressed alone with zstd -19 (the release level).
set -e
DB=$1; OUT=$2; mkdir -p $OUT
names=$(sqlite3 -readonly $DB "select name from dbstat group by name having sum(pgsize) > 3e6 order by sum(pgsize) desc")
python3 -I /tmp/w/scripts/objpages.py $DB $OUT/pages $names > $OUT/pages.txt
for n in $names; do f=$OUT/pages/$n.pages; echo -e "$n\t$(stat -c%s $f)\t$(zstd -19 -T4 -q -c $f | wc -c)"; rm -f $f; done > $OUT/perobj.tsv
