# one process per re-index round (the app is restarted between runs), v0.3.5
export PATH=/tmp/w/dart-sdk/bin:$PATH
cd /tmp/w/e035/otzaria/demo
N=${1:-25}
for r in $(seq 1 $N); do
  STAMP=$((r*100)) FINAL_WAIT=${FW:-3} dart run bin/mk108.dart /tmp/w/corpus/pages10000.jsonl /tmp/w/r2 /tmp/w/e035/target/release/libseforim_search_native.so 1 | sed "s/^/P$r /"
done
