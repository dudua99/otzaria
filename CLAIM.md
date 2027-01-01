claim: qa-fix7883 (2027-01-01T14:59:14Z) worker 00-G
instructions: WORKER.md + QA.md + notes/jan01.md section fix7883 + prbody/fix7883-fix + prbody/plan7883-fix
wip: wip/qa-fix7883 (not yet)
done so far: -
next: setup, read fix/plan bodies and the branch diff
progress 2027-01-01T15:06:03Z: Flutter 3.50.1 + libgtk-3-dev ready; branch head ac4578ae8 read.
finding 1 (code read): backup restore writes plugins back with enabled=0 and a new updated_at (backup_service.dart _restorePlugins), notifyInventoryChanged -> live window reload Loaded->Loaded -> newlyDisabledPluginIds sees true->false -> live plugin tabs close WITHOUT warning (finding 9 again; test '#6 #9' only checks null/Initial/Loading as previous). Fix idea: require previous.isSameInstallation(current) in newlyDisabledPluginIds.
next: test that fails, fix on fix/disabled-plugin-tabs-7883-v6, then base failure proof, related suites, analyze/format, merge-tree.
progress 2027-01-01T15:11:51Z: pushed ca8f33dbc (tests #9 restore) + 5bb1c2004 (fix: newlyDisabledPluginIds requires isSameInstallation) to fix/disabled-plugin-tabs-7883-v6 and wip/qa-fix7883. 23/23 new tests pass; without the fix the 2 restore tests fail.
running: related suites branch vs base (b62ba3cdd) in /home/user/otzaria and /home/user/base: flutter test -j 1 test/plugins test/tabs test/tools test/settings/panels test/navigation
next: compare counts, analyze/format/ui_lint, merge-tree with open PRs, write prbody/fix7883-qa
progress 2027-01-01T15:20:33Z: analyze (14 files) clean, dart format clean, ui_lint --check ok; merge-tree: dev clean, no new conflict with the 83 PRs that have refs/pull/N/merge. Second window with real DB (two blocs): B marks the disable, quick enable afterwards marks nothing. Draft body in progress.
still running: suites (logs /tmp/w/suite_*.log in this container only; rerun: flutter test -j 1 test/plugins test/tabs test/tools test/settings/panels test/navigation on branch 5bb1c2004 and base b62ba3cdd)
next: counts -> prbody/fix7883-qa (VERDICT READY if suites equal)
heartbeat: 2027-01-01T15:26:55Z (loop, related suites)
heartbeat: 2027-01-01T15:41:58Z (loop, related suites)
done: prbody/fix7883-qa 00819f5a0 (READY; branch fix/disabled-plugin-tabs-7883-v6 @ 5bb1c2004) 2027-01-01T15:56:48Z
