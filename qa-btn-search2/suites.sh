export PATH=/root/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
for s in comb dev; do
  cd /root/$s && taskset -c 2,3 flutter test test/text_book test/search -j 2 > /root/suite_$s.log 2>&1; echo "EXIT $?" >> /root/suite_$s.log
done
