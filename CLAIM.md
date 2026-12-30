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
