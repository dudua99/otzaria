#!/bin/bash
# per-PR: merge with dev -> synthetic commit on dev; then pairwise merge-tree with base dev
set -u
cd /home/user/otzaria
OUT=$1; mkdir -p $OUT
DEV=$(git rev-parse upstream/dev)
PRS=$(cat /tmp/prs.txt)
: > $OUT/dev.tsv
for p in $PRS; do
  h=$(git rev-parse refs/pr/$p)
  if t=$(git merge-tree --write-tree $DEV $h 2>/dev/null | head -1) && git merge-tree --write-tree $DEV $h >/dev/null 2>&1; then
    c=$(git commit-tree $t -p $DEV -m "syn $p")
    git update-ref refs/syn/$p $c
    git diff --name-only $DEV $c > $OUT/files-$p.txt
    git diff --shortstat $DEV $c | tr -d '\n' > $OUT/stat-$p.txt
    echo -e "$p\tclean\t$(wc -l < $OUT/files-$p.txt)" >> $OUT/dev.tsv
  else
    git merge-tree --write-tree --name-only $DEV $h | sed -n '2,/^$/p' | grep -v '^$' > $OUT/devconf-$p.txt
    # fall back: PR diff vs its merge base
    mb=$(git merge-base $DEV $h); git diff --name-only $mb $h > $OUT/files-$p.txt
    echo -e "$p\tCONFLICT-WITH-DEV\t$(tr '\n' ' ' < $OUT/devconf-$p.txt)" >> $OUT/dev.tsv
  fi
done
: > $OUT/pairs.tsv
arr=($PRS)
for ((i=0;i<${#arr[@]};i++)); do for ((j=i+1;j<${#arr[@]};j++)); do
  a=${arr[i]}; b=${arr[j]}
  common=$(comm -12 <(sort $OUT/files-$a.txt) <(sort $OUT/files-$b.txt) | tr '\n' ' ')
  [ -z "$common" ] && { echo -e "$a\t$b\tno\t-\t" >> $OUT/pairs.tsv; continue; }
  if git rev-parse -q --verify refs/syn/$a >/dev/null && git rev-parse -q --verify refs/syn/$b >/dev/null; then
    res=$(git merge-tree --write-tree --name-only --merge-base=$DEV refs/syn/$a refs/syn/$b); rc=$?
    if [ $rc -eq 0 ]; then echo -e "$a\t$b\tno\t$common\t$(echo "$res"|head -1)" >> $OUT/pairs.tsv
    else echo -e "$a\t$b\tYES\t$common\t$(echo "$res" | sed -n '2,/^$/p' | grep -v '^$' | tr '\n' ' ')" >> $OUT/pairs.tsv; fi
  else
    echo -e "$a\t$b\tdev-conflict\t$common\t" >> $OUT/pairs.tsv
  fi
done; done
