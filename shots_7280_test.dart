// Local-only helper for the #7280 screenshots (never committed).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/gestures.dart';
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('indexing texts: $busy, progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

List<String> _menuTexts() => {
      for (final e in find.byType(Text).evaluate())
        if (((e.widget as Text).data ?? '').trim().isNotEmpty &&
            ((e.widget as Text).data!.length < 60))
          (e.widget as Text).data!,
      for (final e in find.byType(RichText).evaluate())
        if ((e.widget as RichText).text.toPlainText().startsWith('מעבר למקור') ||
            (e.widget as RichText).text.toPlainText().startsWith('מפרשים נוספים'))
          (e.widget as RichText).text.toPlainText(),
    }.toList();

Offset? _headingCenter(WidgetTester tester, String heading) {
  final out = <RenderParagraph>[];
  void visit(RenderObject o) {
    if (o is RenderParagraph) out.add(o);
    o.visitChildren(visit);
  }

  for (final v in tester.binding.renderViews) {
    visit(v);
  }
  for (final p in out) {
    if (!p.attached || !p.hasSize) continue;
    final t = p.text.toPlainText().trim();
    if (t != heading) continue;
    final r = p.localToGlobal(Offset.zero) & p.size;
    if (r.left < 200 || r.top < 100) continue; // not the TOC / tab title
    return r.center;
  }
  return null;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('heading context menu (#7280)', timeout: Timeout.none, (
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
    await Settings.setValue<bool>(SettingsRepository.keyFollowSystemTheme, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings']) if (find.text(l).evaluate().isNotEmpty) l]}');
    await windowManager.setSize(const Size(1920, 1080));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final book = library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == 'רשב״א על שבת');
    final tab = TextBookTab(
      book: book,
      index: 10,
      commentators: const [],
      splitedView: true,
      showPageShapeView: false,
    );
    tabs.add(AddTab(tab));
    await _pumpFor(tester, const Duration(seconds: 3));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 12));
    final st = tab.bloc.state;
    if (st is TextBookLoaded) {
      _note('book "${book.title}" lines=${st.content.length} showSplitView=${st.showSplitView} '
          'commentators=${st.activeCommentators.length} toc=${st.tableOfContents.length}');
    }
    const heading = 'דף ג.';
    final pos = _headingCenter(tester, heading);
    _note('heading "$heading" at $pos');
    if (pos == null) {
      _note('FAILED: heading not found');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      return;
    }
    final g = await tester.startGesture(pos,
        kind: PointerDeviceKind.mouse, buttons: kSecondaryMouseButton);
    await tester.pump(const Duration(milliseconds: 80));
    await g.up();
    await _pumpFor(tester, const Duration(seconds: 4));
    final texts = _menuTexts();
    _note('menu: source=${texts.where((t) => t.startsWith('מעבר למקור')).toList()} '
        'siblings=${texts.where((t) => t.startsWith('מפרשים נוספים')).toList()} '
        'sectionCommentators=${texts.where((t) => t.contains('על כל הקטע')).toList()}');
    _note('menu texts: ${texts.where((t) => t.length < 40).take(40).toList()}');
    await _shot(tester, 'heading_menu');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
