claim: fix-8086a
time: 2026-12-23T12:17:44Z
worker: 99-U10
instructions: WORKER.md + FIX.md + notes/8086a.md + notes/in/8086.md
wip: none yet
next: setup flutter, get v44 DB, measure find-ref queries on dev

update 2026-12-23T12:25:15Z:
done so far: env: flutter 3.50.1 at /tmp/w/flutter, v44 DB (sha256 13ba97ef… OK) at /tmp/w/seforim.db, apt libgtk-3-dev (needed by super_native_extensions build). Harness test (not committed) = flutter test with Settings keyDbEffectivePath=/tmp/w/seforim.db + buildFindRefRepository().findRefsConcurrently(q).
done so far: dev 5d9aabf7e: "אייגר חולין"/"איגר חולין"/"רעא חולין" -> only 2684 + 884, book 7808 (חידושי רע״א על תלמוד בבלי; acronyms only full names; TOC level 2 'חולין') NOT in results => case 4b (bug still on dev)
next: full table, tag 0.9.98.3 comparison, root cause in find_ref_repository _planTocLookups

update 2026-12-23T12:32:15Z:
done so far: ROOT CAUSE: _planTocLookups suppressTocForCrossBook (98ffd2905 13.01.2026, narrowed 372a740ae): "חולין" is an exact book title -> TOC lookup suppressed for every hit whose title lacks "חולין" -> 7808 never searched. Not a regression (guard older than book 7808).
done so far: FIX (working tree, not committed yet; copy at /tmp/w/fix.dart is local only): hit whose ROOT category equals root of the exact-title book of nextToken (both 'תלמוד בבלי') is not cross-book; its TOC gets only full matches and does not cancel the global AltToc fallback (else "רעא שבת" lost 18 שו"ע סימן רעא results).
done so far: 321-query compare (36 tractates x 8 commentators + 33 controls, top 100) dev vs fix: 0 results lost; new = 7808 (all רעא/איגר x tractate), 7804, איגרא רמה, רלב"ג. time sum 7673 -> 7918 ms.
next: failing test, commit test+fix on fix/find-ref-eiger-talmud-work-8086, push wip, suites

update 2026-12-23T12:34:24Z:
wip: wip/fix-8086a a45e5a322 (= branch fix/find-ref-eiger-talmud-work-8086 pushed to origin; test c7abda680 + fix a45e5a322 on upstream/dev 5d9aabf7e)
done so far: new test test/find_ref/find_ref_whole_talmud_work_test.dart: 2/3 fail on dev, 3/3 pass on branch; test 3 also fails if the global-AltToc exclusion is removed.
next: suites -j 1 (test/find_ref + importers) branch vs base worktree /tmp/w/base; analyze/format/ui_lint; merge-tree vs open PRs (#8068 esp.); BODY/VERDICT

update 2026-12-23T12:41:49Z:
wip: wip/fix-8086a 88d9952b9 (branch fix/find-ref-eiger-talmud-work-8086 same head)
done so far: suite run1 branch 1447/~6/-1: find_ref_acronym_match_test "זהר שמות" fixture had every book in fake section 'ספרייה' -> added real category paths (commit 88d9952b9; passes on dev and branch). merge-tree vs 30 open PRs: no new conflict. analyze/format clean, ui_lint 0 new. Old tag 0.9.98.3+809 measured with flutter 3.47.7 (/tmp/w/cmp_old.txt).
next: suite rerun branch (running) vs base (running), real-DB "זהר שמות" check, BODY/VERDICT -> prbody/8086a-fix

done: prbody/8086a-fix b1ad93d9f (branch fix/find-ref-eiger-talmud-work-8086 @ 88d9952b9, READY) 2026-12-23T12:50:02Z
