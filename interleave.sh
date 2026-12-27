# usage: interleave.sh <cpu> <n>
source /opt/otzaria-probe-env.sh; export PATH=/opt/fl/flutter/bin:$PATH
cd /tmp/w/probe
cpu=$1; n=$2
for i in $(seq 1 $n); do
  for side in dev br; do
    rm -rf build/linux/x64/profile/bundle && cp -a /tmp/w/bundle-$side build/linux/x64/profile/bundle
    bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tools2_test.dart --cpu $cpu --runs 1 --warm ${WARM:-3} --only 'open aramaic dictionary' --no-build --out /tmp/t2/m${TAG}-$side-$cpu.tsv > /tmp/t2/m${TAG}-$side-$cpu-$i.log 2>&1
    echo "$(date -u +%T) $cpu $side $i exit $?"
  done
done
echo INTERLEAVE_DONE $cpu
