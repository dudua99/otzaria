claim: 2027-01-01T16:47:11Z worker 00-E
will: merge0101 per notes/jan01.md section merge0101 (full suite on dev b4e7207779 vs known list, then real app checks per merged PR)
instructions: notes/jan01.md merge0101 + FIX.md
2027-01-01T16:58:20Z progress: full suite running (flutter test -j 2 on dev b4e7207779 as user tester per prbody/tests0101-fix RECIPE.md; script /work/out/suite.sh, needs rustup toolchain 1.99.0). next: linux build env per SHOTS.md, real app checks with prbody/smoke0101-fix smoke0101_test.dart as base
2027-01-01T17:02:28Z progress: suite at ~3000 tests. linux build env ready (/work/out/env.sh, v45 DB + talmud PDFs in /root/.local/share/otzaria/books), warm build running. next: harness merge0101_test.dart from smokepdf0101_test.dart
2027-01-01T17:07:56Z progress: harness /work/app/integration_test/merge0101_test.dart (copy goes to prbody), run1 running (all groups, index build ~30 min). re-run: bash /work/out/run.sh <outdir> [--dart-define=ONLY=find,notes]
2027-01-01T17:17:51Z progress: run1 results in /work/run1 (PASS #8710 #8675 #8685 find-both #8698 #8692 #8699 #8676; #8696 FAIL needs run2 with instrumentation; #8686 needs packaged plugins -> run2). suite ~6700 tests. next: run2 ONLY=pdf,plugins after run1 search
2027-01-01T17:31:47Z heartbeat: run1 indexing 4829/8321, suite 8359 pass 0 fail so far
2027-01-01T17:48:56Z heartbeat: run1 indexing 7663/8321, suite 12644 pass 0 fail
2027-01-01T18:03:57Z progress: run1 done (PASS #8684 too); run2: #8696 outline collapse lost when tab.outline is replaced ~13s after open (investigating, run3 pdftime probe); #8686 plugin name too long, fixed in run3
2027-01-01T18:09:10Z progress: run3: #8686 PASS (packaged plugins). PDF: document loaded twice on open -> onViewerReady twice -> outline replaced ~16s -> collapse-all lost. run4 = same probe on ce32edec4 (before today's merges) in /work/app (checked out ce32edec4; switch back to b4e7207779 after)
2027-01-01T18:14:31Z progress: real app done (TABLE.tsv on wip/fix-merge0101; run4 on ce32edec4 proves the double PDF load is pre-existing). waiting for full suite (1566/3140 files at 18:14). next: parse /work/out/suite.json with /work/out/parse.py, compare with prbody/tests0101-fix TABLE.tsv, write prbody/merge0101-fix
2027-01-01T18:32:20Z heartbeat: suite 2077/3140 files, 26199 pass 0 fail
2027-01-01T18:51:28Z heartbeat: suite 37747 pass 0 fail, in test/widgets
2027-01-01T19:12:27Z done: prbody/merge0101-fix 4af07514f
