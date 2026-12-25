# re8073 — redo of closed PR #8073 (#7883: close a plugin's tabs on disable/remove)

Result: **NOT READY**. Per notes/re8073.md ("if a safe fix needs a design far bigger than the PR -> NOT READY with the reason").

## Why
PR #8073 was closed four times (23.12 22:31Z, 24.12 01:43Z, 25.12 01:00Z). Each round fixed the reported points, and each review then found new data-loss or race paths. The last closing review (Y-PLONI, 25.12 01:00Z) lists 4 failing repros on 6cfdccf67:
1. A tab in another window with `ui.setUnsavedChanges` closes after only the generic warning. The unsaved-edits warning and the plugin's message are missing (API contract).
2. After a transient workspace-load failure, the warning runs on an empty or stale list and shows nothing. Pruning later deletes the tab, even from a pinned workspace.
3. Window B already loaded the disabled state, then re-enable in window A does not refresh B.
4. A remove that deleted the DB row and then failed in cleanup sends no close event, so the other window keeps a stale tab and plugin list.

The maintainer prepared a diff for 1, 3 and 4 (explicit enable/disable/remove event, published at the DB commit point) and did not apply it. The blocker is pruning saved workspaces:
- Today the initiating window's live listener does the pruning. Moving it into WorkspaceRepository removes that dependency, but it breaks the existing snapshot-write contract.
- Checked on upstream/dev 5d1510840: `UpdateCurrentWorkspaceTabs` freezes the tab JSON when the event is constructed (`_tabsSnapshot = _captureTabs(tabs)`, lib/workspaces/bloc/workspace_event.dart:106-124). `_onUpdateCurrentWorkspaceTabs` / `_onSetWorkspacePinned` write that frozen snapshot later through `mutateWorkspaces`, after waiting in the bloc's `sequential()` queue (lib/workspaces/bloc/workspace_bloc.dart:110-116, 450-517).
- So a snapshot queued in another window before the prune can land after it and put the plugin tab back. A workspace switch that already read its snapshot has the same problem.

A correct fix has to define three things together:
- the disable/remove commit point and its cross-window event,
- the unsaved-edits consent across windows,
- how a prune is ordered against snapshot writes that are already queued (e.g. a tombstone/generation check inside `mutateWorkspaces`, or pruning applied at write time).

That redesigns workspace persistence and window lifecycle. It is not the "small diff" a redo allows, and the maintainer said explicitly that he will not take it in part. A mounted check or a local flag would be the workaround FIX.md forbids.

## Suggestion for the owner / maintainers
- Keep #7883 open as a design item: "plugin-disable commit event + workspace prune that is ordered against queued snapshot writes".
- Or narrow the scope with a maintainer decision: close only the live tabs in the initiating window (with the unsaved-edits warning). Leave other windows and saved workspaces showing the existing "plugin disabled" placeholder, as on dev today. That would need the issue decision of 22.12 to change.

No new setting. No code, no pubspec change. Old branch fix/close-disabled-plugin-tabs-7883 @ 6cfdccf67 is untouched.
