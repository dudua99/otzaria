#!/bin/bash
# runs one SQL file on the read-only v44 DB, cold page cache, throttled like the slow-disk app run; prints time + rows + read_bytes
sql=$1
sync; echo 3 > /proc/sys/vm/drop_caches
echo $$ > /sys/fs/cgroup/blkio/slowdisk/cgroup.procs
s=$(date +%s.%N)
rows=$(sqlite3 "file:/root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db?mode=ro" < "$sql" | tee /tmp/coldq.out | wc -l)
e=$(date +%s.%N)
echo "$(basename $sql): $(echo "$e - $s" | bc) s, rows $rows, sha $(sha256sum < /tmp/coldq.out | cut -c1-12)"
