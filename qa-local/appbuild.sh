#!/bin/bash
source /opt/otzaria-probe-env.sh
export PATH=/opt/f350/flutter/bin:$PATH
for k in ${KINDS:-P B}; do
  cd /tmp/w/app$k
  flutter pub get > /tmp/w/m/app$k-pub.log 2>&1 || { echo "PUB FAIL $k" >> /tmp/w/m/appbuild.log; continue; }
  python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 >> /tmp/w/m/app$k-pub.log 2>&1
  s=$(date +%s)
  flutter build linux --profile --no-pub --target=integration_test/action_probe/qa3_test.dart --dart-define=SENTRY_DSN= --dart-define=INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE=false > /tmp/w/m/app$k-build.log 2>&1
  echo "build $k exit $? $(( $(date +%s)-s )) s" >> /tmp/w/m/appbuild.log
done
echo APPBUILD_DONE >> /tmp/w/m/appbuild.log
