// Local-only helper for the #7662 screenshots (never committed).
// Run: flutter test integration_test/shots_7662_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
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
import 'package:otzaria/personal_notes/widgets/inline_note_editor.dart';
import 'package:otzaria/personal_notes/widgets/personal_note_editor_dialog.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _text = 'הערה לדוגמה שעוברת בין החלון הצף לחלונית';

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

void _state(String label) {
  final texts = <String>[
    for (final e in find.byType(Text).evaluate())
      if (RegExp('אינדוקס').hasMatch((e.widget as Text).data ?? ''))
        (e.widget as Text).data!,
  ];
  _note(
    '$label: dialog=${find.byType(PersonalNoteEditorDialog).evaluate().length} '
    'inline=${find.byType(InlineNoteEditor).evaluate().length} '
    'toSide=${find.byTooltip(personalNoteMoveToSidePanelTooltipCompat).evaluate().length} '
    'toDialog=${find.byTooltip(personalNoteMoveToDialogTooltipCompat).evaluate().length} '
    'progress=${find.byType(CircularProgressIndicator).evaluate().length + find.byType(LinearProgressIndicator).evaluate().length} '
    'indexTexts=$texts',
  );
  final editors = find.byType(quill.QuillEditor).evaluate();
  for (final e in editors) {
    _note(
      '  editor text="${(e.widget as quill.QuillEditor).controller.document.toPlainText().trim()}"',
    );
  }
}

// BEFORE has no tooltip constants; keep the literal strings.
const personalNoteMoveToSidePanelTooltipCompat = 'העבר לחלונית ההערות';
const personalNoteMoveToDialogTooltipCompat = 'העבר לחלון צף';

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _state('shot $name');
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Future<void> _type(WidgetTester tester) async {
  final c = tester
      .widget<quill.QuillEditor>(find.byType(quill.QuillEditor).last)
      .controller;
  c.replaceText(
    0,
    c.document.length - 1,
    _text,
    const TextSelection.collapsed(offset: _text.length),
  );
  await _pumpFor(tester, const Duration(seconds: 1));
}

Future<void> _ctrlN(WidgetTester tester) async {
  await tester.tapAt(const Offset(700, 420));
  await _pumpFor(tester, const Duration(seconds: 1));
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await _pumpFor(tester, const Duration(seconds: 3));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('note editor move (#7662)', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    final home = Platform.environment['HOME'];
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '$home/.local/share/otzaria/books') {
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
    final rail = <String>[
      for (final t in ['ספרייה', 'חיפוש', 'הגדרות'])
        '$t=${find.text(t).evaluate().length}',
    ];
    _note('rail $rail');

    final books = library.getAllBooks();
    final book = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'ברכות',
    );
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(
      book: book,
      index: 12,
      commentators: const [],
      splitedView: false,
    );
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 8));
    _note('book loaded ${book.title}');

    // 1. Panel closed: Ctrl+N opens the floating editor.
    await _ctrlN(tester);
    await _waitUntil(
      tester,
      () => find.byType(PersonalNoteEditorDialog).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 30),
    );
    await _type(tester);
    await _shot(tester, '1_dialog');

    final hasButton = find
        .byTooltip(personalNoteMoveToSidePanelTooltipCompat)
        .evaluate()
        .isNotEmpty;
    _note('phase hasMoveButton=$hasButton');
    if (hasButton) {
      // 2. The same edit moves to the notes panel.
      await tester.tap(find.byTooltip(personalNoteMoveToSidePanelTooltipCompat));
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, '2_side');
      // 3. And back to the floating editor.
      await tester.tap(find.byTooltip(personalNoteMoveToDialogTooltipCompat));
      await _pumpFor(tester, const Duration(seconds: 3));
      await _shot(tester, '3_dialog_again');
    } else {
      // BEFORE: discard, open the panel, Ctrl+N gives the side editor.
      await tester.tap(find.text('ביטול').last);
      await _pumpFor(tester, const Duration(seconds: 2));
      final discard = find.text('סגור בלי לשמור');
      if (discard.evaluate().isNotEmpty) {
        await tester.tap(discard.last);
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      tab.requestPersonalNotesPane();
      await _pumpFor(tester, const Duration(seconds: 4));
      await _ctrlN(tester);
      await _waitUntil(
        tester,
        () => find.byType(InlineNoteEditor).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30),
      );
      await _type(tester);
      await _shot(tester, '2_side');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
