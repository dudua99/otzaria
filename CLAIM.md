claim: qa-re8297
time: 2026-12-27T02:38:36Z
worker: 00-D
instructions: WORKER.md + QA.md + notes/re8297.md (QA of prbody/re8297-fix, branch fix/find-ref-numeral-location-7955-v4 @ 89475f5bf)
wip: none yet
next: read notes/re8297.md + QA.md, set up flutter, check out branch
heartbeat: 2026-12-27T02:45:05Z
wip: none (QA)
done so far:
- flutter 3.50.1 at /root/sdk/flutter; worktrees /root/qa (branch 89475f5bf) /root/base (dev e0da4da24); pub get ok
- v44 DB downloaded + sha256 verified, at /root/db/seforim.db (SeforimLibrary release v44-20261218123905 parts 000+001, zstd)
next: own query set (amud order, chapter books with ':', shared exact aliases, AltToc books) through harness wip/fix-re8297-data fv_harness_test.dart on dev and branch; SQL check of every added location; tests branch vs base
heartbeat: 2026-12-27T02:52:30Z
done so far:
- own query set /root/qaw/q_mine.txt (2641; 2341 not in author's set) through fv harness, dev vs branch: 2543 same, 98 location added first, rest identical
- FOUND: 'הגהות הבח על ריף ב' -> 'דף ד:' (book 2325, TOC only 'דף א.' + 'דף ד:'): side letter of the amud mark matched as daf numeral when the query has no mark
next: failing unit test for that case, fix in _soleTocTarget/_altTocCompetes (amud side not a location word), rerun harness, suites
heartbeat: 2026-12-27T02:54:25Z
wip: wip/qa-re8297 ad12fa083 (on top of 89475f5bf: test e7e06bb98 fails on 89475f5bf, fix ad12fa083 in _locationWords strips amud side)
done so far:
- test + fix pushed to wip/qa-re8297 (not yet to the fix branch)
running: harness author set (q_all 6515) dev vs qa-fix, and my set on qa-fix; outputs /root/qaw/outA_*.tsv out_qa2.tsv
next: compare, related suites (-j 1) branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, push to fix branch, prbody/re8297-qa
heartbeat: 2026-12-27T02:57:34Z (loop)
heartbeat: 2026-12-27T03:03:00Z running related suites branch(/root/qa ad12fa083) vs base(/root/base dev e0da4da24): flutter test --no-pub -j 1 $(cat tests.txt) (165 entries: test/find_ref + files importing find_ref_*/seforim_repository), logs /root/qaw/suite_*.log; harness after fix: author set 6483 same/32 add (= author), mine 2544 same/97 add, only the false hit removed
heartbeat: 2026-12-27T03:07:17Z
wip: wip/qa-re8297 2532fe79a
done so far:
- FOUND 2: exact ALIAS used as proof of the book: v44 aliases are attached to single volumes ('תשובות הרשבא'->part ד only, 'טורי זהב'->חו"מ, 'רבנו חננאל'->עירובין, 'תשובות'->רדב"ז א, 'אבן'->אברבנאל יואל): 'תשובות מה' puts Radbaz 45 above 'תשובות מהר"ם'. Test + fix (only matchRank==0 = full title proves the book) committed.
- base suite (dev) still running /root/qaw/suite_base.log; branch suite must be RE-RUN on final head (was killed: files changed mid-run)
running: harness q_author + q_mine on new head -> /root/qaw/outA_qa3.tsv out_qa3.tsv
next: compare vs base outs (outA_base.tsv, out_base.tsv), rerun branch suite, push commits to fix/find-ref-numeral-location-7955-v4, prbody/re8297-qa
heartbeat: 2026-12-27T03:12:36Z (loop)
heartbeat: 2026-12-27T03:27:38Z (loop)
done: prbody/re8297-qa bf0ac84 (READY; branch fix/find-ref-numeral-location-7955-v4 @ 2532fe79a, 4 QA commits; data wip/qa-re8297-data) 2026-12-27T03:28:23Z
