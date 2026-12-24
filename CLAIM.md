claim: fix-btn-readerA
time: 2026-12-24T14:16:03Z
worker: 99-U8 (run 2)
takeover: of claim-old/fix-btn-readerA-2412 41d6f4b88 (HANDOVER in notes/btn-areas.md)
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-readerA + HANDOVER)
wip: wip/fix-btn-readerA 00e6d84ba
done so far: perf/reader-click-btn-readerA @ fd68bff32 (previous run)
next: before-normal 5 launches 'line click,select drag'; weak both sides; TextSelectionManager listeners audit; full test/text_book; ledgers; prbody
progress 14:30Z: TextSelectionManager listeners audit DONE: only listener is CombinedView._onSelectionModeChanged (setState when not in mode / deferred to pointer up). Everything _clearSelectionState and ClearSelectionAction reset is a ValueNotifier or read only inside handlers (context menu, drag capture, note editor) -> no visible state depended on the empty notification.
running: /home/user/w/ra_chain.sh (copy in wip soon): builds dev + branch with wip readera_test.dart, then before-normal 5 launches --count-builds 'line click,select drag', before-weak 3, after-weak 3 (probe 68c650bb3). after-normal = wip/fix-btn-readerA after-normal.tsv.
heartbeat: 2026-12-24T14:31:19Z (loop)
heartbeat: 2026-12-24T14:46:21Z (loop)
heartbeat: 2026-12-24T15:01:23Z (loop)
done: prbody/btn-readerA-fix be7fdd5 (branch perf/reader-click-btn-readerA @ fd68bff32, READY + PARTIAL ledgers)
