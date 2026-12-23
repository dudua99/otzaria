claim: fix-8108
worker: U1
started: 2026-12-23T18:42:49Z
instructions: WORKER.md + FIX.md + notes/8108.md + notes/in/8108.md
plan: feature — print Tanach as continuous text (checkbox in print screen, PDF + Word), branch feat/print-continuous-text-8108
wip: wip/fix-8108 (not yet)
next: read code (printing_screen.dart, continuous view logic)
---
update: 2026-12-23T18:49:24Z
wip: wip/fix-8108 3f11ba56f (base upstream/dev 4ba95a19d)
done so far:
- test commit 011b9a41f: test/printing/printing_screen_continuous_text_test.dart + Word test in printing_screen_word_export_test.dart
- WIP fix 3f11ba56f: PrintingScreen.supportsContinuousText/initialContinuousText, switch "טקסט רציף", _buildPrintBlocks merges lines per continuousReadingLayout item (same as reader), paragraph breaks after any line with notes/commentary (like the reader's inline card); reader_print_actions passes state.supportsContinuousReadingMode/continuousReadingMode
next: install gtk dev libs (super_native_extensions native build), run tests branch vs base, analyze/format/ui_lint, real shots
---
heartbeat: 2026-12-23T18:57:37Z
wip: wip/fix-8108 0c5cfedfb — new tests pass (5 + Word 1), format/analyze/ui_lint clean
running: related suites branch vs base (/tmp/w/suite.sh: flutter test -j 1 test/printing + 7 importers), shots env setup (WPE SDK, lunar libs, library v41)
next: shots per SHOTS.md (harness shots_8108_test.dart: תהלים continuous → reader handlePrintPress → print screen), then clean branch feat/print-continuous-text-8108 (2 commits) + prbody
---
heartbeat: 2026-12-23T19:18:22Z
branch pushed: feat/print-continuous-text-8108 @ 516a4037b (test d3b419436 + fix)
shots: qa-shots/8108-real @ d535c5bdc, prbody/8108-shots
running: final related suite on the final tree (/tmp/w/final.sh)
next: write prbody/8108-fix (BODY.md + VERDICT.md)
done: prbody/8108-fix 1661779f7 (branch feat/print-continuous-text-8108 @ 516a4037b) 2026-12-23T19:21:59Z
