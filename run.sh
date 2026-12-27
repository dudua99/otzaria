#!/bin/bash
# usage: run.sh <db> <out>
export PATH=/opt/flutter/bin:$PATH
cd /tmp/app && FV_REAL_ACR=1 FV_DB=$1 FV_Q=/tmp/q/qall.txt FV_OUT=$2 FV_TOP=8 flutter test test/find_ref/fv_harness_test.dart > $2.log 2>&1; echo "rc=$?" >> $2.log
