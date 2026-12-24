// Local-only helper for the #8158 screenshots (never committed).
// Real Otzaria Linux app: personal notes screen, the screen's own 'ייצוא לוורד'
// button opens the export dialog; mode 'לפי ספר'; 1280x800.
// Run: flutter test integration_test/shots_8158_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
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
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/storage/personal_notes_database.dart';
import 'package:otzaria/personal_notes/view/personal_notes_screen.dart';
import 'package:otzaria/personal_notes/widgets/personal_notes_export_dialog.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/misc/app_dropdown_field.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _seed = <(String, int, String)>[
  ('בראשית', 2, 'בריאת העולם — הערה על הפסוק הראשון'),
  ('בראשית', 10, 'ויהי ערב ויהי בוקר'),
  ('בראשית', 40, 'הערה על שבת בראשית'),
  ('שמות', 3, 'שמות בני ישראל'),
  ('שמות', 20, 'הערה על הסנה'),
  ('תהילים', 3, 'אשרי האיש'),
  ('משלי', 3, 'משלי שלמה'),
];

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




void _dialogState(String label) {
  final dlg = find.byType(PersonalNotesExportDialog);
  final tiles = [
    for (final e in find
        .descendant(of: dlg, matching: find.byType(CheckboxListTile))
        .evaluate())
      () {
        final t = e.widget as CheckboxListTile;
        final title = (t.title as Text?)?.data;
        final sub = (t.subtitle as Text?)?.data;
        return '$title|$sub|${t.value == true ? 'V' : '-'}';
      }(),
  ];
  final dropdowns = find
      .descendant(of: dlg, matching: find.byType(AppDropdownField<String>))
      .evaluate()
      .length;
  final fields = [
    for (final e in find
        .descendant(of: dlg, matching: find.byType(TextField))
        .evaluate())
      '${(e.widget as TextField).decoration?.labelText}="${(e.widget as TextField).controller?.text}"',
  ];
  final buttons = [
    for (final e in find
        .descendant(of: dlg, matching: find.byType(ActionButton))
        .evaluate())
      '${(e.widget as ActionButton).text}:${(e.widget as ActionButton).onPressed == null ? 'disabled' : 'enabled'}',
  ];
  final counts = [
    for (final e in find
        .descendant(of: dlg, matching: find.byType(Text))
        .evaluate())
      if (((e.widget as Text).data ?? '').endsWith('נבחרו'))
        (e.widget as Text).data,
  ];
  _note(
    '$label dialog=${dlg.evaluate().length} dropdowns=$dropdowns '
    'fields=$fields buttons=$buttons counts=$counts tiles=$tiles',
  );
}

Future<void> _tapTile(WidgetTester tester, String title) async {
  final f = find.widgetWithText(CheckboxListTile, title);
  await tester.ensureVisible(f.first);
  await _pumpFor(tester, const Duration(milliseconds: 600));
  await tester.tap(f.first);
  await _pumpFor(tester, const Duration(seconds: 1));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('notes export by several books (#8158)', timeout: Timeout.none, (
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

    // Seed once per data root (BEFORE and AFTER share it).
    final existing = await PersonalNotesDatabase.instance.loadNotes('בראשית');
    if (existing.isEmpty) {
      final repo = PersonalNotesRepository();
      for (final (book, line, text) in _seed) {
        await repo.addNote(
          bookId: book,
          lineNumber: line,
          content: text,
          contentPlain: text,
          contentFormat: PersonalNoteContentFormat.plain,
        );
      }
      _note('seeded ${_seed.length} notes');
    } else {
      _note('notes already seeded (בראשית has ${existing.length})');
    }
    for (final b in ['בראשית', 'שמות', 'תהילים', 'משלי']) {
      _note('  stored "$b": ${(await PersonalNotesDatabase.instance.loadNotes(b)).length}');
    }

    openToolTabById(ctx, 'builtin.notes');
    await _waitUntil(
      tester,
      () => find.byType(PersonalNotesManagerScreen).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 30),
    );
    await _pumpFor(tester, const Duration(seconds: 6));
    _uiCheck('notes screen');
    final word = find.byTooltip('ייצוא לוורד');
    _note('word export button found=${word.evaluate().length}');
    await tester.tap(word.first);
    await _waitUntil(
      tester,
      () => find.byType(PersonalNotesExportDialog).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 30),
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    _dialogState('opened');
    await tester.tap(find.text('לפי ספר'));
    await _pumpFor(tester, const Duration(seconds: 2));
    _dialogState('byBook');
    final isAfter = find
        .descendant(
          of: find.byType(PersonalNotesExportDialog),
          matching: find.byType(CheckboxListTile),
        )
        .evaluate()
        .isNotEmpty;
    _note('phase=${isAfter ? 'after' : 'before'}');
    if (!isAfter) {
      await _shot(tester, 'bybook');
      final dd = find.byType(AppDropdownField<String>);
      await tester.tap(dd.first);
      await _pumpFor(tester, const Duration(seconds: 2));
      final menuTitles = [
        for (final t in ['בראשית', 'שמות', 'תהילים', 'משלי'])
          '$t=${find.text(t).evaluate().length}',
      ];
      _note('dropdown open entries $menuTitles');
      await _shot(tester, 'bybook_open');
    } else {
      await _tapTile(tester, 'בראשית');
      await _tapTile(tester, 'תהילים');
      _dialogState('two checked');
      await _shot(tester, 'bybook');
      final field = find.descendant(
        of: find.byType(PersonalNotesExportDialog),
        matching: find.byType(TextField),
      );
      await tester.enterText(field.first, 'שמ');
      await _pumpFor(tester, const Duration(seconds: 2));
      _dialogState('search "שמ"');
      await _shot(tester, 'bybook_search');
      await tester.tap(find.text('בחירה ידנית'));
      await _pumpFor(tester, const Duration(seconds: 2));
      _dialogState('manual');
      await _shot(tester, 'manual');
    }
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
