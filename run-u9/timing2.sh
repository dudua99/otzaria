# per-frame build durations (local probe log line 'frame builds us ... sum='), weak, 5 launches, before then after
set -x
export PATH=/opt/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
cd /tmp/w/a2
P=(bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/a2_test.dart --runs 5 --only 'context menu')
"${P[@]}" --cpu weak --out /tmp/w/pout/t2-before-weak.tsv > /tmp/w/pout/log-t2-before-weak.txt 2>&1
git -C /tmp/w/fix diff f5804bbf2 perf/context-menu-panel-once-btn-readerA2 -- packages/otzaria_context_menu/lib | git apply
"${P[@]}" --cpu weak --out /tmp/w/pout/t2-after-weak.tsv > /tmp/w/pout/log-t2-after-weak.txt 2>&1
echo TIMING2_DONE
