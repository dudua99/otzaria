DONE

# 6965s — real-app shots for 6965fq (plugin link to a blocked site), Linux

- Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 (+ lunar libs, libjpeg62 per SHOTS.md), Xvfb 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1280x800 DPR 1; library v41-20261126162443
- BEFORE upstream/dev 46dd7454f46c2e1db107a53734b96e4177ead349
- AFTER 1f88034e549c51dda5b2f604c49303846b7afe95 = clean cherry-pick of a96fe1253^..e056f27ac (branch head e056f27ac, i.e. 1a532ce399 + Y-PLONI wording commit) onto that dev; local only
- Test plugin: local dev plugin `local.shots.blocked-link` (files test_plugin_manifest.json / test_plugin_index.html on the shots branch): network.enabled=false, allowlist=[], no permissions; page has <a href="https://github.com/Otzaria/otzaria">. Installed via LoadDevelopmentPluginRequested + ConfirmDevPluginInstall(granted {}).
- Click = real pointer tap (tester.tapAt) at the link centre: webview rect 0,40,1205x760, link client centre 942.6,116.8 → tap 943,157. A scripted el.click() was also tried afterwards (logged as jsclick_*).

## What Linux shows (the Windows-only main-frame 403 path is NOT reached on Linux)
- BEFORE: navigation cancelled silently. Tab URL stays otzaria-plugin-isolated://…/index.html, page text unchanged, no message anywhere (blockedMessageTexts=[] after tap and after js click, light and dark).
- AFTER: navigation cancelled the same way (URL/page unchanged — no Otzaria message PAGE on Linux, that is the WebView2 403 path), and the UiSnack toast appears: "התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה." at 406,676 468x52, light and dark.
- Pixel check: before vs after plugin page = 0 px different; before vs after clicked = 33976 (light) / 33980 (dark) px, of which 33956/33954 inside the toast crop (700x120+290+642) — the toast is the only change.
- So the Windows message page with "חזרה" (and its dark theme) still needs the Windows check listed in BODY of 6965fq (REAL SHOTS NEEDED comment).

## Shots (raw, by commit sha)
- before_plugin_light: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/before_plugin_light.png
- after_plugin_light: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/after_plugin_light.png
- before_clicked_light: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/before_clicked_light.png
- after_clicked_light: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/after_clicked_light.png
- before_clicked_dark: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/before_clicked_dark.png
- after_clicked_dark: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/after_clicked_dark.png
- before_plugin_dark: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/before_plugin_dark.png
- after_plugin_dark: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/after_plugin_dark.png
- toast_before_after_light: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/toast_before_after_light.png
- toast_before_after_dark: https://raw.githubusercontent.com/dudua99/otzaria/80f448b607002c3ee68b0263986aa5d286d97260/toast_before_after_dark.png
  (crop_before_/crop_after_clicked_{light,dark}.png are the two halves of toast_before_after_*; top = before, bottom = after)

## One line per shot
- before_plugin_{light,dark} / after_plugin_{light,dark}: plugin tab open (עיון*), page 'דף התוסף' + link, no message; identical before/after.
- before_clicked_light / before_clicked_dark: ~5 s after the tap (same timing in both runs), same page, URL unchanged, no message.
- after_clicked_light / after_clicked_dark: ~5 s after the tap, same page, URL unchanged, toast 'התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.' (406,676 468x52).

