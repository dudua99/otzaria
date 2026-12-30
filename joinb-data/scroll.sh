#!/bin/bash
. /opt/otzaria-probe-env.sh; export PATH=/opt/flutter/bin:$PATH
cd /home/user/m
b() { git checkout -q --detach $2
  flutter build linux --profile --no-pub --target=integration_test/action_probe/joinb_scroll_test.dart --dart-define=SENTRY_DSN= --dart-define=INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE=false > /home/user/mr/build-s$1.log 2>&1
  rm -rf /home/user/mr/sbundle-$1 && cp -a build/linux/x64/profile/bundle /home/user/mr/sbundle-$1; }
b br perf/reader-rebuilds-3012b
b dev upstream/dev
run() { rm -rf build/linux/x64/profile/bundle && cp -a /home/user/mr/sbundle-$1 build/linux/x64/profile/bundle
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/joinb_scroll_test.dart --cpu normal --data real --runs 1 --warm 5 --count-builds --no-build --out /home/user/mr/r/s-$1-$2.tsv > /home/user/mr/r/s-$1-$2.out 2>&1; }
for i in 1 2 3; do run dev $i; run br $i; done
echo DONE > /home/user/mr/r/SCROLLDONE
