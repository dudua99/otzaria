DONE

# Real-app shots for QA 7966
Same env as prbody/7977-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7, he_IL, Xvfb+openbox, window 1400x900 DPR 1, v41 library + full v41 index). BEFORE = a1ec75174, AFTER = 72470e37de (branch as is). Real UI: rail "חיפוש" (label tap did not open the dialog; the rail icon 22 px above it did), query typed, submit button (search-dialog-submit), "ערוך חיפוש" (results toolbar, by tooltip), SpinBox "מרווח בין מילים" set by typing 3.
Images: qa-shots/7966-real @ c2796e1dbaaa5d3b5ac63e18950d7e251db210c5 (before_/after_1_rail_search_dialog.png 1400x900, compare_1_rail_search_dialog.png 700x280 = crop 700x140+350+190, BEFORE above AFTER). Pixel diff only bbox 414x80 at (463,222).

## BEFORE log
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
rail "חיפוש" at (1348,284 31x16)
no dialog after tapping the label; tapping the rail icon above it
dialog open=1
step1 opened: dialogs=1
step1 opened: text fields=["" label=חיפוש hint=הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים (372,208 656x48), "" hint=חפש ספר או מחבר... (736,276 300x40), "0" label=מרווח בין מילים (588,272 140x48)]
step1 opened: spinboxes=[value=0.0 label=מרווח בין מילים enabled=true]
step1 opened: dialog texts=[חיפוש בספרייה, בחר שאילתה, סוג חיפוש והיקף, מדויק, מתקדם, מקורב, חיפוש חכם, חיפוש, הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים, חפש ספר או מחבר..., מרווח בין מילים, קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר, אפשרויות נוספות, חפש]
step1: submit buttons=1
step1: after submit dialogs=0 tabs=[חיפוש: דרך ארץ קדמה לתורה]
edit buttons text=0 tooltip=1
step2 edit opened: dialogs=1
step2 edit opened: text fields=["דרך ארץ קדמה לתורה" label=חיפוש hint=הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים (372,208 656x48), "" hint=חפש ספר או מחבר... (736,276 300x40), "0" label=מרווח בין מילים (588,272 140x48)]
step2 edit opened: spinboxes=[value=0.0 label=מרווח בין מילים enabled=true]
step2 edit opened: dialog texts=[עריכת חיפוש, בחר שאילתה, סוג חיפוש והיקף, מדויק, מתקדם, מקורב, חיפוש חכם, חיפוש, הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים, חפש ספר או מחבר..., מרווח בין מילים, קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר, אפשרויות נוספות, עדכן חיפוש]
step2: submit buttons=1
step2: after submit dialogs=0 tabs=[חיפוש: קדמה לתורה]
edit buttons text=0 tooltip=1
spinboxes in dialog=1
step3 before submit: dialogs=1
step3 before submit: text fields=["דרך ארץ קדמה" label=חיפוש hint=הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים (372,208 656x48), "" hint=חפש ספר או מחבר... (736,276 300x40), "3" label=מרווח בין מילים (588,272 140x48)]
step3 before submit: spinboxes=[value=3.0 label=מרווח בין מילים enabled=true]
step3 before submit: dialog texts=[עריכת חיפוש, בחר שאילתה, סוג חיפוש והיקף, מדויק, מתקדם, מקורב, חיפוש חכם, חיפוש, הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים, חפש ספר או מחבר..., מרווח בין מילים, קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר, אפשרויות נוספות, עדכן חיפוש]
step3: submit buttons=1
step3: after submit dialogs=0 tabs=[חיפוש: דרך ארץ קדמה]
rail "חיפוש" at (1348,284 31x16)
no dialog after tapping the label; tapping the rail icon above it
dialog open=1
1_rail_search_dialog: dialogs=1
1_rail_search_dialog: text fields=["דרך ארץ קדמה לתורה" label=חיפוש hint=הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים (372,208 656x48), "" hint=חפש ספר או מחבר... (736,276 300x40), "0" label=מרווח בין מילים (588,272 140x48)]
1_rail_search_dialog: spinboxes=[value=0.0 label=מרווח בין מילים enabled=true]
1_rail_search_dialog: dialog texts=[חיפוש בספרייה, בחר שאילתה, סוג חיפוש והיקף, מדויק, מתקדם, מקורב, חיפוש חכם, חיפוש, הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים, חפש ספר או מחבר..., מרווח בין מילים, קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר, אפשרויות נוספות, חפש]
1_rail_search_dialog: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_rail_search_dialog window=1400x900
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
rail "חיפוש" at (1348,284 31x16)
no dialog after tapping the label; tapping the rail icon above it
dialog open=1
step1 opened: dialogs=1
step1 opened: text fields=["דרך ארץ קדמה לתורה" label=חיפוש hint=הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים (372,208 656x48), "" hint=חפש ספר או מחבר... (736,276 300x40), "0" label=מרווח בין מילים (588,272 140x48)]
step1 opened: spinboxes=[value=0.0 label=מרווח בין מילים enabled=true]
step1 opened: dialog texts=[חיפוש בספרייה, בחר שאילתה, סוג חיפוש והיקף, מדויק, מתקדם, מקורב, חיפוש חכם, חיפוש, הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים, חפש ספר או מחבר..., מרווח בין מילים, קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר, אפשרויות נוספות, חפש]
step1: submit buttons=1
step1: after submit dialogs=0 tabs=[חיפוש: דרך ארץ קדמה לתורה]
edit buttons text=0 tooltip=1
step2 edit opened: dialogs=1
step2 edit opened: text fields=["דרך ארץ קדמה לתורה" label=חיפוש hint=הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים (372,208 656x48), "" hint=חפש ספר או מחבר... (736,276 300x40), "0" label=מרווח בין מילים (588,272 140x48)]
step2 edit opened: spinboxes=[value=0.0 label=מרווח בין מילים enabled=true]
step2 edit opened: dialog texts=[עריכת חיפוש, בחר שאילתה, סוג חיפוש והיקף, מדויק, מתקדם, מקורב, חיפוש חכם, חיפוש, הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים, חפש ספר או מחבר..., מרווח בין מילים, קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר, אפשרויות נוספות, עדכן חיפוש]
step2: submit buttons=1
step2: after submit dialogs=0 tabs=[חיפוש: קדמה לתורה]
edit buttons text=0 tooltip=1
spinboxes in dialog=1
step3 before submit: dialogs=1
step3 before submit: text fields=["דרך ארץ קדמה" label=חיפוש hint=הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים (372,208 656x48), "" hint=חפש ספר או מחבר... (736,276 300x40), "3" label=מרווח בין מילים (588,272 140x48)]
step3 before submit: spinboxes=[value=3.0 label=מרווח בין מילים enabled=true]
step3 before submit: dialog texts=[עריכת חיפוש, בחר שאילתה, סוג חיפוש והיקף, מדויק, מתקדם, מקורב, חיפוש חכם, חיפוש, הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים, חפש ספר או מחבר..., מרווח בין מילים, קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר, אפשרויות נוספות, עדכן חיפוש]
step3: submit buttons=1
step3: after submit dialogs=0 tabs=[חיפוש: דרך ארץ קדמה]
rail "חיפוש" at (1348,284 31x16)
no dialog after tapping the label; tapping the rail icon above it
dialog open=1
1_rail_search_dialog: dialogs=1
1_rail_search_dialog: text fields=["דרך ארץ קדמה" label=חיפוש hint=הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים (372,208 656x48), "" hint=חפש ספר או מחבר... (736,276 300x40), "3" label=מרווח בין מילים (588,272 140x48)]
1_rail_search_dialog: spinboxes=[value=3.0 label=מרווח בין מילים enabled=true]
1_rail_search_dialog: dialog texts=[חיפוש בספרייה, בחר שאילתה, סוג חיפוש והיקף, מדויק, מתקדם, מקורב, חיפוש חכם, חיפוש, הקלד מילות חיפוש · לצמצום: מצה@רשי/פסחים, חפש ספר או מחבר..., מרווח בין מילים, קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר, אפשרויות נוספות, חפש]
1_rail_search_dialog: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_rail_search_dialog window=1400x900
finished
```
## watch.log
```
20:54:56 watching /tmp/shots66_before
20:56:20 captured 1_rail_search_dialog wid=8388611 size=1400x900
20:56:21 finished
20:56:49 watching /tmp/shots66_after
20:59:07 captured 1_rail_search_dialog wid=8388611 size=1400x900
20:59:07 finished
```
## Harness (integration_test/shots_7966_test.dart, local only)
```dart
// Local-only helper for the #7966 screenshots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:flutter_spinbox/flutter_spinbox.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

