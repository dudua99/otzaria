// Local-only harness for firstrun0101 (never committed): the real app on an
// EMPTY data folder. Logs every text, snackbar, dialog and Flutter error that a
// new user without a library sees, screen by screen.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

void _note(String s) {
  // ignore: avoid_print
  print('[FR] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

String _plain(RenderParagraph p) => p.text
    .toPlainText()
    .replaceAll(RegExp(r'[\s\u00a0\u200f\u200e]+'), ' ')
    .trim();

List<String> _texts() {
  final out = <String>[];
  for (final e in find.byType(RichText).evaluate()) {
    final r = e.renderObject;
    if (r is RenderParagraph && r.attached) {
      final t = _plain(r);
      if (t.isNotEmpty && !out.contains(t)) out.add(t);
    }
  }
  for (final e in find.byType(EditableText).evaluate()) {
    final w = e.widget as EditableText;
    if (w.controller.text.isNotEmpty) out.add('[field] ${w.controller.text}');
  }
  return out;
}

final _bad = RegExp(
  r'שגיאה|נכשל|לא נמצא|לא ניתן|אין ספרייה|אינדקס|אינדוקס|error|exception|bad state|null|failed|undefined|missing',
  caseSensitive: false,
);

final _seen = <String>{};

void _dump(String where, {bool all = false}) {
  final t = _texts();
  final snack = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length +
      find.byType(AlertDialog).evaluate().length;
  final hits = [for (final s in t) if (_bad.hasMatch(s)) s];
  _note('== $where texts=${t.length} snackbars=$snack dialogs=$dialogs');
  for (final s in hits) {
    _note('  HIT: ${s.length > 300 ? s.substring(0, 300) : s}');
  }
  for (final s in t) {
    if (!all && _seen.contains(s)) continue;
    _seen.add(s);
    _note('  txt: ${s.length > 200 ? s.substring(0, 200) : s}');
  }
}

Future<void> _tapText(WidgetTester tester, String label) async {
  final rail = find.widgetWithText(NavRailItem, label);
  final f = rail.evaluate().isNotEmpty ? rail : find.text(label);
  _note('tap "$label" found=${f.evaluate().length} rail=${rail.evaluate().length} hittable=${f.hitTestable().evaluate().length}');
  if (f.evaluate().isEmpty) return;
  await tester.tap(f.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 3));
}

Future<void> _esc(WidgetTester tester, [int n = 2]) async {
  for (var i = 0; i < n; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('firstrun', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()} | ${d.context}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    final end = DateTime.now().add(const Duration(minutes: 3));
    while (find.byType(App).evaluate().isEmpty) {
      if (DateTime.now().isAfter(end)) throw StateError('no App');
      await tester.pump(const Duration(milliseconds: 200));
    }
    final libPath = await AppPaths.getLibraryPath();
    _note('lib=$libPath exists=${Directory(libPath).existsSync()} '
        'files=${Directory(libPath).existsSync() ? Directory(libPath).listSync().length : -1}');
    await windowManager.setSize(const Size(1280, 800));
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 2));
      _dump('start +${(i + 1) * 2}s');
    }
    _dump('start full', all: true);

    // The tour, if it is shown: log it, then skip it.
    for (final l in ['דלג — אגלה לבד', 'דלג', 'סיום']) {
      if (find.text(l).evaluate().isNotEmpty) {
        await _tapText(tester, l);
        _dump('after "$l"');
        break;
      }
    }
    await _esc(tester);
    _dump('after esc');

    for (final label in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הרחבות', 'הגדרות']) {
      await _tapText(tester, label);
      await _pumpFor(tester, const Duration(seconds: 2));
      final nctx = tester.element(find.byType(App));
      _note('  nav screen=${nctx.read<NavigationBloc>().state.currentScreen} '
          'empty=${nctx.read<NavigationBloc>().state.isLibraryEmpty} '
          'panel=${SidePanelsController.current.panel}');
      _dump('screen $label');
      if (label == 'איתור' || label == 'חיפוש' || label == 'ספרייה') {
        final field = find.byType(EditableText);
        _note('  fields=${field.evaluate().length}');
        if (field.evaluate().isNotEmpty) {
          await tester.enterText(field.first, 'ברכות ב');
          await _pumpFor(tester, const Duration(seconds: 3));
          await tester.testTextInput.receiveAction(TextInputAction.done);
          await _pumpFor(tester, const Duration(seconds: 4));
          _dump('screen $label after typing');
        }
      }
      await _esc(tester);
    }

    final ctx = tester.element(find.byType(App));
    for (final id in [
      'builtin.calendar',
      'builtin.gematria',
      'builtin.measurements',
      'builtin.acronyms_dictionary',
      'builtin.aramaic_dictionary',
      'builtin.biographies',
      'builtin.notes',
      'builtin.shamor_zachor',
      'builtin.tikkun_korim',
    ]) {
      final scaffoldCtx = tester.element(find.byType(Scaffold).first);
      try {
        openToolTabById(scaffoldCtx, id);
      } catch (e) {
        _note('open $id threw $e');
      }
      await _pumpFor(tester, const Duration(seconds: 5));
      _dump('tool $id');
      final f = find.byType(EditableText);
      if (f.evaluate().isNotEmpty && id != 'builtin.calendar') {
        await tester.enterText(f.first, id.contains('gematria') ? '26' : (id.contains('acronyms') ? 'רמב"ם' : 'שבת'));
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await _pumpFor(tester, const Duration(seconds: 4));
        _dump('tool $id after typing');
      }
      ctx.read<TabsBloc>().add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      await _esc(tester);
    }
    _dump('end', all: true);
    _note('finished');
  });
}
