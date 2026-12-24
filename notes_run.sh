#!/bin/bash
source /opt/otzaria-probe-env.sh
export PATH=/opt/f350/flutter/bin:$PATH
M=/tmp/w/notes-m; mkdir -p $M; cd /tmp/w/appB
for cpu in normal weak; do
  timeout 2400 tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/notes_test.dart --cpu $cpu --runs 3 --warm 1 --out $M/N-$cpu.tsv > $M/N-$cpu.log 2>&1
  echo "$cpu exit $?" >> $M/done.txt
done
echo NOTES_DONE >> $M/done.txt
