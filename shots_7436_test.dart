// Local-only helper for the #7436 (issue #7145) real-app screenshots (never committed).
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_scope_preferences.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/dialogs/dialog_teardown.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _query = 'בראשית ברא';
final _chip = find.byKey(const ValueKey('search-dialog-reset-filter'));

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

String _r(Rect r) =>
    '${r.left.round()},${r.top.round()},${r.width.round()}x${r.height.round()}';

Rect? _rectOf(Finder f) {
  final e = f.evaluate();
  if (e.isEmpty) return null;
  final ro = e.first.renderObject;
  if (ro is! RenderBox || !ro.hasSize) return null;
  return ro.localToGlobal(Offset.zero) & ro.size;
}

void _state(WidgetTester tester, String name) {
  final labels = [
    for (final e in find.byType(NavRailItem).evaluate())
      '${(e.widget as NavRailItem).label}${(e.widget as NavRailItem).isSelected ? '*' : ''}',
  ];
  final field = find.descendant(
    of: find.byType(EnhancedSearchField),
    matching: find.byType(EditableText),
  );
  final query = field.evaluate().isEmpty
      ? '<no field>'
      : (field.evaluate().first.widget as EditableText).controller.text;
  final prefs = SearchScopePreferences.load();
  final selectedChips = [
    for (final e in find.byType(FilterChip).evaluate())
      if ((e.widget as FilterChip).selected)
        ((e.widget as FilterChip).label is Text
            ? ((e.widget as FilterChip).label as Text).data
            : '?'),
  ];
  final indexing = find
      .byWidgetPredicate((w) => w is Text && (w.data ?? '').contains('אינדוקס'))
      .evaluate()
      .length;
  final snack = find.byType(SnackBar).evaluate().length;
  final dialogRect = _rectOf(find.byType(SearchDialog));
  final chipRect = _rectOf(_chip);
  final nav = tester.element(find.byType(App)).read<NavigationBloc>().state;
  final dark = Theme.of(tester.element(find.byType(NavRailItem).first)).brightness;
  _note(
    '$name: screen=${nav.currentScreen} brightness=$dark railLabels=$labels '
    'dialog=${dialogRect == null ? 'none' : _r(dialogRect)} '
    'resetButton=${_chip.evaluate().length} rect=${chipRect == null ? 'none' : _r(chipRect)} '
    'inSearchField=${find.descendant(of: find.byType(EnhancedSearchField), matching: _chip).evaluate().length} '
    'fieldRect=${_rectOf(find.byType(EnhancedSearchField)) == null ? 'none' : _r(_rectOf(find.byType(EnhancedSearchField))!)} '
    'actionChips=${find.descendant(of: find.byType(SearchDialog), matching: find.byType(ActionChip)).evaluate().length} '
    'textResetFilter=${find.text('איפוס סינון').evaluate().length} '
    'tooltips=${[for (final e in find.descendant(of: _chip, matching: find.byType(Tooltip)).evaluate()) (e.widget as Tooltip).message]} '
    'visibleTooltipText=${find.text('איפוס חיפוש').evaluate().length} '
    'query="$query" scopeAll=${prefs.searchAllCategories} manual=${prefs.manualFacets} '
    'dims=${SearchScopePreferences.loadDimensionFacets()} selectedOptionChips=$selectedChips '
    'indexingTexts=$indexing snackbars=$snack',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Future<void> _openDialogAndType(WidgetTester tester) async {
  final searchItem = find.byWidgetPredicate(
    (w) => w is NavRailItem && w.label == 'חיפוש',
  );
  _note('search rail items: ${searchItem.evaluate().length}');
  await tester.tap(searchItem.first);
  final opened = DateTime.now().add(const Duration(seconds: 8));
  while (find.byType(SearchDialog).evaluate().isEmpty &&
      DateTime.now().isBefore(opened)) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  if (find.byType(SearchDialog).evaluate().isEmpty) {
    // הסרגל הוביל לטאב חיפוש קיים — פותחים חיפוש חדש כמו קיצור "חיפוש חדש".
    _note('rail tap did not open the dialog; opening a new-search dialog');
    showDialogUntilTornDown(
      context: tester.element(find.byType(NavRailItem).first),
      builder: (_) => const SearchDialog(existingTab: null),
    );
  } else {
    _note('dialog opened from the rail');
  }
  await _waitUntil(tester, () => find.byType(SearchDialog).evaluate().isNotEmpty);
  await _pumpFor(tester, const Duration(seconds: 2));
  final fieldWait = DateTime.now().add(const Duration(seconds: 20));
  while (find.byType(EnhancedSearchField).evaluate().isEmpty &&
      DateTime.now().isBefore(fieldWait)) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  if (find.byType(EnhancedSearchField).evaluate().isEmpty) {
    final texts = [
      for (final e in find
          .descendant(of: find.byType(SearchDialog), matching: find.byType(Text))
          .evaluate())
        (e.widget as Text).data,
    ];
    _note('DIAG no EnhancedSearchField after 22s; dialog texts=${texts.take(40).toList()}');
  }
  if (find.byType(EnhancedSearchField).evaluate().isEmpty) {
    final regular = find.descendant(
      of: find.byType(SearchDialog),
      matching: find.text(SearchMode.exact.shortLabel),
    );
    _note('no search field (smart mode?) — tapping ${SearchMode.exact.shortLabel}: ${regular.evaluate().length}');
    await tester.tap(regular.first);
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  final field = find.descendant(
    of: find.byType(EnhancedSearchField),
    matching: find.byType(EditableText),
  );
  await tester.enterText(field.first, _query);
  await _pumpFor(tester, const Duration(seconds: 1));
}

Future<void> _closeDialog(WidgetTester tester) async {
  for (var i = 0; i < 3 && find.byType(SearchDialog).evaluate().isNotEmpty; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));
  }
  _note('dialog closed: ${find.byType(SearchDialog).evaluate().isEmpty}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7436 reset search button', timeout: Timeout.none, (tester) async {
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('paths lib=$libPath expected=$expected');
    if (libPath != expected) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final navBloc = ctx.read<NavigationBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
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
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    settings.add(const UpdateFollowSystemTheme(false));

    for (final dark in [false, true]) {
      final t = dark ? 'dark' : 'light';
      settings.add(UpdateDarkMode(dark));
      tabs.add(CloseAllTabs());
      navBloc.add(const NavigateToScreen(Screen.library));
      await SearchScopePreferences.save(
        searchAllCategories: true,
        manualFacets: <String>{},
      );
      SearchScopePreferences.saveDimensionFacets(const {});
      await _pumpFor(tester, const Duration(seconds: 3));

      // 1. ברירת מחדל: אין כפתור.
      await _openDialogAndType(tester);
      await _shot(tester, 'defaults_$t');
      await _closeDialog(tester);

      // 2. סינון שמור (תנ"ך) + אפשרות מילה מסומנת: הכפתור מופיע.
      await SearchScopePreferences.save(
        searchAllCategories: false,
        manualFacets: <String>{'/תנ"ך'},
      );
      await _openDialogAndType(tester);
      final option = find.widgetWithText(FilterChip, 'קידומות דקדוקיות');
      _note('option chip found: ${option.evaluate().length}');
      if (option.evaluate().isNotEmpty &&
          !(option.evaluate().first.widget as FilterChip).selected) {
        await tester.tap(option.first);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      await _shot(tester, 'filtered_$t');

      // 2b. ריחוף על הכפתור: ה-tooltip.
      if (_chip.evaluate().isNotEmpty) {
        final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await g.addPointer(location: Offset.zero);
        await g.moveTo(tester.getCenter(_chip.first));
        await _pumpFor(tester, const Duration(seconds: 2));
        await _shot(tester, 'hover_$t');
        await g.moveTo(const Offset(5, 5));
        await _pumpFor(tester, const Duration(seconds: 1));
        await g.removePointer();
      }

      // 3. לחיצה על "איפוס סינון".
      if (_chip.evaluate().isNotEmpty) {
        await tester.tap(_chip.first);
        await _pumpFor(tester, const Duration(seconds: 1));
      } else {
        _note('no reset chip to tap (expected on BEFORE)');
      }
      await _shot(tester, 'after_click_$t');
      // BEFORE: אין כפתור — מבטלים ידנית את האפשרות כדי שהערכה הבאה תתחיל נקייה.
      final optionAgain = find.widgetWithText(FilterChip, 'קידומות דקדוקיות');
      if (optionAgain.evaluate().isNotEmpty &&
          (optionAgain.evaluate().first.widget as FilterChip).selected) {
        await tester.tap(optionAgain.first);
        await _pumpFor(tester, const Duration(seconds: 1));
        _note('manual undo of the option chip (no reset chip)');
      }
      await _closeDialog(tester);
    }
    await SearchScopePreferences.save(
      searchAllCategories: true,
      manualFacets: <String>{},
    );
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
