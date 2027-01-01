#!/bin/bash
cd /tmp/wt
export PATH=/tmp/fl/flutter/bin:$PATH LD_LIBRARY_PATH=/tmp/idx/lib
rm -rf /tmp/idx/econ
IDX_DB=/tmp/lib41/seforim.db IDX_DIR=/tmp/idx/econ IDX_ECON=1 IDX_ORDER=/tmp/idx/order.txt IDX_OUT=/tmp/idx/economy.tsv timeout 3600 flutter test --no-pub test/zz_idx/idx_time_test.dart > /tmp/idx/econ.log 2>&1
echo EXIT $? >> /tmp/idx/economy.tsv
