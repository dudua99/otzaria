DONE

# 7664 — real-app shots: page-shape settings panel, default width vs narrow

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores; Flutter 3.50.1; rustc 1.97.0 (2d8144b78 2026-07-07); WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5 WITH_SIMD=OFF); Xvfb :99 3000x2000 + openbox; LANG=he_IL.UTF-8; GDK_SCALE=2 (window 1280x800, view 2560x1600, dpr=2.0); RUST_BACKTRACE unset; font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
Library: SeforimLibrary v41-20261126162443 (DB + search index, sha256 verified).
BEFORE = upstream/dev e0293da15. AFTER = e0293da15 + cherry-picked e08fec056 (test) + 7762ca36e (fix) = local f9f66da1a (never pushed). Same build dir, library and window size.
Book: בראשית in page-shape view (showPageShapeView: true), panel 'הגדרות תצוגת טורים' opened with its toolbar button; default pane 350 (content 318); narrow = pane dragged by its ResizableDragHandle to 252 (content 220).

## Pixel compare
```
1_default_light differing pixels (full window): 29
2_narrow_light differing pixels (full window): 165303
3_narrow_dark differing pixels (full window): 189147
1_default_light: the 29 pixels are a 7x692 px strip at x=2390 (logical 1195 = the pane's outer edge, scrollbar), panel content identical; all logged rects identical.
```

## PNGs (qa-shots/7664-real @ f20f4f4d8951)
```
after_1_default_light.png 2560x1600
after_2_narrow_light.png 2560x1600
after_3_narrow_dark.png 2560x1600
before_1_default_light.png 2560x1600
before_2_narrow_light.png 2560x1600
before_3_narrow_dark.png 2560x1600
crop_after_1_default_light.png 796x1436
crop_after_2_narrow_light.png 601x1436
crop_after_3_narrow_dark.png 601x1436
crop_before_1_default_light.png 796x1436
crop_before_2_narrow_light.png 601x1436
crop_before_3_narrow_dark.png 601x1436
panel_before_left_after_right_1_default_light.png 1640x1436
panel_before_left_after_right_2_narrow_light.png 1250x1436
panel_before_left_after_right_3_narrow_dark.png 1250x1436
```

