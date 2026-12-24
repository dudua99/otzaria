# 5 launches each, only 'context menu': after (fix applied) normal+weak, then revert the package diff, before normal+weak
set -x
export PATH=/opt/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
cd /tmp/w/a2
P=(bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/a2_test.dart --runs 5 --only 'context menu')
"${P[@]}" --cpu normal --out /tmp/w/pout/t-after-normal.tsv > /tmp/w/pout/log-t-after-normal.txt 2>&1
"${P[@]}" --cpu weak --no-build --out /tmp/w/pout/t-after-weak.tsv > /tmp/w/pout/log-t-after-weak.txt 2>&1
git checkout packages/otzaria_context_menu/lib/src/context_menu_region.dart
"${P[@]}" --cpu normal --out /tmp/w/pout/t-before-normal.tsv > /tmp/w/pout/log-t-before-normal.txt 2>&1
"${P[@]}" --cpu weak --no-build --out /tmp/w/pout/t-before-weak.tsv > /tmp/w/pout/log-t-before-weak.txt 2>&1
echo TIMING_DONE
