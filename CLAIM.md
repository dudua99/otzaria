claim: split37
time: 2027-01-01T00:53:10Z
worker: 00-A
plan: split long files after split36 per notes/dec31.md (split31d, split32, split* rows). Branch refactor/split37.
instructions: WORKER.md + FIX.md + notes/dec31.md
heartbeat: 2027-01-01T00:56:05Z
done so far:
- candidates (no open PR of 77, no unmerged branch of ours since 27.12 except old-base fix/maharsha-tosafot-base-8393): app_popup_menu.dart (BL only in _AnchoredSearchMenuContentState.build -> stays), plugin_webview_host.dart (one mixin), adaptive_side_pane.dart; fluent_icon_resolver.dart is GENERATED -> skip
- plan app_popup_menu: part anchored_app_menu.dart (showAnchoredAppMenu.._DirectionalMenuEntryState, uses private _pushAnchoredMenu), real file app_menu_items.dart (buildAppMenuRowContent, buildAppPopupMenuItem, buildAppCustomPopupMenuItem, AppMenuRowEntry, buildAppSubmenuItemStyle, buildAppSubmenuPopupMenuItem, _SubmenuItemWidget) exported
next: do the moves on refactor/split37 from upstream/dev ca66bd5a2, push wip/fix-split37
heartbeat: 2027-01-01T01:01:03Z
- wip/fix-split37 @ dfedccc3c8: 2 move commits on upstream/dev ca66bd5a2 (app_menu_items.dart real file 234, anchored_app_menu.dart part 500; app_popup_menu 1545->829). split_check OK, ui_lint 0 new, baseline unchanged, ref counts equal.
- plugin_webview_host (one mixin) and adaptive_side_pane (one widget) = one subject -> leave; fluent_icon_resolver generated -> leave.
next: flutter analyze, full tests branch vs dev (shards), app start under Xvfb, BODY/VERDICT/TABLE
heartbeat: 2027-01-01T01:07:50Z
- flutter analyze whole project: clean. merge-tree vs 77 open PRs + 54 our branches: 0 new conflicts.
- fork CI dispatched: branch run 53066170223 (refactor/split37 dfedccc3c), dev run 53066172750 (tmp/split36-dev fast-forwarded to ca66bd5a2)
- local: 47 related test files running branch then ../base (logs /tmp/test_*.log); WPE SDK set up in /opt/wpe-sdk for the app start proof
next: collect CI + local counts, flutter build linux --debug + Xvfb start 70s, BODY/VERDICT/TABLE
heartbeat: 2027-01-01T01:19:28Z
- local 47 related test files: dev +942 ~3, branch +942 ~3. flutter build linux --debug OK, app ran 70s under Xvfb (he_IL), 0 FLUTTER ERROR.
- drafts in container only: BODY/TABLE (waiting for CI runs 53066170223 / 53066172750)
next: CI results -> push prbody/split37-fix
done: prbody/split37-fix dbb598b (branch refactor/split37 @ dfedccc3c8) 2027-01-01T01:26:55Z
