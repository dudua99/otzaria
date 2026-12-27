#!/bin/bash
# run.sh <tree> <db> <out> [reps]
export PATH=/opt/flutter/bin:$PATH
cd $1 && QA_DB=$2 QA_CASES=/tmp/ll/cases.tsv QA_OUT=$3 QA_REPS=${4:-1} QA_CASES=${QA_CASES:-/tmp/ll/cases.tsv} flutter test test/qa_links_test.dart > $3.log 2>&1; echo rc=$? >> $3.log
