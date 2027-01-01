claim: func36
time: 2026-12-31T22:27:32Z
worker: 00-C
instructions: WORKER.md + notes/dec31.md sections func32 (same rules), split31d, split32, "split* rows" (baseline.json) + notes/round29.md split29 proofs + prbody/func32-fix TABLE.tsv and func35 (skip their methods)
plan: list longest methods under lib (not widget trees, not files of open PRs, not func32/func35 methods), extract 3-5 clearest into named private methods, one commit each, branch refactor/func36 on upstream/dev 0cb9cc1b4
next: set up flutter, method-length list

update: 2026-12-31T22:42:40Z
wip: wip/fix-func36 d7e16953e9 (= refactor/func36)
done so far: e403df0282 performLibraryMove -> _saveMovedLocationSettings, _deleteOldLocationAfterMove (+ source-text test indent/indexOf start updated); tests change_location_dialog + semantic_model_catalog 98 = dev 98. d7e16953e9 _downloadToPathOnce -> _finishUnsatisfiedRange, _verifyDownloadedLength, _discardUnsafePartial; 9 files +511 ~3 -1 = dev (same failure: plugin_bridge_adapter_test fs write mid-failure, root).
next: PluginFsService.extractZstd -> _deleteSourceIfUnchanged; then split_check, analyze whole project, merge-tree, TABLE/VERDICT
notes: flutter 3.50.1 at /root/flutter; needs apt libgtk-3-dev for native assets; method list: mlen tool from wip/fix-func35 func35/mlen.dart.txt
heartbeat: 2026-12-31T23:00:03Z (loop; full suites running: /root/m/run.sh <tree> <out>)
heartbeat: 2026-12-31T23:15:06Z (loop; full suites running: /root/m/run.sh <tree> <out>)
heartbeat: 2026-12-31T23:30:09Z (loop; full suites running: /root/m/run.sh <tree> <out>)
heartbeat: 2026-12-31T23:45:12Z (loop; full suites running: /root/m/run.sh <tree> <out>)
heartbeat: 2027-01-01T00:00:15Z (loop; full suites running: /root/m/run.sh <tree> <out>)
heartbeat: 2027-01-01T00:15:18Z (loop; full suites running: /root/m/run.sh <tree> <out>)

update: 2027-01-01T00:25:56Z
done: prbody/func36-fix ae6d772a36 (branch refactor/func36 @ 3d91531505). Full suite dev +42321 ~452 -28; branch stopped at 37926 by an OOM kill (27 failures, all in dev's list) — QA must run the branch suite to the end.
