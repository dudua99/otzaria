#!/bin/bash
# usage: build.sh <side>   (worktree /home/user/m must be at that side)
. /opt/otzaria-probe-env.sh; export PATH=/opt/flutter/bin:$PATH
cd /home/user/m
flutter build linux --profile --no-pub --target=integration_test/action_probe/joinb_test.dart --dart-define=SENTRY_DSN= --dart-define=INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE=false > /home/user/mr/build-$1.log 2>&1
echo "BUILDEXIT $?" >> /home/user/mr/build-$1.log
rm -rf /home/user/mr/bundle-$1 && cp -a build/linux/x64/profile/bundle /home/user/mr/bundle-$1
