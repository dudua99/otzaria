#!/usr/bin/env bash
# all8440: one pass of cost_test.dart at limit $1, tsv $2, optional taskset cpus $3
# A8440_LIBDIR / A8440_INDEX must be set.
set -u
limit=$1; out=$2; cpus=${3:-}
log=${out%.tsv}-$limit.log
pre=""; [ -n "$cpus" ] && pre="taskset -c $cpus"
A8440_OUT=$out $pre flutter test --dart-define=INBOOK_LIMIT=$limit test/all8440/cost_test.dart > "$log" 2>&1 &
pid=$!
while kill -0 $pid 2>/dev/null; do
  if grep -aq 'A8440 ALL DONE' "$log"; then sleep 2; pkill -P $pid; pkill -f flutter_tester; kill $pid 2>/dev/null; break; fi
  sleep 3
done
grep -ac A8440R "$log"
