2026-12-17T13:08:29Z worker 00-A: claim fix-7632
instructions: FIX.md + notes/7632.md
wip: wip/fix-7632 (none yet)
next: read notes, verify on current upstream/dev
2026-12-17T13:12:38Z progress:
wip: wip/fix-7632 4c6c9bf30 (branch feat/copy-with-section-link-7632 = a774492eb test + 4c6c9bf30 feature, on upstream/dev e0293da15)
done so far:
- test test/widgets/misc/copy_with_link_test.dart fails on dev (compile), 6/6 pass on branch
- "העתק עם קישור" in the "קישור" submenu (direct_link_menu_entries.dart onCopyWithLink), wired in combined_book_screen + simple_text_viewer via buildTextBookActionsRow; CopyUtils.withLink applied in writeSelectedTextCopy(link:)
- dart analyze clean on touched files
running: related suites (118 files: grep of tests importing touched files) on branch and base: flutter test -j 1 $(cat /tmp/rel.txt) — logs /tmp/suite_branch.log /tmp/suite_base.log
next: compare counts, ui_lint, merge-tree vs open PRs, BODY/VERDICT -> prbody/7632-fix, push branch feat/copy-with-section-link-7632
heartbeat: 2026-12-17T13:27:41Z (loop)
2026-12-17T13:38:04Z done: prbody/7632-fix 20b8c7772 (READY; branch feat/copy-with-section-link-7632 @ 4c6c9bf30)
