#!/bin/bash
export PATH=/opt/fl/flutter/bin:$PATH
cd /home/user/otzaria
DEV=$(git rev-parse upstream/dev)
an() { # $1 label $2 commit
  cd /tmp/wdev; git checkout -q --detach $2
  if ! git diff --quiet $DEV $2 -- pubspec.yaml pubspec.lock; then flutter pub get >/dev/null 2>&1; fi
  flutter analyze --no-pub 2>&1 | grep -E '^\s*(error|warning|info) •' | sed -E 's/^\s+//' | sort > /tmp/pairs/an-$1.txt
  git checkout -q --detach $DEV; git diff --quiet HEAD@{1} $DEV -- pubspec.yaml pubspec.lock 2>/dev/null || flutter pub get >/dev/null 2>&1
  cd /home/user/otzaria
}
an dev $DEV
awk -F'\t' '$3=="no" && $4 ~ /lib\//' /tmp/pairs/pairs.tsv | while IFS=$'\t' read a b c files tree; do
  m=$(git commit-tree $tree -p refs/syn/$a -p refs/syn/$b -m "pair $a $b")
  an "$a-$b" $m
  new=$(comm -13 /tmp/pairs/an-dev.txt /tmp/pairs/an-$a-$b.txt | wc -l)
  echo -e "$a\t$b\t$m\t$new" >> /tmp/pairs/analyze.tsv
  if [ $new -gt 0 ]; then for s in $a $b; do [ -f /tmp/pairs/an-$s.txt ] || an $s $(git rev-parse refs/syn/$s); done; fi
done
echo ALLDONE >> /tmp/pairs/analyze.tsv
