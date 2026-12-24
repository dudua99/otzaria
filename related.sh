export PATH=$HOME/flutter/bin:$PATH
for t in wt base; do
  cd /root/$t
  files=$(for f in $(cat /root/scen/related.txt); do [ -f $f ] && echo $f; done)
  nice -n 19 taskset -c 3 flutter test --no-pub -j 1 -r expanded $files > /root/logs/related-$t.log 2>&1
  echo "$t exit $? $(tail -n 1 /root/logs/related-$t.log)"
done
