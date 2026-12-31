claim: fix-split31b
time: 2026-12-31T12:47:11Z
worker: 00-E
what: split31b refactor (notes/dec31.md split31 + notes/round29.md split29 rules): lib/plugins/services/plugin_runtime_dispatcher.dart, then next longest untouched lib files.
instructions: notes/dec31.md split31 + notes/round29.md
wip: wip/fix-split31b2 497d0dc07 (wip/fix-split31b has an older copy of commit 1 with a typo in the message; ignore it)
next: setup flutter, read dispatcher

progress 2026-12-31T12:57:06Z:
wip: wip/fix-split31b2 497d0dc07 (wip/fix-split31b has an older copy of commit 1 with a typo in the message; ignore it)
done so far:
- commit 1: plugin_runtime_event_delivery.dart (part, extension _PluginRuntimeEventDelivery); analyze clean; plugin_runtime_dispatcher_test 82/82.
- env: flutter 3.50.1 at /root/flutter, apt libgtk-3-dev needed for flutter test (native assets).
- scratch tools: carve.py (move line ranges into a part+private extension), qualify.py (prefix statics after analyze).
next: part 2 = foreground suspend/resume lifecycle (_scheduleForegroundReconciliation, _desiredForegroundKeys, _serialize*, _reconcileForeground, _suspend/_resumeForeground, _ownsLifecycle, _setNativeSuspended, _flushQueued, _enqueue, _dispatchLifecycleEvent, _scheduleSuspendAfterGrace); part 3 = discard (_discardLimits, _scheduleDiscardCheck, _isDiscardExempt, _discardBlocker). Then proofs.

progress 2026-12-31T13:07:44Z:
wip: wip/fix-split31b3 0cb842477 (USE THIS; b and b2 are stale copies)
done so far: 6 commits: dispatcher -> event_delivery / foreground_lifecycle / discard parts (2247->1340); tabs_bloc -> tab_matching / existing_tab_updates / panes parts (2272->1438). Each: analyze clean, related tests pass.
skipped: find_ref_repository.dart (branch feat/find-ref-personal-pdf-outline-8237 changes it, PR allowed by the owner); fluent_icon_resolver.dart (one data table); *.g.dart (generated).
next: maybe one more free file, then proofs (split_check.py, ref counts, flutter analyze, full suite branch vs dev, Xvfb app start), TABLE.tsv, prbody.

progress 2026-12-31T13:08:16Z: running the full suite (long). branch = wip/fix-split31b3 head, dev = aa70ad07f in a worktree. Re-run: 'flutter test -j 4 --file-reporter json:<out>' on each side. Heartbeat loop active.
heartbeat: 2026-12-31T13:23:19Z (loop)

progress 2026-12-31T13:24:57Z:
done so far: proofs 1-3 + conflicts done (split_check MISSING=14 static prefix lines only, NAMES 12->12; refcount: only +15 PluginRuntimeDispatcher, +5 TabsBloc, +6 'on' = extension headers/prefixes; flutter analyze clean; format clean; ui_lint 0 new; merge-tree vs 63 open PRs: no new conflict). Draft TABLE.tsv + BODY.md in /tmp/out31b (container only).
running: fork Actions flutter_tests.yml run 52972015389 (branch tmp/split31b-probe = 0cb842477) and 52972018728 (dev tmp/split31b-dev = aa70ad07f); Linux WPE plugin probe run 52970742432 (proof 5). Local full suite also running.
next: compare runs, write VERDICT, push prbody/split31b-fix + final branch refactor/split31-b.
heartbeat: 2026-12-31T13:38:21Z (loop)

progress 2026-12-31T13:49:50Z:
- PR #8616 (opened 13:20Z) changes tabs_bloc.dart -> tabs_bloc split DROPPED from this unit, kept on wip/fix-split31b-tabs (3 commits on top of the dispatcher ones).
- final branch pushed: refactor/split31-b @ a6fbefbb3 (3 dispatcher commits). CI on the 6-commit head: branch = dev (45,279 test lines, 0 failures); WPE probe success.
- running on a6fbefbb3: fork flutter_tests 52975991784, WPE probe 52975994942, local test/plugins.
next: collect results, push prbody/split31b-fix (BODY, VERDICT, TABLE, split_check.txt) from /tmp/out31b.
heartbeat: 2026-12-31T13:53:24Z (loop)
heartbeat: 2026-12-31T14:08:26Z (loop)

done: prbody/split31b-fix 8a7f210 (READY, refactor/split31-b @ a6fbefbb3; tabs_bloc split parked on wip/fix-split31b-tabs because of PR #8616) 2026-12-31T14:17:08Z