## [SHOTS] log — before
```
[SHOTS] phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 GDK_SCALE=2 platformLocale=he settingsLanguage=he dark=false
[SHOTS] book=בראשית pageShape=true fixed=false
[SHOTS] settings buttons=1
[SHOTS] default pane w=350.0
[SHOTS] pre-shot 1_default_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] 1_default_light panel(PageShapeSettingsPanel)=L861.0 T203.0 R1179.0 B1218.5 w=318.0 h=1015.5
[SHOTS] 1_default_light paneShell=L845.0 T106.0 R1195.0 B783.0 w=350.0
[SHOTS] 1_default_light "הדגש פרשנים קשורים" count=1 rects=[L957.0 T342.5 R1127.0 B366.5] visualLines=[2]
[SHOTS] 1_default_light "הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה" count=1 rects=[L957.0 T366.5 R1127.0 B404.5] visualLines=[4]
[SHOTS] 1_default_light "החל את רוחב הטקסט" count=1 rects=[L957.0 T422.0 R1127.0 B446.0] visualLines=[2]
[SHOTS] 1_default_light "ספר זה" count=2 rects=[L1094.2 T291.0 R1136.5 B311.0, L1106.1 T679.0 R1148.4 B699.0] visualLines=[2, 2]
[SHOTS] 1_default_light "שולחן עבודה זה" count=1 rects=[L984.3 T281.0 R1055.7 B321.0] visualLines=[4]
[SHOTS] 1_default_light "גלובלי" count=1 rects=[L906.4 T291.0 R942.9 B311.0] visualLines=[1]
[SHOTS] 1_default_light switches=2 rects=[L885.0 T353.5 R945.0 B393.5, L885.0 T442.5 R945.0 B482.5] switchesInsideListTile=2
[SHOTS] 1_default_light switchTiles=2
[SHOTS] ready 1_default_light window=1280x800 view=2560x1600 dpr=2.0
[SHOTS] handle rect=L963.0 T96.0 R987.0 B590.3 dist=130.02999999999997
[SHOTS] handle rect=L202.0 T96.0 R226.0 B590.3 dist=631.03
[SHOTS] handle rect=L825.0 T106.0 R849.0 B783.0 dist=8.0
[SHOTS] drag 0 pane w=350.0 delta=-100.0
[SHOTS] drag 1 pane w=260.0 delta=-10.0
[SHOTS] drag 2 pane w=253.0 delta=-3.0
[SHOTS] drag 3 pane w=252.1 delta=-2.1000000000001364
[SHOTS] drag 4 pane w=252.1 delta=-2.1000000000001364
[SHOTS] narrow pane w=252.1
[SHOTS] pre-shot 2_narrow_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] 2_narrow_light panel(PageShapeSettingsPanel)=L958.9 T240.0 R1179.0 B1475.5 w=220.1 h=1235.5
[SHOTS] 2_narrow_light paneShell=L942.9 T106.0 R1195.0 B783.0 w=252.1
[SHOTS] 2_narrow_light "הדגש פרשנים קשורים" count=1 rects=[L1054.9 T379.5 R1127.0 B403.5] visualLines=[2]
[SHOTS] 2_narrow_light "הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה" count=1 rects=[L1054.9 T403.5 R1127.0 B517.5] visualLines=[11]
[SHOTS] 2_narrow_light "החל את רוחב הטקסט" count=1 rects=[L1054.9 T535.0 R1127.0 B559.0] visualLines=[2]
[SHOTS] 2_narrow_light "ספר זה" count=2 rects=[L1112.3 T318.0 R1151.0 B358.0, L1128.0 T874.0 R1151.0 B914.0] visualLines=[3, 3]
[SHOTS] 2_narrow_light "שולחן עבודה זה" count=1 rects=[L1049.6 T318.0 R1088.3 B358.0] visualLines=[4]
[SHOTS] 2_narrow_light "גלובלי" count=1 rects=[L988.0 T328.0 R1024.5 B348.0] visualLines=[1]
[SHOTS] 2_narrow_light switches=2 rects=[L982.9 T428.5 R1042.9 B468.5, L982.9 T574.5 R1042.9 B614.5] switchesInsideListTile=2
[SHOTS] 2_narrow_light switchTiles=2
[SHOTS] ready 2_narrow_light window=1280x800 view=2560x1600 dpr=2.0
[SHOTS] dark=true
[SHOTS] pre-shot 3_narrow_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] 3_narrow_dark panel(PageShapeSettingsPanel)=L958.9 T240.0 R1179.0 B1475.5 w=220.1 h=1235.5
[SHOTS] 3_narrow_dark paneShell=L942.9 T106.0 R1195.0 B783.0 w=252.1
[SHOTS] 3_narrow_dark "הדגש פרשנים קשורים" count=1 rects=[L1054.9 T379.5 R1127.0 B403.5] visualLines=[2]
[SHOTS] 3_narrow_dark "הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה" count=1 rects=[L1054.9 T403.5 R1127.0 B517.5] visualLines=[11]
[SHOTS] 3_narrow_dark "החל את רוחב הטקסט" count=1 rects=[L1054.9 T535.0 R1127.0 B559.0] visualLines=[2]
[SHOTS] 3_narrow_dark "ספר זה" count=2 rects=[L1112.3 T318.0 R1151.0 B358.0, L1128.0 T874.0 R1151.0 B914.0] visualLines=[3, 3]
[SHOTS] 3_narrow_dark "שולחן עבודה זה" count=1 rects=[L1049.6 T318.0 R1088.3 B358.0] visualLines=[4]
[SHOTS] 3_narrow_dark "גלובלי" count=1 rects=[L988.0 T328.0 R1024.5 B348.0] visualLines=[1]
[SHOTS] 3_narrow_dark switches=2 rects=[L982.9 T428.5 R1042.9 B468.5, L982.9 T574.5 R1042.9 B614.5] switchesInsideListTile=2
[SHOTS] 3_narrow_dark switchTiles=2
[SHOTS] ready 3_narrow_dark window=1280x800 view=2560x1600 dpr=2.0
[SHOTS] finished
13:04:16 watching /tmp/shots_before
13:09:08 captured 1_default_light wid=8388611 size=2560x1600
13:09:44 captured 2_narrow_light wid=8388611 size=2560x1600
13:09:52 captured 3_narrow_dark wid=8388611 size=2560x1600
13:09:52 finished
```
## [SHOTS] log — after
```
[SHOTS] phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 GDK_SCALE=2 platformLocale=he settingsLanguage=he dark=false
[SHOTS] book=בראשית pageShape=true fixed=false
[SHOTS] settings buttons=1
[SHOTS] default pane w=350.0
[SHOTS] pre-shot 1_default_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] 1_default_light panel(PageShapeSettingsPanel)=L861.0 T203.0 R1179.0 B1218.5 w=318.0 h=1015.5
[SHOTS] 1_default_light paneShell=L845.0 T106.0 R1195.0 B783.0 w=350.0
[SHOTS] 1_default_light "הדגש פרשנים קשורים" count=1 rects=[L957.0 T342.5 R1127.0 B366.5] visualLines=[2]
[SHOTS] 1_default_light "הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה" count=1 rects=[L957.0 T366.5 R1127.0 B404.5] visualLines=[4]
[SHOTS] 1_default_light "החל את רוחב הטקסט" count=1 rects=[L957.0 T422.0 R1127.0 B446.0] visualLines=[2]
[SHOTS] 1_default_light "ספר זה" count=2 rects=[L1094.2 T291.0 R1136.5 B311.0, L1106.1 T679.0 R1148.4 B699.0] visualLines=[2, 2]
[SHOTS] 1_default_light "שולחן עבודה זה" count=1 rects=[L984.3 T281.0 R1055.7 B321.0] visualLines=[4]
[SHOTS] 1_default_light "גלובלי" count=1 rects=[L906.4 T291.0 R942.9 B311.0] visualLines=[1]
[SHOTS] 1_default_light switches=2 rects=[L885.0 T353.5 R945.0 B393.5, L885.0 T442.5 R945.0 B482.5] switchesInsideListTile=2
[SHOTS] 1_default_light switchTiles=2
[SHOTS] ready 1_default_light window=1280x800 view=2560x1600 dpr=2.0
[SHOTS] handle rect=L963.0 T96.0 R987.0 B590.3 dist=130.02999999999997
[SHOTS] handle rect=L202.0 T96.0 R226.0 B590.3 dist=631.03
[SHOTS] handle rect=L825.0 T106.0 R849.0 B783.0 dist=8.0
[SHOTS] drag 0 pane w=350.0 delta=-100.0
[SHOTS] drag 1 pane w=260.0 delta=-10.0
[SHOTS] drag 2 pane w=253.0 delta=-3.0
[SHOTS] drag 3 pane w=252.1 delta=-2.1000000000001364
[SHOTS] drag 4 pane w=252.1 delta=-2.1000000000001364
[SHOTS] narrow pane w=252.1
[SHOTS] pre-shot 2_narrow_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] 2_narrow_light panel(PageShapeSettingsPanel)=L958.9 T240.0 R1179.0 B1615.5 w=220.1 h=1375.5
[SHOTS] 2_narrow_light paneShell=L942.9 T106.0 R1195.0 B783.0 w=252.1
[SHOTS] 2_narrow_light "הדגש פרשנים קשורים" count=1 rects=[L974.9 T447.5 R1123.0 B470.5] visualLines=[2]
[SHOTS] 2_narrow_light "הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה" count=1 rects=[L974.9 T474.5 R1123.0 B512.5] visualLines=[4]
[SHOTS] 2_narrow_light "החל את רוחב הטקסט" count=1 rects=[L974.9 T590.0 R1123.0 B613.0] visualLines=[2]
[SHOTS] 2_narrow_light "ספר זה" count=2 rects=[L1094.8 T352.0 R1137.1 B372.0, L1094.8 T984.0 R1137.1 B1004.0] visualLines=[2, 2]
[SHOTS] 2_narrow_light "שולחן עבודה זה" count=1 rects=[L986.9 T342.0 R1056.9 B382.0] visualLines=[4]
[SHOTS] 2_narrow_light "גלובלי" count=1 rects=[L1050.7 T396.0 R1087.2 B416.0] visualLines=[1]
[SHOTS] 2_narrow_light switches=2 rects=[L1103.0 T524.5 R1163.0 B564.5, L1103.0 T686.0 R1163.0 B726.0] switchesInsideListTile=0
[SHOTS] 2_narrow_light switchTiles=2
[SHOTS] ready 2_narrow_light window=1280x800 view=2560x1600 dpr=2.0
[SHOTS] dark=true
[SHOTS] pre-shot 3_narrow_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] 3_narrow_dark panel(PageShapeSettingsPanel)=L958.9 T240.0 R1179.0 B1615.5 w=220.1 h=1375.5
[SHOTS] 3_narrow_dark paneShell=L942.9 T106.0 R1195.0 B783.0 w=252.1
[SHOTS] 3_narrow_dark "הדגש פרשנים קשורים" count=1 rects=[L974.9 T447.5 R1123.0 B470.5] visualLines=[2]
[SHOTS] 3_narrow_dark "הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה" count=1 rects=[L974.9 T474.5 R1123.0 B512.5] visualLines=[4]
[SHOTS] 3_narrow_dark "החל את רוחב הטקסט" count=1 rects=[L974.9 T590.0 R1123.0 B613.0] visualLines=[2]
[SHOTS] 3_narrow_dark "ספר זה" count=2 rects=[L1094.8 T352.0 R1137.1 B372.0, L1094.8 T984.0 R1137.1 B1004.0] visualLines=[2, 2]
[SHOTS] 3_narrow_dark "שולחן עבודה זה" count=1 rects=[L986.9 T342.0 R1056.9 B382.0] visualLines=[4]
[SHOTS] 3_narrow_dark "גלובלי" count=1 rects=[L1050.7 T396.0 R1087.2 B416.0] visualLines=[1]
[SHOTS] 3_narrow_dark switches=2 rects=[L1103.0 T524.5 R1163.0 B564.5, L1103.0 T686.0 R1163.0 B726.0] switchesInsideListTile=0
[SHOTS] 3_narrow_dark switchTiles=2
[SHOTS] ready 3_narrow_dark window=1280x800 view=2560x1600 dpr=2.0
[SHOTS] finished
13:10:14 watching /tmp/shots_after
13:12:29 captured 1_default_light wid=8388611 size=2560x1600
13:13:02 captured 2_narrow_light wid=8388611 size=2560x1600
13:13:09 captured 3_narrow_dark wid=8388611 size=2560x1600
13:13:10 finished
```

