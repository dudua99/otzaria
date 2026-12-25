claim qa-8226 2026-12-25T09:19:36Z by worker 00-C
instructions: QA.md for fix/parasha-aliyah-gap-8226 (prbody/8226-fix)

progress 2026-12-25T09:22:35Z: repro fails on dev (16.7px) and passes on branch f0f930f85; running 150 related tests branch (/home/user/otzaria) + base (../base8226): flutter test -j 1 $(git grep -l -E 'smart_text/|inline_section_markers|smart_text_css' -- test)
next: compare counts, analyze/format/ui_lint, merge-tree vs open PRs, write prbody/8226-qa
done: prbody/8226-qa 39a9f0f66 (READY)
