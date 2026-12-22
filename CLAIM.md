claim fix-4394m
2026-12-22T05:26:24Z worker 99-U1: per FIX.md + notes/4394m.md -> prbody/4394m-fix
instructions: FIX.md + notes/4394m.md + queue line
wip: wip/fix-4394m (none yet)
next: read notes, recheck
2026-12-22T05:29:18Z progress:
wip: wip/fix-4394m 79794952a (branch rebased onto upstream/dev f25feaa3b, selected_text_copy_test resolved to 'רבי $marker יוחנן'; old head 88312a65c)
plan: glue seif tag to next word — markTurSeifTags emits U+00A0 for the space right after </b>; withTurSeifSpaces restores it on copy
next: failing sweep test (300-1200), fix, suites, shots v44
2026-12-22T05:46:37Z progress:
wip: wip/fix-4394m 1e6481a85
done so far: rebase onto dev f25feaa3b (79794952a); test cbe3b4d66 tur_seif_letter_glue_test (fails on 79794952a: 37/118 widths); fix 1e6481a85 (U+00A0 after </b> in markTurSeifTags + withTurSeifSpaces restores on copy; justified/marker_display expectations updated). Measured old vs new 300-1200: alone 37->0, line-start letterRight identical, 12/901 widths letter mid-line w/o extra gap (old: 6)
running: flutter test -j 1 test/widgets test/printing test/book_common test/text_book on branch and old head 79794952a (worktree ../old), logs /tmp/s_new.log /tmp/s_old.log
next: shots v44, BODY/REPLY/VERDICT, push branch --force-with-lease (rebase allowed this round)
2026-12-22T05:49:59Z heartbeat: suites running (logs /tmp/s_new.log /tmp/s_old.log); shots env setup running (apt/WPE/lunar/libjpeg/v44 DB); harness = prbody/4394l-shots harness adapted (sweep 800..1400 step 4, alone letters)
2026-12-22T05:57:15Z heartbeat: suites still running; shots BEFORE run (worktree /home/user/sh @79794952a, harness integration_test/shots_4394m_test.dart, run script run_phase.sh, logs /tmp/shots)
2026-12-22T06:14:35Z progress: real shots done qa-shots/4394m-real @ 5b036b354 (before 48/151 widths alone, after 0/151; v44, טור או"ח א). suites still running (/tmp/s_new.log /tmp/s_old.log). next: BODY/REPLY/VERDICT/REPORT, push branch with --force-with-lease, prbody
2026-12-22T06:19:11Z heartbeat: BODY/REPLY/REPORT drafted locally; waiting for suites (~4700/7600)
2026-12-22T06:28:54Z heartbeat: suites ~5600/7600
2026-12-22T06:38:43Z heartbeat: suites ~6560/7600, no failures on branch so far
2026-12-22T06:44:21Z done: prbody/4394m-fix 008f134 (READY; branch feat/commentary-marker-spacing-4394f force-with-lease 88312a65c -> 1e6481a85; shots qa-shots/4394m-real @ 5b036b354)
