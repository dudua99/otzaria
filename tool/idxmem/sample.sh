# sample.sh <out>: samples the flutter_tester process every 2 s
out=$1; : > $out
while true; do
  pid=$(pgrep -f flutter_tester | head -1)
  if [ -n "$pid" ]; then
    l=$(awk '/VmHWM|VmRSS|RssAnon|RssFile|Threads/{printf "%s=%s ",$1,$2}' /proc/$pid/status 2>/dev/null)
    mt=$(ls /proc/$pid/task 2>/dev/null | while read t; do cat /proc/$pid/task/$t/comm 2>/dev/null; done | sort | uniq -c | tr -s ' ' | tr '\n' ',')
    cpu=$(awk '{print $14+$15}' /proc/$pid/stat 2>/dev/null)
    echo "$(date +%s) pid=$pid cpu_ticks=$cpu $l threads=[$mt]" >> $out
  fi
  sleep 2
done
