claim: fix-7665
worker: 00-E
started: 2026-12-17T13:04:32Z
instructions: FIX.md + notes/7665.md (feature-default)
wip: wip/fix-7665 (none yet)
next: verify on dev, tests first
heartbeat: 2026-12-17T13:06:45Z
wip: wip/fix-7665 7b6cbd555
done so far:
- tests failing on dev: text_book_screen_actions_test "קדימה זמין" (1200) + pdf_page_keys_test "קדימה ב־PDF" (forward is inside responsive_actions/pdf_actions)
- history: f776d3ad7 (palmoni5, #4815) forward "next to back like a browser"; 394738c9d (ypl) moved it into ResponsiveActionBar trailing (narrow panes)
next: move forward to leadingItems after back (text: AppTopBarItem priority normal + menuAction; pdf: next to _buildHistoryBackButton), keep only-when-available
heartbeat: 2026-12-17T13:10:57Z
wip: wip/fix-7665 (fix done, test adjusted for narrow widths)
local final branch feat/reader-forward-next-to-back-7665 = 2 clean commits (test, fix) built from wip tree
next: fail-on-base check, suites test/text_book test/pdf_book test/widgets/navigation branch vs base, ui_lint, shots
heartbeat: 2026-12-17T13:11:40Z — running suites (detached): flutter test -j 1 $(cat suite_files.txt) on branch (/home/user/otzaria) and base (/home/user/base)
heartbeat: 2026-12-17T13:18:01Z — suites running; real-app shots BEFORE build running (worktree /home/user/shotwt @ upstream/dev, test file shots_7665_test.dart saved below)
heartbeat: 2026-12-17T13:26:43Z (loop)
done: prbody/7665-fix 8527f90f5 (2026-12-17T13:33:56Z) — READY; branch feat/reader-forward-next-to-back-7665 @ da6dd9be4; shots qa-shots/7665-real 535699eb0, prbody/7665-shots f6346a7f9