## before log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
plugin installed: true
pluginTabPages=1
plugin_light: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
plugin_light: snackbarTexts=[]
plugin_light: blockedMessageTexts=[]
plugin_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready plugin_light window=1280x800
inAppWebViews=1
webview rect=0,40,1205x760 link center(client)={x: 942.5703125, y: 116.796875} tapAt=943,157
tapped link (pointer)
tapped_light_1s: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
tapped_light_1s: snackbarTexts=[]
tapped_light_1s: blockedMessageTexts=[]
clicked_light: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
clicked_light: snackbarTexts=[]
clicked_light: blockedMessageTexts=[]
clicked_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready clicked_light window=1280x800
js click on link
jsclick_light: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
jsclick_light: snackbarTexts=[]
jsclick_light: blockedMessageTexts=[]
pluginTabPages=1
plugin_dark: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
plugin_dark: snackbarTexts=[]
plugin_dark: blockedMessageTexts=[]
plugin_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready plugin_dark window=1280x800
inAppWebViews=1
webview rect=0,40,1205x760 link center(client)={x: 942.5703125, y: 116.796875} tapAt=943,157
tapped link (pointer)
tapped_dark_1s: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
tapped_dark_1s: snackbarTexts=[]
tapped_dark_1s: blockedMessageTexts=[]
clicked_dark: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
clicked_dark: snackbarTexts=[]
clicked_dark: blockedMessageTexts=[]
clicked_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready clicked_dark window=1280x800
js click on link
jsclick_dark: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
jsclick_dark: snackbarTexts=[]
jsclick_dark: blockedMessageTexts=[]
finished
17:26:31 watching /tmp/s65b
17:27:18 captured plugin_light wid=8388611 size=1280x800
17:27:23 captured clicked_light wid=8388611 size=1280x800
17:27:51 captured plugin_dark wid=8388611 size=1280x800
17:27:57 captured clicked_dark wid=8388611 size=1280x800
17:28:14 finished
```
## after log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
plugin installed: true
pluginTabPages=1
plugin_light: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
plugin_light: snackbarTexts=[]
plugin_light: blockedMessageTexts=[]
plugin_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready plugin_light window=1280x800
inAppWebViews=1
webview rect=0,40,1205x760 link center(client)={x: 942.5703125, y: 116.796875} tapAt=943,157
tapped link (pointer)
tapped_light_1s: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
tapped_light_1s: snackbarTexts=[]
tapped_light_1s: blockedMessageTexts=[התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52, התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52]
clicked_light: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
clicked_light: snackbarTexts=[]
clicked_light: blockedMessageTexts=[התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52, התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52]
clicked_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready clicked_light window=1280x800
js click on link
jsclick_light: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
jsclick_light: snackbarTexts=[]
jsclick_light: blockedMessageTexts=[התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52, התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52]
pluginTabPages=1
plugin_dark: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
plugin_dark: snackbarTexts=[]
plugin_dark: blockedMessageTexts=[]
plugin_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready plugin_dark window=1280x800
inAppWebViews=1
webview rect=0,40,1205x760 link center(client)={x: 942.5703125, y: 116.796875} tapAt=943,157
tapped link (pointer)
tapped_dark_1s: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
tapped_dark_1s: snackbarTexts=[]
tapped_dark_1s: blockedMessageTexts=[התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52, התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52]
clicked_dark: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
clicked_dark: snackbarTexts=[]
clicked_dark: blockedMessageTexts=[התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52, התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52]
clicked_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready clicked_dark window=1280x800
js click on link
jsclick_dark: url=otzaria-plugin-isolated://id-6c6f63616c2e73686f74732e626c6f636b65642d6c696e6b/index.html page={"title":"בדיקת קישור","dir":"rtl","bg":"rgba(0, 0, 0, 0)","fg":"rgb(0, 0, 0)","links":["קישור לאתר שהתוסף לא רשאי לפתוח (github.com)"],"text":"דף התוסף\n\nקישור לאתר שהתוסף לא רשאי לפתוח (github.com)"}
jsclick_dark: snackbarTexts=[]
jsclick_dark: blockedMessageTexts=[התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52, התוסף מנסה לגשת לאתר github.com באינטרנט, והגישה חסומה.@406,676,468x52]
finished
17:24:39 watching /tmp/s65a
17:25:25 captured plugin_light wid=8388611 size=1280x800
17:25:31 captured clicked_light wid=8388611 size=1280x800
17:25:59 captured plugin_dark wid=8388611 size=1280x800
17:26:05 captured clicked_dark wid=8388611 size=1280x800
17:26:21 finished
```
## Not as planned
- 1st install attempt failed: plugin name > 14 chars ('שם התוסף חייב להכיל לכל היותר 14 תווים'); shortened to 'קישור חסום'.
- An earlier pair of runs used only a JS click and looked for SnackBar widgets (UiSnack is an Overlay), so it could not see the toast; discarded and rerun with the pointer tap and overlay text lookup (the shots here).

