// Local-only harness for en0101b (never committed to the app).
// Real app (Linux, Xvfb, library v45). The interface is switched to English,
// then two screens with texts of our PRs are opened and captured:
//   1. the bookmarks of one book (title bar flyout, book filter)
//   2. the text display panel of a text book (footer)
// Run: flutter test integration_test/en0101b_shots_test.dart -d linux
//   --dart-define=OUT=<dir> --dart-define=SHOTS_DIR=<dir>

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/title_bar_flyout/title_bar_flyout_controller.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_display/view/text_display_bar_button.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT');
const _dir = String.fromEnvironment('SHOTS_DIR');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_out/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

int _count(String text) => find.text(text).evaluate().length;

/// Every Text/RichText string on screen that contains [part].
List<String> _textsContaining(String part) => [
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? (e.widget as Text).textSpan?.toPlainText() ?? '')
        .contains(part))
      (e.widget as Text).data ?? (e.widget as Text).textSpan!.toPlainText(),
];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('en0101b', timeout: Timeout.none, (tester) async {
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
    final errFile = File(ErrorLogFile.resolvePath());
    final errStart = errFile.existsSync() ? errFile.lengthSync() : 0;
    _note('lib=$libPath errors=${errFile.path} size0=$errStart');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 8));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await windowManager.setSize(const Size(1400, 900));
    await _pumpFor(tester, const Duration(seconds: 1));

    // English interface
    ctx.read<SettingsBloc>().add(const UpdateSettingsLanguageCode('en'));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('language=${ctx.read<SettingsBloc>().state.settingsLanguageCode}');
    _note('rail ${[
      for (final l in ['ספרייה', 'הגדרות', 'Library', 'Settings']) '$l=${_count(l)}',
    ]}');

    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    _note('book=${book.title}');
    final tabs = ctx.read<TabsBloc>();
    final tab = TextBookTab(book: book, index: 0);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    final shown = await _waitUntil(
      tester,
      () => find.byType(TextDisplayBarButton).evaluate().isNotEmpty,
      timeout: const Duration(minutes: 2),
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('text book open: displayButton=$shown');

    // 1. bookmarks of this book
    TitleBarFlyoutController.current.toggleBookBookmarks(book);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('bookmarks: english=${_count('Add a book bookmark (opens at the last place)')} '
        'hebrew=${_count('הוסף סימניה לספר (פתיחה במקום האחרון)')} '
        'texts=${_textsContaining('ookmark') + _textsContaining('סימני')}');
    await _shot(tester, 'bookmarks');
    TitleBarFlyoutController.current.close();
    await _pumpFor(tester, const Duration(seconds: 2));

    // 2. text display panel
    final buttonFinder = find.byType(TextDisplayBarButton);
    if (buttonFinder.evaluate().isNotEmpty) {
      final button = tester.widget<TextDisplayBarButton>(buttonFinder.first);
      final anchor = tester.element(buttonFinder.first);
      unawaited(showTextDisplayPopup(
        anchor,
        anchorContext: anchor,
        panelBuilder: button.panelBuilder,
      ));
      await _pumpFor(tester, const Duration(seconds: 3));
      final perBook = ctx.read<SettingsBloc>().state.enablePerBookSettings;
      _note('display panel: perBook=$perBook '
          'english=${_count('Changes apply to this tab only; commentary markers are saved for the sefer')} '
          'hebrew=${_count('השינויים חלים על כרטיסייה זו בלבד; ציוני המפרשים נשמרים לספר')} '
          'footer-like=${_textsContaining('tab only') + _textsContaining('השינויים')}');
      await _shot(tester, 'display');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 2));
    } else {
      _note('display panel: NO BUTTON');
    }

    // 3. columns view settings panel
    tab.bloc.add(const TogglePageShapeView(true, remember: false));
    final columns = await _waitUntil(
      tester,
      () => find.byType(PageShapeScreen).evaluate().isNotEmpty,
      timeout: const Duration(minutes: 1),
    );
    await _pumpFor(tester, const Duration(seconds: 5));
    if (columns) {
      final screen = tester.widget<PageShapeScreen>(find.byType(PageShapeScreen).first);
      final notifier = screen.openSettingsNotifier;
      if (notifier != null) notifier.value = notifier.value + 1;
      await _pumpFor(tester, const Duration(seconds: 3));
      const en = 'Apply the page width';
      const he = 'החל את רוחב העמוד';
      final target = find.text(en).evaluate().isNotEmpty ? find.text(en) : find.text(he);
      if (target.evaluate().isNotEmpty) {
        await tester.ensureVisible(target.first);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      _note('columns panel: notifier=${notifier != null} '
          'title en=${_count(en)} he=${_count(he)} '
          'subtitle en=${_count('The page width limit from the settings will also apply to the whole page')} '
          'he=${_count('הגבלת רוחב העמוד שבהגדרות תחול גם על הדף כולו')} '
          'scope-line=${_textsContaining('יחולו') + _textsContaining('will apply')} '
          'no-commentary=${_textsContaining('בקטע זה') + _textsContaining('in this section')}');
      await _shot(tester, 'columns');
      if (notifier != null) notifier.value = notifier.value + 1;
      await _pumpFor(tester, const Duration(seconds: 1));
      tab.bloc.add(const TogglePageShapeView(false, remember: false));
      await _pumpFor(tester, const Duration(seconds: 2));
    } else {
      _note('columns panel: NO PageShapeScreen');
    }

    // back to Hebrew, so the data folder stays as it was
    ctx.read<SettingsBloc>().add(const UpdateSettingsLanguageCode('he'));
    await _pumpFor(tester, const Duration(seconds: 2));
    final errEnd = errFile.existsSync() ? errFile.lengthSync() : 0;
    final added = errEnd > errStart
        ? utf8.decode(errFile.readAsBytesSync().sublist(errStart), allowMalformed: true)
        : '';
    _note('errors.txt added ${errEnd - errStart} bytes: ${added.replaceAll('\n', ' | ')}');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
