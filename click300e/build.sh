#!/bin/bash
# build.sh <repo>: the probe's profile build of the xdo scenario, with its stamp
repo=$1; scenario=${SCEN:-integration_test/action_probe/xdo300_test.dart}
source /opt/otzaria-probe-env.sh; export PATH=/opt/flutter/bin:$PATH
stamp="$repo/build/linux/x64/profile/action_probe.stamp"
want_stamp="$scenario $(git -C "$repo" rev-parse HEAD) $(
  { git -C "$repo" diff HEAD
    git -C "$repo" ls-files -z --others --exclude-standard -- lib integration_test tool assets |
      (cd "$repo" && xargs -0 -r sha256sum); } | sha256sum | cut -c1-16)"
cd $repo && flutter build linux --profile --no-pub --target="$scenario" --dart-define=SENTRY_DSN= \
  --dart-define=INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE=false && echo "$want_stamp" > "$stamp" && echo BUILD_OK
