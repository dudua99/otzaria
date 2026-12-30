#!/bin/bash
# peak.sh <dir> <logfile> -- command...  : samples du -sb of dir every 0.2 s while the command runs
dir=$1; out=$2; shift 3
"$@" > $out.cmd.log 2>&1 & pid=$!
max=0
while kill -0 $pid 2>/dev/null; do s=$(du -sb $dir 2>/dev/null | cut -f1); [ -n "$s" ] && [ $s -gt $max ] && max=$s; sleep 0.2; done
echo "peak=$max final=$(du -sb $dir | cut -f1)" > $out
