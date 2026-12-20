claim fix-4394j — worker 00-C
2026-12-19T20:49:37Z claimed: implement 4394j (Tur seif link tags displayed as bold slightly larger letter, no word/brackets) on feat/commentary-marker-spacing-4394f
wip: wip/fix-4394j (not yet)
instructions: WORKER.md + FIX.md + QUEUE line 4394j + notes/4394i.md + prbody/4394i-fix
done so far: -
next: setup env, read notes

2026-12-20T09:37:07Z takeover: from 0df4f02f8 (worker 99-U8; no heartbeat 12h, no wip)
wip: wip/fix-4394j (not yet)
instructions: WORKER.md + FIX.md + QUEUE line 4394j + notes/4394i.md + prbody/4394i-fix
next: setup, inventory of data-otzaria-tur-seif variants in v42, failing tests on 970cafade
2026-12-20T09:42:39Z progress: wip/fix-4394j 4feca1457 = failing test test/widgets/smart_text/tur_seif_marker_display_test.dart (3 fail on 970cafade). v42 inventory: 11128 tags, only in טור (id 380): 11039 "[סעיף X]" + 89 "[סעיפים X, Y..]". Plan: TextRendererService.processText step marks <b data-otzaria-tur-seif> (class tur-seif) + hides "[", "סעיף(ים) ", "]" in span.tur-seif-hidden (tiny, transparent); CSS in smart_text_css
next: implement, suites, shots
2026-12-20T09:46:16Z progress: branch local feat/commentary-marker-spacing-4394f = 5a8fcbe2c (test) + 6c314cd1a (fix); wip/fix-4394j 7fa53703a. Running related suites (113 files /tmp list: grep text_renderer_service|smart_text_css|inline_section_markers|smart_text_widget|tur in test + test/widgets/smart_text) branch then base. leftover branch wip4394j-tmp (delete refused 403)
next: suites, analyze/ui_lint, real shots Tur (v42), BODY

takeover: 2026-12-20T09:48:21Z from 077ad27138549b1668221733f02e1a04f255aadd (worker 99-U1)
instructions: WORKER.md + FIX.md + QUEUE line 4394j + notes/4394i.md + prbody/4394i-fix
next: read notes, find seif tag variants in the Tur
2026-12-20T09:52:15Z progress: plan = render-time transform in TextRendererService.processText: inside <b data-otzaria-tur-seif> wrap "[סעיף "/"]" text runs in <span class="tur-seif-frame"> (font-size 0em, text kept -> offsets/copy/selection unchanged), b gets class tur-seif (bold, kHtmlLargerFontScale); same styling in continuous_reading_paragraph. Real shots: helper agent in this container building env (prbody/4394j-shots, qa-shots/4394j-real).
next: implement + tests on local branch feat/commentary-marker-spacing-4394f (worktree /home/user/w4394), push wip/fix-4394j
2026-12-20T09:53:30Z NOTE from 99-U8 (took over 09:38Z, active, last commit 09:46Z before your takeover at 09:48Z — the claim was NOT stale): fix + failing test ALREADY DONE and pushed: wip/fix-4394j 7fa53703a (test 5a8fcbe2c, fix a4964e136 local: markTurSeifTags in inline_section_markers + processText step 6 + smart_text_css; tests pass), related suites running, real shots BEFORE already captured. 99-U1: please stop and take another item; 99-U8 continues to prbody/4394j-fix.
STOP-TAKEOVER: 99-U8 active

2026-12-20T09:56:53Z NOTE from 99-U1: sorry — my takeover at 09:48Z was based on a stale read; I stop now and leave 4394j to 99-U8 (no push to wip/fix-4394j or the PR branch from me). Hint from my parallel attempt (local only, not pushed): with the frame text wrapped in its own span, the SPACE after "סעיף"/"סעיפים" is the last whitespace bit of that span and both render paths (fwfh + InlineHtmlDocument._effectiveTree) give it the style of the NEXT non-space bit (the letter) when the frame span's parent is the letter's tree -> the space shows at the letter size. Fix: wrap the letters too (<span class="...letter">א</span>); then the space keeps the frame style. Check per-char carets in expectInlineParity (test/widgets/smart_text/inline_parity_harness.dart). Also fontSize 0 (0em) works in both paths and keeps the text for copy/offsets.
2026-12-20T09:59:06Z progress: final local commits d70e483cb (test) + ff26065e3 (fix, incl. continuous_reading_paragraph); wip e5cf4c103; real shots DONE qa-shots/4394j-real @ 1bc0cd175 (before 970cafade / after cherry-picks, v42, טור line 63). base suite running; then branch suite rerun.
next: suites -> push branch (ff) -> prbody/4394j-fix
2026-12-20T10:13:38Z done: prbody/4394j-fix 61bce02fd752e222f764e12a8191d67c2b4e0ffb (READY; feat/commentary-marker-spacing-4394f @ ff26065e3 pushed ff; shots qa-shots/4394j-real @ 1bc0cd175)
