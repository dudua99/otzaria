claim: smokepdf0101 (2027-01-01T14:04:45Z) worker 00-A
instructions: WORKER.md + FIX.md + notes/jan01.md section smokepdf0101 + prbody/smoke0101-fix TABLE.tsv
wip: wip/fix-smokepdf0101 (not yet)
done so far: -
next: read smoke0101 TABLE.tsv, list unchecked rows possible on Linux
progress 2027-01-01T14:10:59Z: env ready (Flutter 3.50.1, WPE 2.48.7 sha aba3c899..., v45-20261229144852 DB unpacked), building linux debug of upstream/dev ce32edec4. Harness = copy of prbody/smoke0101-fix smoke0101_test.dart adapted.
next: write integration_test/smokepdf_test.dart (PDF, chumash fixed page, index on a small Library, plus NOT CHECKED rows)
progress 0.000000Tprogress 2027-01-01T14:16:23Z: build ok, harness v1 on wip/fix-smokepdf0101 2cd88f5 (env.sh there; v45 DB + otzaria-library latest talmud_bavli_latest.tar.zst 38 pdf in ~/.local/share/otzaria/books; WPE sha aba3c899). next: flutter test integration_test/smokepdf0101_test.dart -d linux --dart-define=OUT=/root/out
heartbeat: 2027-01-01T14:35:35Z (loop, search run with index of a small library)
progress 2027-01-01T14:42:26Z: wip/fix-smokepdf0101 1e2624d
- run1 (daf,pdf): #8651 #8640 #8661 #8648 #8457 #8701(x2) #8439 PASS, errors.txt clean (log_run1.txt in wip)
- finding: the otzaria_search engine builds the WHOLE library index (needsLibraryBuild -> _buildLibraryIndex) whatever books RunIndexing gets, so a small index is not possible in the app; full build running (~30 min) in run6 (ONLY=search)
next: after run6 -> #8481 #8445 results; then write TABLE.tsv / BODY / VERDICT to prbody/smokepdf0101-fix
heartbeat: 2027-01-01T14:50:37Z (loop, search run with index of a small library)
heartbeat: 2027-01-01T15:05:40Z (loop, search run with index of a small library)
done: prbody/smokepdf0101-fix 159e5e11f (2027-01-01T15:15:07Z)
