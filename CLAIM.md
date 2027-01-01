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
