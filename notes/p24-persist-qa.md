# p24-persist qa — independent QA of `perf/unchanged-list-write-p24-persist` @ c94ca336f

Read notes/round24.md and `git show origin/prbody/p24-persist-fix:BODY.md` first. Do not change the branch; report only.

This touches how user data is saved, so the first question is safety, the second is value.
1. **Safety.** Two windows, both with unsaved changes: A writes list X, B writes the same X a moment later, then A writes Y. Nothing may be lost and every window must show the last state. Also: `mutate` that returns an identical list while another window changed the row in between; a mutate that throws; a crash (kill) between the two writes; import/restore of a backup; "clear history" and undo; bookmarks and workspaces, which use the same `mutate`.
2. Does anybody rely on the change signal after an identical write (listeners that refresh something else, tests that wait for it)? Search all listeners of the signal in lib/.
3. `WHERE ... IS NOT excluded...` in the upsert: check a NULL `current_index`, a first insert, a row of another window, and that `changes()`/the return value is not used by a caller.
4. **Value in milliseconds.** Real file on disk (not :memory:), 200 history rows and 30 tabs with realistic JSON: median of 9 for one "window loses focus" without a change, dev vs branch, for one window and for two windows; also the time on the UI isolate only. If the UI isolate saves less than 5 ms, say it plainly: then the answer is NOT WORTH A PR.
5. Run test/core/user_state test/tabs test/history test/workspaces test/bookmarks test/settings/services (backup), analyze, format, ui_lint.

Result: prbody/p24-persist-qa. No PR, no comments.
