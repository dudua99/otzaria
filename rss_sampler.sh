pid=$1; out=$2
while kill -0 $pid 2>/dev/null; do echo "$(date +%s) $(grep -E 'VmRSS|RssAnon|RssFile|RssShmem' /proc/$pid/status | awk '{printf "%s%s ", $1, $2}')" >> $out; sleep 5; done