Not as planned: nothing; first run clean (index present, no toasts). The visualLines metric counts distinct glyph-box tops and is approximate; use the rect heights.

## Test file (integration_test/shots_7664_test.dart, local only)
```dart
// Local-only helper for the #7664 screenshots (never committed).
// Run: flutter test integration_test/shots_7664_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_settings_panel.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && snacks == 0 && dialogs == 0;
}

String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

final _panel = find.byType(PageShapeSettingsPanel);

Rect _panelRect() => _rectOf(_panel.evaluate().single)!;

/// The overlay shell: the closest Material ancestor wider than the content.
Rect _paneRect() {
  final p = _panelRect();
  for (final m
      in find.ancestor(of: _panel, matching: find.byType(Material)).evaluate()) {
    final r = _rectOf(m);
    if (r != null && r.width > p.width + 4 && r.width < p.width + 80) return r;
  }
  return p;
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

void _logPanel(String name) {
  final p = _panelRect();
  final pane = _paneRect();
  _note('$name panel(PageShapeSettingsPanel)=${_r(p)} w=${p.width.toStringAsFixed(1)} h=${p.height.toStringAsFixed(1)}');
  _note('$name paneShell=${_r(pane)} w=${pane.width.toStringAsFixed(1)}');
  for (final t in [
    'הדגש פרשנים קשורים',
    'הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה',
    'החל את רוחב הטקסט',
    'ספר זה',
    'שולחן עבודה זה',
    'גלובלי',
  ]) {
    final f = find.descendant(of: _panel, matching: find.text(t));
    final rects = f.evaluate().map(_rectOf).whereType<Rect>().map(_r).toList();
    final lines = [
      for (final e in f.evaluate())
        if (e.renderObject is RenderParagraph)
          (e.renderObject! as RenderParagraph)
              .getBoxesForSelection(
                TextSelection(baseOffset: 0, extentOffset: t.length),
              )
              .map((b) => b.top.round())
              .toSet()
              .length,
    ];
    _note('$name "$t" count=${f.evaluate().length} rects=$rects visualLines=$lines');
  }
  final switches = find.descendant(of: _panel, matching: find.byType(Switch));
  final inRow = find.ancestor(of: switches, matching: find.byType(ListTile));
  _note('$name switches=${switches.evaluate().length} rects=${switches.evaluate().map(_rectOf).whereType<Rect>().map(_r).toList()} switchesInsideListTile=${inRow.evaluate().length}');
  _note('$name switchTiles=${find.descendant(of: _panel, matching: find.byType(SettingsSwitchTile)).evaluate().length}');
  File('$_dir/rect_$name.txt').writeAsStringSync(
    '${pane.left} ${pane.top} ${pane.right} ${pane.bottom} ${p.left} ${p.top} ${p.right} ${p.bottom}\n',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 2));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _note('WARNING: UI not clean before shot $name (continuing)');
  _logPanel(name);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Future<void> _resizeTo(WidgetTester tester, double target) async {
  final p0 = _paneRect();
  Element? handle;
  double best = 1e9;
  for (final h in find.byType(ResizableDragHandle).evaluate()) {
    final r = _rectOf(h);
    if (r == null || r.width == 0) continue;
    final d = [
      (r.center.dx - p0.left).abs(),
      (r.center.dx - p0.right).abs(),
    ].reduce((a, b) => a < b ? a : b);
    _note('handle rect=${_r(r)} dist=$d');
    if (d < best) {
      best = d;
      handle = h;
    }
  }
  if (handle == null || best > 40) _abort('no resize handle near the panel', 10);
  for (var i = 0; i < 5; i++) {
    final pane = _paneRect();
    final hr = _rectOf(handle)!;
    // the handle is on the inner edge; moving it away from the pane widens it
    final outward = hr.center.dx < pane.center.dx ? -1.0 : 1.0;
    final delta = target - pane.width;
    _note('drag $i pane w=${pane.width.toStringAsFixed(1)} delta=$delta');
    if (delta.abs() < 0.5) break;
    final dg = await tester.startGesture(hr.center, kind: PointerDeviceKind.mouse);
    await _pumpFor(tester, const Duration(milliseconds: 300));
    for (var s = 1; s <= 10; s++) {
      await dg.moveBy(Offset(outward * delta / 10, 0));
      await tester.pump(const Duration(milliseconds: 50));
    }
    await dg.up();
    await _pumpFor(tester, const Duration(seconds: 1));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape settings narrow (#7664) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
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
    _note('phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} GDK_SCALE=${Platform.environment['GDK_SCALE']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    final tab = TextBookTab(
      book: book,
      index: 0,
      commentators: const [],
      showPageShapeView: true,
    );
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(
      tester,
      () => tab.bloc.state is TextBookLoaded,
      timeout: const Duration(seconds: 90),
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    final st = tab.bloc.state as TextBookLoaded;
    _note('book=${book.title} pageShape=${st.showPageShapeView} fixed=${st.showFixedPageView}');
    final settingsBtn = find.byTooltip('הגדרות תצוגת טורים');
    await _waitUntil(
      tester,
      () => settingsBtn.evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    _note('settings buttons=${settingsBtn.evaluate().length}');
    await tester.tap(settingsBtn.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    await _waitUntil(
      tester,
      () => _panel.evaluate().isNotEmpty && _panelRect().width > 100,
      timeout: const Duration(seconds: 30),
    );
    final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await g.addPointer(location: const Offset(900, 700));
    await g.moveTo(const Offset(900, 700));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('default pane w=${_paneRect().width.toStringAsFixed(1)}');
    await _shot(tester, '1_default_light');

    await _resizeTo(tester, 250);
    await g.moveTo(const Offset(900, 700));
    _note('narrow pane w=${_paneRect().width.toStringAsFixed(1)}');
    await _shot(tester, '2_narrow_light');
    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('dark=${settings.state.isDarkMode}');
    await _shot(tester, '3_narrow_dark');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
```