bool _onScreen(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return false;
  final r = ro.localToGlobal(Offset.zero) & ro.size;
  return r.width > 0 && r.height > 0 && r.bottom > 0 && r.top < 900 && r.right > 0 && r.left < 1400;
}

String _rect(Element e) {
  final ro = e.renderObject as RenderBox;
  final r = ro.localToGlobal(Offset.zero) & ro.size;
  return '(${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()})';
}

/// טקסט מודגש = TextSpan עם צבע רקע.
List<String> _highlighted(InlineSpan span) {
  final out = <String>[];
  span.visitChildren((s) {
    if (s is TextSpan && s.text != null && s.text!.trim().isNotEmpty &&
        (s.style?.backgroundColor != null || s.style?.background != null ||
            s.style?.fontWeight == FontWeight.bold)) {
      out.add(s.text!);
    }
    return true;
  });
  return out;
}


/// מצב הדיאלוג הפתוח: כותרת, טקסט השדה, ערך המרווח ותוויתו, מצב החיפוש.
void _logDialog(String tag) {
  final dlg = find.byType(SearchDialog);
  _note('$tag: dialogs=${dlg.evaluate().length}');
  if (dlg.evaluate().isEmpty) return;
  final fields = [
    for (final e in find.descendant(of: dlg, matching: find.byType(TextField)).evaluate())
      if (_onScreen(e))
        '"${(e.widget as TextField).controller?.text}"${(e.widget as TextField).decoration?.labelText != null ? ' label=${(e.widget as TextField).decoration?.labelText}' : ''}${(e.widget as TextField).decoration?.hintText != null ? ' hint=${(e.widget as TextField).decoration?.hintText}' : ''} ${_rect(e)}',
  ];
  _note('$tag: text fields=$fields');
  final spins = [
    for (final e in find.descendant(of: dlg, matching: find.byType(SpinBox)).evaluate())
      'value=${(e.widget as SpinBox).value} label=${(e.widget as SpinBox).decoration?.labelText} enabled=${(e.widget as SpinBox).enabled}',
  ];
  _note('$tag: spinboxes=$spins');
  final texts = [
    for (final e in find.descendant(of: dlg, matching: find.byType(Text)).evaluate())
      if (_onScreen(e) && ((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
  ];
  _note('$tag: dialog texts=${texts.take(40).toList()}');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final texts = _texts();
  _logDialog(name);
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

Future<void> _tapRailSearch(WidgetTester tester) async {
  // "חיפוש" בסרגל הצד = הטקסט "חיפוש" הימני ביותר על המסך (RTL).
  Element? best;
  double bestX = -1;
  for (final e in find.text('חיפוש').evaluate()) {
    if (!_onScreen(e)) continue;
    final ro = e.renderObject as RenderBox;
    final x = ro.localToGlobal(Offset.zero).dx;
    if (x > bestX) {
      bestX = x;
      best = e;
    }
  }
  _note('rail "חיפוש" at ${best == null ? null : _rect(best)}');
  await tester.tapAt((best!.renderObject as RenderBox).localToGlobal(Offset.zero) +
      (best.renderObject as RenderBox).size.center(Offset.zero));
  await _pumpFor(tester, const Duration(seconds: 3));
  if (find.byType(SearchDialog).evaluate().isEmpty) {
    final c = (best.renderObject as RenderBox).localToGlobal(Offset.zero) +
        (best.renderObject as RenderBox).size.center(Offset.zero);
    _note('no dialog after tapping the label; tapping the rail icon above it');
    await tester.tapAt(c - const Offset(0, 22));
    await _pumpFor(tester, const Duration(seconds: 3));
  }
  _note('dialog open=${find.byType(SearchDialog).evaluate().length}');
}

Future<void> _typeQuery(WidgetTester tester, String q) async {
  final dlg = find.byType(SearchDialog);
  final field = find.descendant(of: dlg, matching: find.byType(TextField)).first;
  await tester.enterText(field, q);
  await _pumpFor(tester, const Duration(seconds: 1));
}

Future<void> _setSpacing(WidgetTester tester, int v) async {
  final dlg = find.byType(SearchDialog);
  final spin = find.descendant(of: dlg, matching: find.byType(SpinBox));
  _note('spinboxes in dialog=${spin.evaluate().length}');
  final f = find.descendant(of: spin.first, matching: find.byType(TextField));
  await tester.enterText(f.first, '$v');
  await _pumpFor(tester, const Duration(seconds: 1));
}

Future<void> _submit(WidgetTester tester, String tag) async {
  final submit = find.byKey(const ValueKey('search-dialog-submit'));
  _note('$tag: submit buttons=${submit.evaluate().length}');
  await tester.tap(submit.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 6));
  _note('$tag: after submit dialogs=${find.byType(SearchDialog).evaluate().length} '
      'tabs=${tester.element(find.byType(App)).read<TabsBloc>().state.tabs.map((t) => t.title).toList()}');
}

Future<void> _editSearch(WidgetTester tester) async {
  final b = find.text('ערוך חיפוש');
  final b2 = find.byTooltip('ערוך חיפוש');
  _note('edit buttons text=${b.evaluate().length} tooltip=${b2.evaluate().length}');
  await tester.tap((b.evaluate().isNotEmpty ? b : b2).first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 3));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('rail search returns the last (edited) search (#7966)', timeout: Timeout.none, (tester) async {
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
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final appCtx = tester.element(find.byType(App));
    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    // 1. חיפוש "דרך ארץ קדמה לתורה".
    await _tapRailSearch(tester);
    _logDialog('step1 opened');
    await _typeQuery(tester, 'דרך ארץ קדמה לתורה');
    await _submit(tester, 'step1');
    // 2. ערוך חיפוש ← "קדמה לתורה".
    await _editSearch(tester);
    _logDialog('step2 edit opened');
    await _typeQuery(tester, 'קדמה לתורה');
    await _submit(tester, 'step2');
    // 3. ערוך חיפוש ← "דרך ארץ קדמה" עם מרווח 3.
    await _editSearch(tester);
    await _typeQuery(tester, 'דרך ארץ קדמה');
    await _setSpacing(tester, 3);
    _logDialog('step3 before submit');
    await _submit(tester, 'step3');
    // 4. "חיפוש" בסרגל הצד.
    await _tapRailSearch(tester);
    await _shot(tester, '1_rail_search_dialog');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
