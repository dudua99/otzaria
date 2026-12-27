#!/bin/bash
# usage: run.sh <appdir> <db> <out>
export PATH=/opt/flutter/bin:$PATH
cd $1 && FV_REAL_ACR=1 FV_DB=$2 FV_Q=/tmp/l8187/qall.txt FV_OUT=$3 FV_TOP=8 flutter test test/find_ref/fv_harness_test.dart > $3.log 2>&1; echo "rc=$?" >> $3.log
