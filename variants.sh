source /tmp/w/env.sh; export DISPLAY=:99; cd /home/user/otzaria
for v in pdf shape text; do
  rm -rf /tmp/w/mem_$v; mkdir -p /tmp/w/mem_$v
  timeout 900 flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem30_test.dart --dart-define=MEM_OUT=/tmp/w/mem_$v --dart-define=CYCLES=10 --dart-define=WAIT_MIN=0 --dart-define=VARIANT=$v > /tmp/w/mem_$v.log 2>&1
  echo "$v rc=$?" >> /tmp/w/variants.done
done
