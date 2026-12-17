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
