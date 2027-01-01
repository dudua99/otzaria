speed66 bench (local, never in the PR branch)
- data: SeforimLibrary v44-20261218123905 seforim-schema7.db; fixtures exported with python (sqlite3 + zstandard, zstd_dict):
  sa_oc.json = lines of 'שולחן ערוך, אורח חיים' (book 382) + link_anchor side 0 (linkTitle, targetLineIndex, connection type, charStart, label).
  diff_lines.json = 41,177 random line contents (of 60,000) that contain '<' or יהוה.
- bench: cp speed66_bench_test.dart.txt test/zz_scratch/; FIX=sa_oc.json [taskset -c 0] flutter test --dart-define=N=1000 --dart-define=START=10 test/zz_scratch/speed66_bench_test.dart
  buildSelectedTextCopy for N seifim, 6 most linked commentators shown, default copy profile (markers shown) and copy channel hiding markers; median of 7.
- diff: OUT=x.txt flutter test speed66_diff_test.dart on base and branch, cmp -> identical (247,062 cases, 215,006 keep HTML, 32,056 fall back to text).
- breakdown (1000 seifim, markers shown, base): slice 274 ms (parse 134, keys 98, build 34), anchor injection 72, prefs 122 (apply 43, visible-text check 78).
