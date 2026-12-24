# waits for the app of a probe run, enables the profiler, reads samples at PROF end
export NO_PROXY=127.0.0.1,localhost no_proxy=127.0.0.1,localhost
log=$1; out=$2
for i in $(seq 1 600); do u=$(grep -o "http://127.0.0.1:[0-9]*/[^ ]*/" $log 2>/dev/null | tail -1); [ -n "$u" ] && break; sleep 1; done
ws="ws${u#http}ws"
for i in $(seq 1 120); do grep -q "PROF waiting" $log && break; sleep 1; done
node /tmp/w/setflag.mjs "$ws" > $out.flag 2>&1
for i in $(seq 1 900); do grep -q "PROF end" $log && break; sleep 1; done
s=$(grep "PROF start" $log | awk '{print $2}'); e=$(grep "PROF end" $log | awk '{print $2}')
secs=$(python3 -c "import datetime as d;f=lambda t:d.datetime.strptime(t,'%H:%M:%S.%f');print(int((f('$e')-f('$s')).total_seconds())+3)")
python3 /tmp/w/cpuprof_http.py "$u" $secs > $out 2>&1
