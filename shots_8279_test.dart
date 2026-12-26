// Local-only helper for the #8279 screenshots (never committed).
// Real Otzaria Linux app: בראשית with רש"י, right click on a commentary item ->
// דווח על שגיאה -> על יעד הקישור; (1) empty target field, (2) text > 2,000 chars.

import 'dart:io';
import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/settings/services/custom_folders/personal_books_import_service.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/misc/link_context_menu_entry.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _rashi = 'רש"י על בראשית';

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
    await tester.pump(const Duration(milliseconds: 50));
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
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

void _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final busy = [
    for (final e in find.byType(RichText).evaluate())
      if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
        (e.widget as RichText).text.toPlainText().trim(),
  ];
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en '
    'hebrewUi=${he.values.where((c) => c > 0).length >= 5 && !en.values.any((c) => c > 0)} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${(view.physicalSize.width / view.devicePixelRatio).round()}x'
    '${(view.physicalSize.height / view.devicePixelRatio).round()} '
    'dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}



Offset? _winOrigin;
Future<void> _x(List<String> args) async {
  final r = await Process.run('xdotool', args);
  if (r.exitCode != 0) _note('xdotool $args -> ${r.exitCode} ${r.stderr}');
}

Future<Offset> _origin() async {
  if (_winOrigin != null) return _winOrigin!;
  final r = await Process.run('bash', [
    '-c',
    'for w in \$(xdotool search --onlyvisible --classname otzaria); do '
        'xwininfo -id \$w | grep -E "Absolute|Width|Height" | tr "\\n" " "; echo; done',
  ]);
  final out = r.stdout as String;
  _note('xwininfo: ${out.replaceAll(RegExp(r'\s+'), ' ')}');
  // The largest window is the app's client area.
  var best = 0;
  var x = 0, y = 0;
  for (final line in out.split('\n')) {
    final ax = RegExp(r'Absolute upper-left X:\s+(-?\d+)').firstMatch(line);
    final ay = RegExp(r'Absolute upper-left Y:\s+(-?\d+)').firstMatch(line);
    final w = RegExp(r'Width:\s+(\d+)').firstMatch(line);
    final h = RegExp(r'Height:\s+(\d+)').firstMatch(line);
    if (ax == null || ay == null || w == null || h == null) continue;
    final area = int.parse(w.group(1)!) * int.parse(h.group(1)!);
    if (area > best) {
      best = area;
      x = int.parse(ax.group(1)!);
      y = int.parse(ay.group(1)!);
    }
  }
  _note('window origin x=$x y=$y');
  return _winOrigin = Offset(x.toDouble(), y.toDouble());
}

Future<void> _xMove(WidgetTester tester, Offset p) async {
  final o = await _origin();
  await _x(['mousemove', '${(o.dx + p.dx).round()}', '${(o.dy + p.dy).round()}']);
  await _pumpFor(tester, const Duration(milliseconds: 250));
}

