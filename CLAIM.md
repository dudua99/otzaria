claim qa-re8535
started: 2026-12-30T17:16:03Z
worker: 99-U7
will do: independent QA per QA.md of prbody/re8535-fix (fix/alt-toc-lazy-semantics-5994b @ 6d4e4995c)
instructions: QA.md + notes/pal30.md section re8535
heartbeat: 2026-12-30T17:49:14Z
wip: wip/qa-re8535
done so far:
- FOUND REGRESSION: test/text_book/view/alt_toc_sidebar_far_heading_test.dart new test 'אחרי מעבר לכותרת רחוקה, חזרה בקריאה לסימן הקודם מציגה את הענף שלו (הכל פתוח)': dev 2/2 pass, branch 6d4e4995c fails (list shows סימן 147-148 instead of 155).
next: confirm cause (absolute-offset centering animation after jumpTo on the estimating list), write prbody/re8535-qa NOT READY.
heartbeat: 2026-12-30T18:07:40Z
- local branch qa2 (not pushed to PR branch yet): 5153ec752 tests + 8ed1af548 fix (jump after far jump; non-laid-out kept branch -> jump path). Branch suite 76/76. Content in wip/qa-re8535 @ 82185114e.
- keyboard: after scroll away, focus on selected (kept, offscreen) row; arrows do nothing on branch. dev comparison running.
done: prbody/re8535-qa b9301a1a3 (NOT READY; branch fix/alt-toc-lazy-semantics-5994b now @ 8ed1af548; failing keyboard test on wip/qa-re8535 @ 9abc68e06) 2026-12-30T18:20:42Z