## Test file (shots_6965_test.dart, local only)
```dart
// Local-only helper for the #6965 real-app screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/services/plugin_runtime_dispatcher.dart';
import 'package:otzaria/plugins/services/plugin_webview_runtime.dart';
import 'package:otzaria/plugins/view/plugin_tab_page.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'dart:convert';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

String _r(Rect r) =>
    '${r.left.round()},${r.top.round()},${r.width.round()}x${r.height.round()}';

void _state(WidgetTester tester, String name) {
  final items = find.byType(NavRailItem).evaluate().toList();
  final labels = [
    for (final e in items)
      '${(e.widget as NavRailItem).label}${(e.widget as NavRailItem).isSelected ? '*' : ''}',
  ];
  Rect? union;
  for (final e in items) {
    final ro = e.renderObject;
    if (ro is RenderBox && ro.hasSize) {
      final r = ro.localToGlobal(Offset.zero) & ro.size;
      union = union == null ? r : union.expandToInclude(r);
    }
  }
  final dests = find.byType(NavigationDestination).evaluate().length;
  final indexing = find
      .byWidgetPredicate(
        (w) => w is Text && (w.data ?? '').contains('אינדוקס'),
      )
      .evaluate()
      .length;
  final progress = find.byType(ProgressIndicator).evaluate().length;
  final snack = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  final nav = tester.element(find.byType(App)).read<NavigationBloc>().state;
  final dark = Theme.of(tester.element(find.byType(NavRailItem).first)).brightness;
  _note(
    '$name: screen=${nav.currentScreen} brightness=$dark railLabels=$labels '
    'navDestinations=$dests navRect=${union == null ? 'none' : _r(union)} '
    'indexingTexts=$indexing progress=$progress snackbars=$snack dialogs=$dialogs',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}


const _pid = 'local.shots.blocked-link';
const _plugDir = String.fromEnvironment('PLUGIN_DIR');

Future<void> _page(WidgetTester tester, ToolTab tab, String name) async {
  final c = PluginRuntimeDispatcher.instance.controllerOf(
    tab.toolId,
    instanceId: tab.instanceId,
  );
  if (c == null) {
    _note('$name: no controller');
    return;
  }
  try {
    final url = await c.getUrl();
    final info = await c.evaluateJavascript(
      source:
          "JSON.stringify({title: document.title, dir: document.documentElement.dir || document.body.dir, bg: getComputedStyle(document.body).backgroundColor, fg: getComputedStyle(document.body).color, links: Array.from(document.querySelectorAll('a')).map(a => a.textContent.trim()), text: document.body.innerText.slice(0, 300)})",
    );
    _note('$name: url=$url page=$info');
  } catch (e) {
    _note('$name: page read failed $e');
  }
  final snacks = [
    for (final e in find.byType(SnackBar).evaluate())
      for (final t in find
          .descendant(of: find.byWidget(e.widget), matching: find.byType(Text))
          .evaluate())
        (t.widget as Text).data ?? '',
  ];
  _note('$name: snackbarTexts=$snacks');
  // UiSnack is an Overlay entry, not a SnackBar: find its text directly.
  final overlayTexts = [
    for (final e in find
        .byWidgetPredicate(
          (w) =>
              (w is Text && ((w.data ?? '').contains('חסומ') || (w.data ?? '').contains('התוסף מנסה'))) ||
              (w is RichText && (w.text.toPlainText().contains('חסומ') || w.text.toPlainText().contains('התוסף מנסה'))),
        )
        .evaluate())
      '${e.widget is Text ? (e.widget as Text).data : (e.widget as RichText).text.toPlainText()}'
          '@${e.renderObject is RenderBox && (e.renderObject as RenderBox).hasSize ? _r((e.renderObject as RenderBox).localToGlobal(Offset.zero) & (e.renderObject as RenderBox).size) : '?'}',
  ];
  _note('$name: blockedMessageTexts=$overlayTexts');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('plugin blocked link (#6965)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('paths lib=$libPath expected=$expected');
    if (libPath != expected) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final navBloc = ctx.read<NavigationBloc>();
    final plugins = ctx.read<PluginSystemBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    settings.add(const UpdateFollowSystemTheme(false));

    // Install the local dev plugin (no network permission) unless present.
    bool installed() {
      final s = plugins.state;
      return s is PluginSystemLoaded &&
          s.plugins.any((p) => p.pluginId == _pid);
    }
    if (!installed()) {
      plugins.add(LoadDevelopmentPluginRequested(_plugDir));
      await _waitUntil(
        tester,
        () => plugins.state is PluginSystemDevInstallRequiresPermissions,
        timeout: const Duration(seconds: 60),
      );
      final s = plugins.state as PluginSystemDevInstallRequiresPermissions;
      _note('dev install manifest=${s.manifest.id} network=${s.manifest.networkEnabled} allowlist=${s.manifest.networkAllowlist}');
      plugins.add(
        ConfirmDevPluginInstall(
          manifest: s.manifest,
          sourcePath: s.sourcePath,
          sourceType: s.sourceType,
          grantedPermissions: const {},
        ),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      for (var i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 500));
      }
      await _waitUntil(tester, installed, timeout: const Duration(seconds: 60));
    }
    _note('plugin installed: ${installed()}');

    for (final dark in [false, true]) {
      final t = dark ? 'dark' : 'light';
      settings.add(UpdateDarkMode(dark));
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = ToolTab(toolId: _pid, title: 'בדיקת קישור חסום');
      tabs.add(AddTab(tab));
      navBloc.add(const NavigateToScreen(Screen.reading));
      await _waitUntil(
        tester,
        () =>
            PluginRuntimeDispatcher.instance.controllerOf(
              tab.toolId,
              instanceId: tab.instanceId,
            ) !=
            null,
        timeout: const Duration(seconds: 90),
      );
      await _pumpFor(tester, const Duration(seconds: 6));
      _note('pluginTabPages=${find.byType(PluginTabPage, skipOffstage: false).evaluate().length}');
      await _page(tester, tab, 'plugin_$t');
      await _shot(tester, 'plugin_$t');
      final c = PluginRuntimeDispatcher.instance.controllerOf(
        tab.toolId,
        instanceId: tab.instanceId,
      )!;
      // 1) a real pointer tap on the link (the user's action).
      final wv = find.byType(InAppWebView);
      _note('inAppWebViews=${wv.evaluate().length}');
      final wvRect = tester.getRect(wv.first);
      final raw = await c.evaluateJavascript(
        source:
            "JSON.stringify((r => ({x: r.left + r.width / 2, y: r.top + r.height / 2}))(document.getElementById('gh').getBoundingClientRect()))",
      );
      final pos = jsonDecode(raw as String) as Map<String, dynamic>;
      final tap = wvRect.topLeft +
          Offset((pos['x'] as num).toDouble(), (pos['y'] as num).toDouble());
      _note('webview rect=${_r(wvRect)} link center(client)=$pos tapAt=${tap.dx.round()},${tap.dy.round()}');
      await tester.tapAt(tap);
      _note('tapped link (pointer)');
      await _pumpFor(tester, const Duration(seconds: 1));
      await _page(tester, tab, 'tapped_${t}_1s');
      await _pumpFor(tester, const Duration(seconds: 1));
      await _page(tester, tab, 'clicked_$t');
      await _shot(tester, 'clicked_$t');
      // 2) a scripted click, after the 6 s notice interval.
      await _pumpFor(tester, const Duration(seconds: 7));
      await c.evaluateJavascript(source: "document.getElementById('gh').click()");
      _note('js click on link');
      await _pumpFor(tester, const Duration(seconds: 2));
      await _page(tester, tab, 'jsclick_$t');
      await _pumpFor(tester, const Duration(seconds: 7));
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
