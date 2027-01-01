claim: fix7883 (2027-01-01T14:01:29Z) worker 00-C
instructions: WORKER.md + FIX.md + notes/jan01.md section fix7883 + prbody/plan7883-fix BODY.md
wip: wip/fix-fix7883 (not yet)
done so far: -
next: read plan, base = head of #8686 b62ba3cdda (fix/bulk-uninstall-approved-8157)
heartbeat: 2027-01-01T14:07:11Z
wip: wip/fix-fix7883 d07f5f03d (implementation on top of pr-8686 b62ba3cdd; not split into test/fix commits yet)
done so far: events carry acceptedUnsaved; bloc checks registry.instancesOf before disable/uninstall/detach; RemoveTab(rememberClosed:false) for auto-close; newlyDisabledPluginIds + _loadedPlugins in main window listener; warning lib/plugins/view/plugin_tabs_close_warning.dart used by toggle, bulk disable, delete dialog, dev detach, duplicate dialog; safe mode: no warning, no close.
next: tests per finding (test/plugins/view/plugin_tabs_close_7883_test.dart + bloc test), then reorder commits test-first, related suites branch vs base
heartbeat: 2027-01-01T14:11:28Z
done so far: branch fix/disabled-plugin-tabs-7883-v6 @ ac4578ae8 (test f0e227aab, fix ac4578ae8) pushed; new tests 14+7 pass. wip/fix-fix7883 is superseded by the fix branch.
next: related suites branch vs base (pr-8686), analyze whole project, merge-tree, prbody/fix7883-fix
heartbeat: 2027-01-01T14:31:03Z suites running (branch ~7269, base ~7210 done); same single failure on both (plugin_bridge_adapter_test write-failure, root env). BODY draft /tmp/out7883 (local)
done: prbody/fix7883-fix c637a8a64 (2027-01-01T14:57:17Z); branch fix/disabled-plugin-tabs-7883-v6 @ ac4578ae8
