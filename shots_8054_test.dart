// Local-only helper for the #8054 screenshots (never committed).
// Real Otzaria Linux app: commentators tab of רמב"ם הלכות יסודי התורה, hover on
// section rows of the navigation tree (very long section cut with "…", the
// longest not cut, a row near the bottom of the pane), at 1280x800 and 1024x700.
// Run: flutter test integration_test/shots_7421_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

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
const _bookTitle = 'בראשית';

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

  testWidgets('commentator preview title opens the book (#8054)', timeout: Timeout.none, (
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

    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == _bookTitle,
    );
    final source = TextBookTab(
      book: book,
      index: 0,
      commentators: const [],
      splitedView: false,
    );
    tabs.add(AddTab(source));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => source.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 5));
    var loaded = source.bloc.state as TextBookLoaded;
    _note(
      'book "${book.title}" lines=${loaded.content.length} '
      'available=${loaded.availableCommentators.length} '
      'active=${loaded.activeCommentators}',
    );
    _uiCheck('book open');

    String tabsNow() =>
        '${tabs.state.tabs.map((t) => '${t.runtimeType}:${t.title}').toList()} '
        'current=${tabs.state.currentTabIndex}';
    _note('tabs ${tabsNow()}');

    // Secondary click on the first verse.
    final view = find.byType(CombinedView);
    _note('combined views=${view.evaluate().length}');
    final verse = find.descendant(
      of: view.first,
      matching: find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().length > 40,
      ),
    );
    _note('verse candidates=${verse.evaluate().length}');
    if (verse.evaluate().isEmpty) _abort('verse not found', 4);
    final verseEl = verse.evaluate().reduce(
      (a, b) => tester.getRect(find.byElementPredicate((e) => e == a)).top <=
              tester.getRect(find.byElementPredicate((e) => e == b)).top
          ? a
          : b,
    );
    _note('verse text=${(verseEl.widget as RichText).text.toPlainText().substring(0, 30)}');
    final verseRect = tester.getRect(find.byElementPredicate((e) => e == verseEl));
    final at = Offset(verseRect.right - 60, verseRect.top + 12);
    _note('verse rect=$verseRect click=$at');
    await _xClick(tester, at, button: 3);
    await _pumpFor(tester, const Duration(milliseconds: 1500));
    final menuLabel = find.text('מפרשים על פסקה זו');
    _note('menu "מפרשים על פסקה זו" found=${menuLabel.evaluate().length}');
    if (menuLabel.evaluate().isEmpty) _abort('commentators menu entry not found', 5);
    await _pumpFor(tester, const Duration(seconds: 4));
    final labelCenter = tester.getCenter(menuLabel.last);
    final subBtn = find.ancestor(
      of: menuLabel.last,
      matching: find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == 'AppSubmenuButton',
      ),
    );
    final chain = <String>[];
    menuLabel.last.evaluate().first.visitAncestorElements((e) {
      chain.add(e.widget.runtimeType.toString());
      return chain.length < 120;
    });
    _note('submenu buttons=${subBtn.evaluate().length} '
        'children=${subBtn.evaluate().isEmpty ? '-' : ((subBtn.evaluate().first.widget as dynamic).menuChildren as List).length}');
    _note('label rect=${tester.getRect(menuLabel.last)}');
    await _xMove(tester, labelCenter + const Offset(20, 0));
    await _xMove(tester, labelCenter);
    await _pumpFor(tester, const Duration(seconds: 3));
    var rashi = find.byWidgetPredicate(
      (w) => w is RichText && w.text.toPlainText().trim() == 'רש"י על בראשית',
    );
    if (rashi.evaluate().isEmpty) {
      _note('submenu not open on hover; clicking the row');
      await _xClick(tester, labelCenter);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('after click children=${subBtn.evaluate().isEmpty ? '-' : ((subBtn.evaluate().first.widget as dynamic).menuChildren as List).length} '
          'open=${subBtn.evaluate().isEmpty ? '-' : (subBtn.evaluate().first.widget as dynamic).controller.isOpen}');
    }
    final rsTexts = [
      for (final e in find.byType(RichText).evaluate())
        if ((e.widget as RichText).text.toPlainText() case final d
            when d.contains('רש') || d.contains('טוען') || d.contains('מפרש'))
          d.length > 40 ? d.substring(0, 40) : d,
    ];
    _note('texts with רש: ${rsTexts.take(12).toList()}');
    rashi = find.byWidgetPredicate(
      (w) => w is RichText && w.text.toPlainText().trim() == 'רש"י על בראשית',
    );
    _note('submenu rashi found=${rashi.evaluate().length}');
    if (rashi.evaluate().isEmpty) _abort('rashi entry not found', 6);
    final rashiCenter = tester.getCenter(rashi.last);
    // Move along the row into the submenu, then onto the entry.
    await _xMove(tester, Offset(rashiCenter.dx, labelCenter.dy));
    await _xMove(tester, rashiCenter);
    await _pumpFor(tester, const Duration(seconds: 3));
    final preview = find.byType(LinkHoverPreviewContent);
    _note('previews=${preview.evaluate().length}');
    if (preview.evaluate().isEmpty) _abort('no hover preview', 7);
    final opener = find.descendant(
      of: preview.first,
      matching: find.byType(InkWell),
    );
    final titleTexts = [
      for (final e in find
          .descendant(of: preview.first, matching: find.byType(Text))
          .evaluate())
        (e.widget as Text).data,
    ];
    _note('preview openers=${opener.evaluate().length} texts=${titleTexts.take(3).toList()}');
    await _shot(tester, '8054_hover_preview');

    if (opener.evaluate().isEmpty) _abort('no opener in preview', 8);
    final openerAt = tester.getCenter(opener.first);
    final previewRect = tester.getRect(preview.first);
    _note('preview rect=$previewRect opener=$openerAt rashi=$rashiCenter');
    // Into the panel through its nearest edge, then onto the title.
    await _xMove(tester, Offset(openerAt.dx, rashiCenter.dy));
    await _xClick(tester, openerAt);
    await _pumpFor(tester, const Duration(seconds: 5));
    loaded = source.bloc.state as TextBookLoaded;
    final current = tabs.state.tabs[tabs.state.currentTabIndex];
    _note(
      'after title click: tabs ${tabsNow()} '
      'source.active=${loaded.activeCommentators} '
      'currentTab=${current.runtimeType}:${current.title}'
      '${current is TextBookTab && current.bloc.state is TextBookLoaded ? ' visible=${(current.bloc.state as TextBookLoaded).visibleIndices.take(3).toList()}' : ''}',
    );
    _uiCheck('after click');
    await _shot(tester, '8054_after_title_click');

    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
