#!/bin/bash
# sample.sh <dir> <out.tsv>: every 5s: utc, bytes, files, segments(meta), fmi count, tmp count
d=$1; out=$2
echo -e "utc\tbytes\tfiles\tidx\tfmi\ttmp" > $out
while true; do
  if [ -d "$d" ]; then
    b=$(du -sb "$d" 2>/dev/null | cut -f1); f=$(ls "$d" 2>/dev/null | wc -l)
    i=$(ls "$d" 2>/dev/null | grep -c '\.idx$'); m=$(ls "$d" 2>/dev/null | grep -c '\.fmi$'); t=$(ls "$d" 2>/dev/null | grep -c 'tmp')
    echo -e "$(date -u +%T)\t$b\t$f\t$i\t$m\t$t" >> $out
  fi
  sleep 5
done
