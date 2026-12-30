# close7883e — handoff (worker 99-U8, 30.12, stopped by the run's time limit)

Branch: wip/fix-close7883e = fix/close-disabled-plugin-tabs-7883-v3 @ 32641b219 rebased on upstream/dev cb8b467c9
(clean rebase, 2 commits: 47746814f + 2b8107de7). No new code yet. Final branch name: fix/close-disabled-plugin-tabs-7883-v5.
Instructions: FIX.md + notes/pal30.md section close7883e. This file is the analysis; delete it before the final branch.

## Commit points (where a decision or a copy of tabs is stored)

| id | what | where (v3) | written by |
|---|---|---|---|
| PDB | enabled=0 / row deleted / dev detach | plugin_system.db (sqlite3, sync API) | PluginSystemBloc._onDisable/_uninstall/_detachDevelopment/safe mode |
| JRN | journal entry seq+pluginId+kind | user_state box `plugin_tab_closures` (another DB) | PluginTabClosures.record, after PDB |
| LIVE | live tabs of each window | TabsBloc state, saved to WindowSessionStore slot | PrunePluginTabs (journal listener, sync notify) |
| HIST | Ctrl+Shift+T history per window | TabsBloc._recentlyClosedTabs (memory) | pruned in _onPrunePluginTabs |
| WS | saved workspaces (+ pinned active) | user_state list, watermark Workspace.pluginClosureSeq | WorkspaceRepository.applyClosures on load/mutate |
| WSN | sessions of CLOSED windows | ViewWindowOpener._closed (memory) + kept slots in WindowSessionStore | **nobody prunes** |
| DRAG | a tab in flight between windows | InProcessTabDrops payload, in no bloc | **nobody prunes** |
| BKP | restore/import of workspaces, open tabs, plugins | BackupService._restoreWorkspaces (stampRestored first), _restoreOpenTabs (importRaw), _restorePlugins (insertOrUpdatePlugin, enabled=0) | backup |
| APR | what the user approved | dialog snapshot in pluginTabsToClose (live tabs all windows, unsaved msgs, saved WS) | plugin_actions.dart, read ONCE before the dialog |

