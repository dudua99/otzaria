// Local-only helper for the r24-dup QA screenshots (never committed).
// Run: flutter test integration_test/shots_r24dup_test.dart -d linux --dart-define=SHOTS_DIR=<dir>
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/utils/section_bookmark.dart';
import 'package:otzaria/bookmarks/view/bookmark_screen.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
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
  final size = await windowManager.getSize();
  final busy = find.textContaining('אינדוקס').evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note('ready $name window=${size.width.round()}x${size.height.round()} indexing/progress widgets=$busy');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('bookmarks r24-dup', timeout: Timeout.none, (tester) async {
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
    _note('auto index update: ${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}');
    final libPath = await AppPaths.getLibraryPath();
    _note('paths lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final bookmarks = ctx.read<BookmarkBloc>();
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
    bookmarks.clearBookmarks();
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('bookmarks after clear: ${bookmarks.state.bookmarks.length}');
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));

    final books = library.getAllBooks().whereType<TextBook>().toList();
    TextBook text(String title) => books.firstWhere((b) => b.title == title);
    for (final (title, index) in [
      ('בראשית', 40),
      ('עירובין', 1200),
      ('תלמוד ירושלמי ברכות', 50),
      ('שולחן ערוך, אורח חיים', 2000),
      ('משנה ברורה', 100),
      ('רבנו חננאל בן שמואל על עירובין', 122),
    ]) {
      final tab = TextBookTab(book: text(title), index: index, commentators: const []);
      tabs.add(AddTab(tab));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded,
          timeout: const Duration(minutes: 2));
      await _pumpFor(tester, const Duration(seconds: 2));
      final state = tab.bloc.state as TextBookLoaded;
      final readerCtx = tester.element(find.byType(App));
      await addTextSectionBookmark(readerCtx, state, index);
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('bookmark $title #$index ref="${bookmarks.state.bookmarks.last.ref}"');
    }
    _note('bookmarks total: ${bookmarks.state.bookmarks.length}');
    final navCtx = tester.element(find.byType(Navigator).first);
    showDialog<void>(context: navCtx, builder: (_) => const BookmarksDialog());
    await _pumpFor(tester, const Duration(seconds: 3));
    for (final b in bookmarks.state.bookmarks) {
      final loc = b.ref.startsWith('${b.book.title}, ')
          ? b.ref.substring(b.book.title.length + 2)
          : b.ref;
      _note('dialog text "$loc" found=${find.textContaining(loc).evaluate().length}');
    }
    final texts = find
        .descendant(of: find.byType(BookmarksDialog), matching: find.byType(Text))
        .evaluate()
        .map((e) => (e.widget as Text).data ?? (e.widget as Text).textSpan?.toPlainText())
        .whereType<String>()
        .where((t) => t.trim().isNotEmpty)
        .toList();
    _note('dialog Text widgets (${texts.length}): ${texts.join(' | ')}');
    await _shot(tester, 'bookmarks');
    File('$_dir/finished.txt').writeAsStringSync('1');
  });
}
