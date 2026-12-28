claim qa-8390
started: 2026-12-28T12:23:27Z
worker: 00-B
instructions: QA.md + notes/new28.md section 8390, fix branch fix/plugin-open-book-empty-text-8390 @ 304fbf910
next: read QA.md, reproduce on dev, review fix
heartbeat: 2026-12-28T12:32:25Z
done so far:
- new test fails on dev 68c5cad04 (Expected 'שורה ב' Actual ''), passes on branch 304fbf910 (3/3)
- endLine inclusive checked (bloc uses same); divineNames spans are whole-book
- env: flutter 3.50.1 ~/flutter, apt libgtk-3-dev needed for super_native_extensions
next: flutter test -j 1 test/plugins/bridge on branch + base (../base worktree), analyze/format/ui_lint, merge-tree open PRs, prbody/8390-qa
done: prbody/8390-qa 0c0a137f3 (2026-12-28T12:47:21Z) READY