All windows are views of ONE engine/isolate (lib/core/windowing/multiview; InProcessTabDrops._targets gives
synchronous access to every window's openTabs). So "same synchronous step" across windows is real.

## Interleavings (pair -> who wins in v3 -> required)

1. APR vs new unsaved edit in window B while the dialog is open in A -> commit wins, edit lost (blocker 1, true).
   Required: DisablePluginRequested / RemovePlugins carry `approved` = {tab identity -> unsaved message or null}.
   Immediately before PDB commit, synchronously re-read live tabs + unsaved of all windows; any tab or unsaved
   message not in `approved` -> no commit, show a new warning. And in _onPrunePluginTabs: a tab whose current
   unsaved message differs from the approved one is NOT closed (keeps "plugin is disabled", closes with its own warning).
2. PDB ok, JRN write fails -> choice stored, closing lost (blocker 2, true; v3 only logs).
   Required: table `plugin_tab_closure(seq INTEGER PRIMARY KEY AUTOINCREMENT, plugin_id, kind, created_at)` in
   plugin_system_database.dart, inserted in the SAME transaction as enabled=0 / delete / enabled=1
   (use _enqueueTransaction). Then PluginTabClosures reads that table (sync API -> can be read inside any sync step).
   Migration: CREATE TABLE IF NOT EXISTS in the schema-version step; an older app ignores the table (its disables
   write no row -> tabs keep the disabled message = old behaviour, acceptable). AUTOINCREMENT keeps seq monotonic
   even after trimming old rows. Backup restores plugins by row (insertOrUpdatePlugin), not by file copy, so the
   journal survives a restore and watermarks stay valid. Unreadable DB: the disable itself fails -> nothing changes.
   Two processes on one DB: other process learns via its own reload (PluginRegistryRepository inventory signal is
   in-process only) -> OPEN: poll on focus or file-watch; v3 had user_state remoteChanges for this.
   Drop the old user_state box: one-time read of `plugin_tab_closures` to seed max seq (or start seq above the
   max watermark found in workspaces), then stop writing it.
3. BKP stampRestored (async read) vs disable committed before the write -> restored WS pruned without approval
   (blocker 3, true). Required: stamp inside the write callback (writeStoredWorkspaces/_list.mutate and
   replaceWorkspaces/overwrite) with the journal max seq read synchronously there (possible once JRN is in the
   sync sqlite3 DB). Same for the merge-import path (counts != null) which today does loadWorkspaces + mutate.
4. **NEW (path 4): WSN.** Disable, then "restore last closed window" (ViewWindowOpener.restoreLastClosedWindow) or
   next launch restoring a closed window's kept slot -> its plugin tabs return (as "plugin is disabled"). v3 prunes
   HIST (Ctrl+Shift+T) but not closed windows. The approval dialog also does not count them.
   Required: same watermark as workspaces on WindowSession (or prune _closed + kept slots in the journal listener),
   and count them in pluginTabsToClose. Test: close window B with a plugin tab, disable in A, restore B -> no tab.
5. **NEW (path 5): DRAG.** A tab torn out / dragged to another window while the disable commits: not in APR
   (openTabsOfOtherWindows misses the payload), and the target's AddTab is queued after the prune, so
   closureGeneration does not catch it -> tab survives. Required: InProcessTabDrops exposes in-flight payloads to
   pluginTabsToClose, and the target checks the journal seq captured when the drag STARTED.
6. APR vs restore adding workspaces between dialog and commit -> after fix 3 the restored WS get seq <= commit seq
   only if written before the commit; if written after the approval but before the commit they are pruned without
   approval. OPEN: either the commit re-check (1) also re-reads saved WS synchronously (needs WS in a sync DB) or
   the entry carries the approval time and WS written after it are not pruned (watermark = max(seq at write)).
7. Covered by v3, keep: LIVE vs AddTab queued before prune (closureGeneration); quick disable->enable (enable
   entries + LoadPlugins); safe-mode choices recorded; bulk removal of #8157 goes through _uninstall -> onRemoved
   -> record (check that with fix 2 the row is inside the uninstall transaction, not in onRemoved after it).

## Tests to write first (each must fail on 32641b219; Completer in the store to pause exactly there)
- window B starts an edit (unsaved message) while A's dialog is open -> no commit, new warning.
- JRN insert throws inside the transaction -> enabled stays 1 (rollback), tabs untouched.
- restore pauses after journal read / before write; disable commits; restored WS keep their plugin tabs.
- closed window restored after disable -> no plugin tab (path 4).
- drag in flight during disable -> tab closed in target (path 5).
- bulk removal of 2 plugins under one approval, in each scenario above.

## Size
v3 = ~1,200 lib lines. Fix 2 removes the user_state journal plumbing (refresh/_apply/_origins/readStoredEntries,
_storedClosures in WorkspaceRepository) -> expected net reduction; fixes 1, 4, 5 add code. If the full change grows
past v3, say so in VERDICT with the parts.

## Progress 30.12 23:45Z (worker 99-U7) — wip/fix-close7883e-r2
- Rebased on upstream/dev 87075345d (clean). Pushed under a new name (no force push).
- Fix 2: was done by 99-U8. Three tests of it were broken (they used PluginTabClosures.memory(), which the DB-written journal no longer feeds): permission_revoke (now asserts the repository got recordTabClosure), uninstall_race (real DB journal; setUp clears the table and calls ensureLoaded, as the app's PluginTabClosureWatcher does at start — without it the first refresh sets baselineSeq past the removal and the other window never reloads).
- Fix 3 (7bfec478f): stamp of restored workspaces taken inside the write step. PluginTabClosures.readLatestSeqSync() (sync read of plugin_tab_closure, falls back to latestSeq); WorkspaceRepository.replaceWorkspaces stamps right at the overwrite; new addRestoredWorkspaces (merge import) stamps inside the mutate callback; stampRestored removed. Test: merge import with the write paused + disable in between keeps the plugin tab (fails when the stamp is taken before, as in v3). Remaining window: a disable committed between the stamp and the actual sqlite commit of user_state (async worker) — same as item 6, still OPEN.
- Fix 1 (b47c31d45): PluginUnsavedChangesRegistry.markShownForClosing / mayCloseForPluginClosure (instance -> message shown). openPluginTabsNote marks what it shows; hasUnshownPluginEdits (sync, all windows) right before bloc.add in all four confirm paths (toggle/tools panel via _confirmClosingPluginTabs loop, detach, delete dialog, duplicates dialog) -> the warning is shown again. TabsBloc._onPrunePluginTabs keeps a pane whose edit was not shown (or whose message changed): it stays with "plugin is disabled" and closes with its own warning. Paths that disable without any dialog (safe mode, plugin request, permission revoke) now KEEP tabs that have unsaved edits instead of closing them silently.
  Not done in fix 1: the event does not carry the approval; the bloc itself does not re-check before the DB commit (only the UI right before add). The prune safety net covers the gap.

## Still open
- Fix 4 (closed windows, path 4). Design: when a window closes, store PluginTabClosures.instance.latestSeq with its session (WindowSession JSON for the closed list: add 'closureSeq'; kept slots = DB row -> needs a column, or keep the seq in the _ClosedWindow entry + saved list). On restore (_restoreClosedView / _openSession / next-launch restore), pass the seq to the new window: its PluginTabClosureWatcher baseline = that seq instead of latestSeq, so _onChanged prunes the entries after it at once. Also count closed-window tabs in pluginTabsToClose (or accept: closing them is what the user approved for "all tabs of the plugin").
- Fix 5 (drag in flight, path 5): InProcessTabDrops payload; expose in-flight tabs to _livePluginTabs and let the target window check the journal seq captured at drag start.
- Final: split into clean commits on fix/close-disabled-plugin-tabs-7883-v5 (test first per fix), delete this file, BODY with the commit-point table.
- Suite on b47c31d45 (test/plugins test/tools test/workspaces test/tabs backup_service_test tools_management_panel_test, -j 1): 6,207 pass, 18 skip, 3 fail: plugin_tabs_partial_list_test x2 (WIP fix-2 breakage, same cause; fixed in b2032b4c5, file now 5/5) and plugin_bridge_adapter_test "כשל באמצע הכתיבה" (fails on dev 87075345d too: running as root).
