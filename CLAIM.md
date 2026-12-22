2026-12-22T15:50:50Z claimed: qa 7834z per QA.md + QUEUE line (prbody/7834z-fix) -> prbody/7834z-qa
worker: 99-U1
instructions: WORKER.md + QA.md + QUEUE line 7834z qa + prbody/7834z-fix + notes/7834z.md
wip: wip/qa-7834z (none yet)
next: read QA.md and fix result
heartbeat: 2026-12-22T15:53:55Z
done so far: read diff. v44 DB (/root/lib44, v44-20261218123905): too-general cats: תנ״ך(1) 8 subs 0 books; שו״ת(1150) 4 subs 0 books; קבלה(522) 16 subs 2 DIRECT books; מדרש>הלכה(41) 3 subs 5 direct books.
FINDING: _splitTooGeneralCategorySettings runs for every _isTooGeneral category incl. ASCII-matching ones (קבלה, מדרש, הלכה) whose key is the legit fallback target of direct books -> on every start their choice is copied to all subcategories and then deleted (lost). Same for a personal book directly under תנ״ך.
next: failing test for that, fix = split only titles that the old exact match missed (gershayim) and only categories without direct books; then suites, QA.
heartbeat: 2026-12-22T16:05:19Z
done so far: QA commits a003a4771 (test, 2 new tests fail on 5733ce7e7, pass on dev) + 19ff7789d (fix: split only gershayim titles + skip categories with direct books) pushed to wip/qa-7834z. 5 producer tests fail on dev (verified). flutter at /root/sdk/flutter (3.50.1), libgtk-3-dev needed.
next: related suites (files in test/ importing category_settings_utils/page_shape_settings_manager/category_commentators_*) branch vs base worktree /root/base, analyze/format/ui_lint, merge-tree vs open PRs, push to fix branch, prbody/7834z-qa
done: prbody/7834z-qa e51f94bbc (READY; fix branch at 19ff7789d) 2026-12-22T16:16:44Z
