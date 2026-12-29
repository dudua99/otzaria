claim: qa-8437r
time: 2026-12-29T15:42:02Z
worker: 99-U8
instructions: QA.md + notes/8437r.md + prbody/8437r-fix
heartbeat: 2026-12-29T15:43:42Z
running: own query set /tmp/qa37/mine/q_mine.txt (4698 new queries) on dev 26b643ca2 and branch 286166744 via fv_harness (FV_RULES=1 FV_TOP=50)
next: compare, related tests branch vs base, review
heartbeat: 2026-12-29T15:51:31Z
finding: name + extra word + section initials (התוספות רי"ד ב"ק, התוספות ר"י הזקן ב"ק, רא"ש כתב יד ר"ה) -> new off-tractate false rows vs dev (12 queries); cause: 'first' rule from 4865a7ce9
running: test/find_ref test/book_aliases on both
done: prbody/8437r-qa 16b1fe4 (NOT READY: name+word+initials false rows)
