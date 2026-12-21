# 7963 — לא שוחזר (דוח בדיקה, לא PR)

ראה VERDICT.md. סיכום הריצות (מתוך הלוג; השורה הראשונה של כל ריצה = רגע סיום ההקלדה):
```
== dev1
+2266ms typed "משנה ברורה א" (field=1)
+2771ms state Success(n=100, q="משנה ברורה א") top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברו
== dev2
+2210ms typed "משנה ברורה א" (field=1)
+2702ms state Success(n=100, q="משנה ברורה א") top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברו
+2961ms UI rows: 385:משנה ברורה סימן א | 463:משנה ברורה סימן ב סעיף א | 541:משנה ברורה סימן ג סעיף א | 619:משנה ברורה סימן ד סעיף 
== dev3
+2356ms typed "משנה ברורה א" (field=1)
+3078ms state Success(n=100, q="משנה ברורה א") top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברו
+3505ms UI rows: 385:משנה ברורה סימן א | 463:משנה ברורה סימן ב סעיף א | 541:משנה ברורה סימן ג סעיף א | 619:משנה ברורה סימן ד סעיף 
== dev4
+641ms typed "משנה ברורה א" (field=1)
+1008ms state Success(n=100, q="משנה ברורה א") top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברו
+1535ms UI rows: 385:משנה ברורה סימן א | 463:משנה ברורה סימן ב סעיף א | 541:משנה ברורה סימן ג סעיף א | 619:משנה ברורה סימן ד סעיף 
== v44a
+669ms typed "משנה ברורה א" (field=1)
+1118ms state Success(n=100, q="משנה ברורה א") top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברו
+1389ms UI rows: 385:משנה ברורה סימן א | 463:משנה ברורה סימן ב סעיף א | 541:משנה ברורה סימן ג סעיף א | 619:משנה ברורה סימן ד סעיף 
== v44b
+2288ms typed "משנה ברורה א" (field=1)
+2871ms state Success(n=100, q="משנה ברורה א") top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברו
+3238ms UI rows: 385:משנה ברורה סימן א | 463:משנה ברורה סימן ב סעיף א | 541:משנה ברורה סימן ג סעיף א | 619:משנה ברורה סימן ד סעיף 
== v44d
+6476ms typed "משנה ברורה א" (field=1)
+6550ms state Success(n=100, q="משנה ברורה א") top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברו
+6984ms UI rows: 385:משנה ברורה סימן א | 463:משנה ברורה סימן ב סעיף א | 541:משנה ברורה סימן ג סעיף א | 619:משנה ברורה סימן ד סעיף 
```

## Harness (מקומי בלבד)
```dart
// Local-only helper for the #7963 screenshots (never committed).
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
import 'package:otzaria/find_ref/bloc/find_ref_bloc.dart';
import 'package:otzaria/find_ref/bloc/find_ref_state.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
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



const _query = String.fromEnvironment('QUERY', defaultValue: 'משנה ברורה א');

String _top(FindRefState s) => s is FindRefSuccess
    ? 'Success(n=${s.refs.length}, q="${s.query}") top=${s.refs.take(4).map((r) => r.reference).toList()}'
    : s.runtimeType.toString();

Future<void> _tapRail(WidgetTester tester, String label) async {
  Element? best;
  double bestX = -1;
  for (final e in find.text(label).evaluate()) {
    if (!_onScreen(e)) continue;
    final x = (e.renderObject as RenderBox).localToGlobal(Offset.zero).dx;
    if (x > bestX) {
      bestX = x;
      best = e;
    }
  }
  final c = (best!.renderObject as RenderBox).localToGlobal(Offset.zero) +
      (best.renderObject as RenderBox).size.center(Offset.zero);
  await tester.tapAt(c - const Offset(0, 22));
  await _pumpFor(tester, const Duration(milliseconds: int.fromEnvironment('OPEN_WAIT_MS', defaultValue: 3000)));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('find-ref order stability (#7963)', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase root=${await AppPaths.getDataRootPath()}');
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(milliseconds: int.fromEnvironment('START_WAIT_MS', defaultValue: 10000)));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tester.element(find.byType(App)).read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await _tapRail(tester, 'איתור');
    final dlg = find.byType(FindRefDialog);
    _note('find-ref dialog=${dlg.evaluate().length}');
    final bloc = tester.element(dlg).read<FindRefBloc>();
    final t0 = DateTime.now();
    final sub = bloc.stream.listen((s) {
      _note('+${DateTime.now().difference(t0).inMilliseconds}ms state ${_top(s)}');
    });
    final field = find.descendant(of: dlg, matching: find.byType(TextField)).first;
    // הקלדה תו-תו כמו משתמש (80ms בין תווים).
    for (var i = const bool.fromEnvironment('PASTE') ? _query.length : 1; i <= _query.length; i++) {
      tester.testTextInput.enterText(_query.substring(0, i));
      await _pumpFor(tester, const Duration(milliseconds: int.fromEnvironment('CHAR_MS', defaultValue: 80)));
    }
    _note('+${DateTime.now().difference(t0).inMilliseconds}ms typed "$_query" (field=${field.evaluate().length})');
    String rows() {
      final items = <(double, String)>[];
      for (final e in find.descendant(of: dlg, matching: find.byType(RichText)).evaluate()) {
        if (!_onScreen(e)) continue;
        final t = (e.widget as RichText).text.toPlainText();
        if (!t.contains('סימן')) continue;
        final ro = e.renderObject as RenderBox;
        items.add((ro.localToGlobal(Offset.zero).dy, t.length > 50 ? t.substring(0, 50) : t));
      }
      items.sort((a, b) => a.$1.compareTo(b.$1));
      return items.take(4).map((x) => '${x.$1.round()}:${x.$2}').join(' | ');
    }
    var last = '';
    for (var i = 0; i < 40; i++) {
      final r = rows();
      if (r != last) {
        _note('+${DateTime.now().difference(t0).inMilliseconds}ms UI rows: $r');
        last = r;
      }
      await _pumpFor(tester, const Duration(milliseconds: 200));
    }
    _note('final ${_top(bloc.state)}');
    if (const bool.fromEnvironment('REOPEN')) {
      // פותחים את התוצאה הראשונה (Enter), ואז "איתור" שוב — השדה שומר את השאילתה.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await _pumpFor(tester, const Duration(seconds: 4));
      _note('+${DateTime.now().difference(t0).inMilliseconds}ms after Enter: dialog=${find.byType(FindRefDialog).evaluate().length} tabs=${tester.element(find.byType(App)).read<TabsBloc>().state.tabs.map((t) => t.title).toList()} staleOrder=${bloc.shownOrderIsStale}');
      await _tapRail(tester, 'איתור');
      _note('+${DateTime.now().difference(t0).inMilliseconds}ms reopened: dialog=${find.byType(FindRefDialog).evaluate().length}');
      last = '';
      for (var i = 0; i < 25; i++) {
        final r = rows();
        if (r != last) {
          _note('+${DateTime.now().difference(t0).inMilliseconds}ms UI rows: $r');
          last = r;
        }
        await _pumpFor(tester, const Duration(milliseconds: 200));
      }
    }
    await sub.cancel();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
