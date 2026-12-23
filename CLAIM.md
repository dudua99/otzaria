claim: qa-8108q
time: 2026-12-23T19:26:00Z
worker: 99-U10
instructions: WORKER.md + QA.md + notes/8108q.md + notes/8108.md + prbody/8108-fix
wip: wip/qa-8108q (not yet)
done so far: -
next: read prbody/8108-fix, build env, run checks 1-7 of notes/8108q.md
progress 2026-12-23T19:32:56Z: flutter 3.50.1 at /root/flutter, branch checked out (qa @ 516a4037b = dev 4ba95a19d + 2). Library v41 DB in /root/lib41/seforim.db. Diff reviewed. Finding under check: reader keeps "block lines" (isReaderBlockLine: centered/hadran/long/<p>/<div> lines) out of the paragraph run (reader_line_item.dart readerItemParts), the print joins every line of the item.
next: measure block lines in real Tanach/Talmud; real PDF of Psalm 119 + timing
progress 2026-12-23T19:40:10Z: wip: wip/qa-8108q 04e1e2887 — fix: block lines (isReaderBlockLine) stand alone in continuous print; real data: 33 hadran lines in Bavli ברכות (9) + שבת (24) were glued into the paragraph. Test 'שורת הדרן עומדת לבדה' fails on 516a4037b, passes.
next: real PDF Psalm 119 + whole Psalms timing (harness in /root/q), Word XML check, tests branch vs dev, merge-tree
progress 2026-12-23T19:45:30Z: real data checks done (harness: /root/q/harness, not committed): Psalm 119 PDF 3 pages vs 10, letters identical both modes; whole Psalms 57 vs 142 pages, ~1.0s vs ~1.07s (3 runs), 301 blocks; Word Psalm 119 = 1 paragraph, letters identical; Berakhot hadran own paragraph after fix; 360x640 x1.5 no new overflow.
running: flutter test -j 1 test/printing + 7 related files, branch then dev worktree (/root/base). Re-run: same command.
next: counts, merge-tree vs dev + open PRs, push fix commit to feat/print-continuous-text-8108, prbody/8108q-qa
done: prbody/8108q-qa e3def6cbeb51aed3a87865899ba7ff0aaafc5e61 (READY, fix 04e1e2887 pushed to feat/print-continuous-text-8108) 2026-12-23T19:59:56Z
heartbeat: 2026-12-23T20:00:32Z (loop)
