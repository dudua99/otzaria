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
