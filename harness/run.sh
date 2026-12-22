# usage: run.sh <wt> <label> <impeller 0|1>
. /root/w/env.sh
export DISPLAY=:99
B=/root/wt/$1/build/linux/x64/release/bundle/otzaria
D=$HOME/.local/share/otzaria; find $D -mindepth 1 -maxdepth 1 ! -name books ! -name index ! -name library_loaded.marker -exec rm -rf {} +; rm -f $D/books/seforim.db.lock; rm -rf $HOME/.local/share/org.otzaria.Otzaria $HOME/.local/share/flutter_inappwebview
mkdir -p /tmp/perf7777; rm -f /tmp/perf7777/x.log
OTZ_IMPELLER=$3 timeout 1500 $B > /root/w/run_$2.out 2>&1
echo "exit $?" >> /root/w/run_$2.out; mv /tmp/perf7777/x.log /root/w/perf_$2.log
