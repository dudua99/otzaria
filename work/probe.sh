#!/bin/bash
# usage: probe.sh <v1|v2>   (runs app probes with high oom_score_adj so the build is never the OOM victim)
echo 1000 > /proc/self/oom_score_adj
export PATH=/home/user/flutter/bin:$PATH
V=$1; DB=/home/user/work/$V/build/seforim.db; O=/home/user/work/appprobe/out; mkdir -p $O
cd /home/user/app
PROBE_DB=$DB PROBE_OUT=$O/7317_$V.tsv PROBE_BOOKS=3855,5966,7919 PROBE_SAMPLE=20 flutter test test/probe_7317_test.dart > $O/7317_$V.log 2>&1; echo "7317 rc=$?"
PROBE_DB=$DB PROBE_OUT=$O/7315_all_$V.tsv PROBE_BOOKS=$(cat /home/user/work/appprobe/books62.txt) flutter test test/probe_7315_all_test.dart > $O/7315_$V.log 2>&1; echo "7315 rc=$?"
