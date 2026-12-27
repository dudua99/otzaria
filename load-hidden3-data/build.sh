#!/bin/bash
# usage: build.sh <worktree>
set -e
export PATH=/root/flutter/bin:$PATH
. /opt/otzaria-probe-env.sh
cd $1
flutter config --enable-linux-desktop >/dev/null 2>&1 || true
flutter pub get --enforce-lockfile
python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 || true
flutter build linux --profile -t tool/perf_probe/hidden_tabs_probe.dart
echo BUILDOK
