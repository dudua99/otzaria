#!/bin/bash
# usage: run-meas.sh <tag> <cpu> <runs> <only> [extra]
. /opt/otzaria-probe-env.sh
export PATH=/opt/flutter/bin:$PATH ACTION_PROBE_PDF=/tmp/w/pdf/בראשית.pdf PROBE_SQL_TRACE=/tmp/w/ap/trace-$1-$2.log
rm -f $PROBE_SQL_TRACE
cd /tmp/w/meas
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/loadpdf_test.dart --cpu $2 --data real --runs $3 --warm 2 --only "$4" --out /tmp/w/ap/$1-$2.tsv $5
echo EXIT $?
