#!/bin/bash
# usage: run.sh <tree> <out>
export PATH=/opt/flutter/bin:$PATH
cd $1 && FV_DB=${DB:-/root/lib/seforim.db} FV_Q=${Q:-/root/w/all.txt} FV_OUT=$2 FV_RULES=1 FV_TOP=200 flutter test test/fv_harness_test.dart > $2.log 2>&1