Future<void> _xClick(WidgetTester tester, Offset p, {int button = 1}) async {
  await _xMove(tester, p);
  await _x(['click', '$button']);
  await _pumpFor(tester, const Duration(milliseconds: 400));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('link target guidance wording (#8279)', timeout: Timeout.none, (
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
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} '
      'platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode}',
    );
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs at start: ${tabs.state.tabs.length}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));

    final phase = const String.fromEnvironment('PHASE');
    _note('phase=$phase');

    Future<TextBook?> findOfficial(String title) async {
      final library = await DataRepository.instance.library;
      return library
          .getAllBooks()
          .whereType<TextBook>()
          .where((b) => b.title == title && !b.isUserBook)
          .firstOrNull;
    }
    final official = await findOfficial('בראשית');
    if (official == null) _abort('בראשית not found', 4);

    Future<void> captureBook(TextBook book) async {
      final name = phase;
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = TextBookTab(
        book: book,
        index: 0,
        commentators: const [_rashi],
        openCommentaryPane: true,
      );
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 6));
      final loaded = tab.bloc.state as TextBookLoaded;
      final rashiLinks = [
        for (final l in loaded.links)
          if (l.path2.contains(_rashi) && l.index1 <= 3)
            '${l.index1}->${l.index2}:${l.connectionType}',
      ];
      _note('[$name] book "${book.title}" source=${book.source.wireKey} '
          'lines=${loaded.content.length} active=${loaded.activeCommentators} '
          'rashi links on first lines=$rashiLinks');
      _uiCheck('[$name] book open');
      final items = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_CommentaryLinkItem',
      );
      var ok = await _waitUntil(
        tester,
        () => items.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 20),
        throwOnTimeout: false,
      );
      if (!ok) {
        // Select the first line so the pane lists its commentary.
        final line = find.byWidgetPredicate(
          (w) => w is RichText && w.text.toPlainText().trim().length > 10,
        );
        _note('[$name] no commentary item yet; tapping first line (${line.evaluate().length} candidates)');
        await _xClick(tester, tester.getCenter(line.first));
        ok = await _waitUntil(
          tester,
          () => items.evaluate().isNotEmpty,
          timeout: const Duration(seconds: 20),
          throwOnTimeout: false,
        );
      }
      _note('[$name] commentary items=${items.evaluate().length}');
      if (!ok) _abort('[$name] no commentary item', 5);
      final itemText = [
        for (final e in find
            .descendant(of: items.first, matching: find.byType(RichText))
            .evaluate()
            .take(2))
          (e.widget as RichText).text.toPlainText().replaceAll('\n', ' '),
      ];
      _note('[$name] first item texts=${itemText.map((t) => t.length > 50 ? t.substring(0, 50) : t).toList()}');
      final bodies = find
          .descendant(of: items.first, matching: find.byType(RichText))
          .evaluate()
          .toList()
        ..sort((a, b) => (b.widget as RichText).text.toPlainText().length
            .compareTo((a.widget as RichText).text.toPlainText().length));
      final body = bodies.first;
      final r = tester.getRect(find.byElementPredicate((e) => e == body));
      _note('[$name] item rect=${tester.getRect(items.first)} body rect=$r '
          'body="${(body.widget as RichText).text.toPlainText().replaceAll('\n', ' ').characters.take(40)}"');
      final report = find.text('דווח על שגיאה');
      final itemRect = tester.getRect(items.first);
      final at = Offset(itemRect.center.dx, itemRect.top + 80);
      _note('[$name] right-click at $at');
      await _xClick(tester, at, button: 3);
      await _pumpFor(tester, const Duration(milliseconds: 2000));
      if (report.evaluate().isEmpty) {
        final texts = [
          for (final e in find.byType(Text).evaluate())
            if (tester.getRect(find.byElementPredicate((x) => x == e)).left > 0)
              (e.widget as Text).data,
        ].whereType<String>().where((t) => t.length < 30).toSet().take(40).toList();
        _note('[$name] after right-click no report entry; texts=$texts');
        await tester.tapAt(at,
            buttons: kSecondaryMouseButton);
        await _pumpFor(tester, const Duration(milliseconds: 2000));
        _note('[$name] after tester secondary tap report=${report.evaluate().length}');
      }
      _note('[$name] menu "דווח על שגיאה" found=${report.evaluate().length}');
      if (report.evaluate().isNotEmpty) {
        final c = tester.getCenter(report.last);
        await _xMove(tester, c + const Offset(20, 0));
        await _xMove(tester, c);
        await _pumpFor(tester, const Duration(seconds: 2));
        if (find.text('על יעד הקישור').evaluate().isEmpty) {
          await _xClick(tester, c);
          await _pumpFor(tester, const Duration(seconds: 2));
        }
      }
      String entryState(String label) {
        final f = find.text(label);
        if (f.evaluate().isEmpty) return '$label=absent';
        final style = (f.last.evaluate().first.widget as Text).style;
        final dt = DefaultTextStyle.of(f.last.evaluate().first).style;
        final color = style?.color ?? dt.color;
        final btn = find.ancestor(
          of: f.last,
          matching: find.byWidgetPredicate((w) => w is MenuItemButton),
        );
        final enabled = btn.evaluate().isEmpty
            ? '?'
            : ((btn.evaluate().first.widget as MenuItemButton).onPressed != null
                  ? 'enabled'
                  : 'disabled');
        return '$label=$enabled color=${color?.toARGB32().toRadixString(16)}';
      }

      _note('[$name] submenu ${entryState('על טעות בספר')} | ${entryState('על יעד הקישור')}');
      final entry = find.text('על יעד הקישור');
      if (entry.evaluate().isEmpty) _abort('[$name] no link target entry', 6);
      await _xClick(tester, tester.getCenter(entry.last));
      final field = find.byKey(const ValueKey('link-proposed-target-field'));
      final opened = await _waitUntil(
        tester,
        () => field.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30),
        throwOnTimeout: false,
      );
      _note('[$name] dialog opened=$opened dialogs=${find.byType(Dialog).evaluate().length}');
      if (!opened) _abort('[$name] dialog did not open', 7);
      await _xMove(tester, const Offset(5, 790));
      await _pumpFor(tester, const Duration(seconds: 2));
      void guidance(String label) {
        final texts = [
          for (final e in find.byType(Text).evaluate())
            if (((e.widget as Text).data ?? '').contains('2000') ||
                ((e.widget as Text).data ?? '').contains('2,000'))
              '"${(e.widget as Text).data}" at ${tester.getRect(find.byElementPredicate((x) => x == e))}',
        ];
        final rich = [
          for (final e in find.byType(RichText).evaluate())
            if ((e.widget as RichText).text.toPlainText().contains('2000') ||
                (e.widget as RichText).text.toPlainText().contains('2,000'))
              (e.widget as RichText).text.toPlainText(),
        ];
        final input = (find
                .descendant(of: field, matching: find.byType(EditableText))
                .evaluate()
                .map((e) => (e.widget as EditableText).controller.text.length)
                .toList());
        _note('[$name/$label] fieldTextLength=$input guidanceTexts=$texts richWith2000=${rich.toSet().toList()}');
      }
      guidance('empty');
      await _shot(tester, '${phase}_empty');
      await tester.enterText(field, 'א' * 2001);
      await _pumpFor(tester, const Duration(seconds: 2));
      guidance('too_long');
      await _shot(tester, '${phase}_too_long');
      for (var i = 0; i < 3; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 400));
      }
    }

    await captureBook(official);
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
