#!/bin/bash
# usage: run.sh <worktree> <tag> <cpu> <runs> [--no-build]
set -x
. /opt/otzaria-probe-env.sh
export PATH=/opt/flutter/bin:$PATH
cd /home/user/$1
if [ "$5" != "--no-build" ]; then python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile; fi
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readerb2_test.dart --cpu $3 --runs $4 --count-builds --only 'links submenu,commentators submenu' --out /tmp/w/probe/$2-$3.tsv $5
echo EXIT $?
