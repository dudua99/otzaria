#!/bin/bash
. /opt/otzaria-probe-env.sh
export PATH=/opt/flutter/bin:$PATH ACTION_PROBE_PDF=/tmp/w/pdf/probe-book.pdf
cd /home/user/$1
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/pdfui_test.dart --cpu $2 --runs $3 --count-builds --out /tmp/w/probe/pdf-$1-$2.tsv $4
echo EXIT $?
