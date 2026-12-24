#!/bin/bash
# Reproduces the CPU/byte numbers of FIRST-INSTALL.md on one core (taskset -c 0).
# Usage: measure_first_install.sh <dir with seforim.db.zst of v44>
set -e; cd "$1"
split -b 1992294400 -d -a 3 seforim.db.zst p.          # the two release parts
t(){ s=$(date +%s%N); "$@"; e=$(date +%s%N); echo "$(( (e-s)/1000000 )) ms : $*"; }
t taskset -c 0 sha256sum p.000 p.001                    # = the per-part hash done while downloading
t taskset -c 0 sh -c 'cat p.000 p.001 > joined.zst'     # = the join copy (the app does it in Dart, 1MB buffers)
t taskset -c 0 sha256sum joined.zst                     # = the whole-archive hash done during the join
t taskset -c 0 zstd -d -q -f joined.zst -o out.db       # = the unpack (libzstd, single thread)
t taskset -c 0 sh -c 'cat p.000 p.001 | zstd -d -q -f -o out2.db'   # unpack straight from the parts
cmp out.db out2.db && echo "same bytes"
t taskset -c 0 sqlite3 -readonly out.db "PRAGMA mmap_size=0; PRAGMA cache_size=-8192; PRAGMA quick_check;"   # = requireHealthyDatabase
