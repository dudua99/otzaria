// Local-only helper for the #7633 screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/search/view/search_scope_menu.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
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
import 'package:otzaria/widgets/misc/link_preview_overlay.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _bookTitle = 'חברותא על מנחות';
const _line = int.fromEnvironment('LINE', defaultValue: 4220);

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

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 &&
      dialogs == 0;
}

/// The shot is taken while the pointer stays where it is (on the thumb).
Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 600));
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

Rect? _rectOfRender(RenderObject? box) {
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

/// Every hoverable link span (InlineSpan with onEnter) in visible
/// paragraphs, with the global rect of its first glyph box.
List<(String, Rect)> _hoverSpans(Rect screen) {
  final out = <(String, Rect)>[];
  final paragraphs = <RenderParagraph>[];
  void collect(RenderObject r) {
    if (r is RenderParagraph) paragraphs.add(r);
    r.visitChildren(collect);
  }
  final root = WidgetsBinding.instance.rootElement?.renderObject;
  if (root != null) collect(root);
  _note('render paragraphs in tree: ${paragraphs.length}');
  for (final ro in paragraphs) {
    if (!ro.hasSize || !ro.attached) continue;
    final pr = _rectOfRender(ro);
    if (pr == null || !pr.overlaps(screen)) continue;
    var offset = 0;
    void walk(InlineSpan span) {
      if (span is PlaceholderSpan) {
        offset += 1;
        return;
      }
      if (span is! TextSpan) return;
      final start = offset;
      final len = span.toPlainText(includePlaceholders: true).length;
      if (span.onEnter != null && len > 0) {
        final boxes = ro.getBoxesForSelection(
          TextSelection(baseOffset: start, extentOffset: start + len),
        );
        if (boxes.isNotEmpty) {
          final b = boxes.first.toRect();
          final g = ro.localToGlobal(b.topLeft) & b.size;
          if (screen.contains(g.center)) {
            out.add((span.toPlainText(), g));
          }
        }
      }
      offset += span.text?.length ?? 0;
      for (final c in span.children ?? const <InlineSpan>[]) {
        walk(c);
      }
    }
    walk(ro.text);
  }
  return out;
}

Future<void> _openSearch(WidgetTester tester) async {
  final nav = find.text('חיפוש').hitTestable();
  _note('nav "חיפוש" hit-testable: ${nav.evaluate().length}');
  if (nav.evaluate().isNotEmpty) {
    await tester.tap(nav.first);
    await _waitUntil(
      tester,
      () => find.byType(SearchScopeMenuButton).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 20),
      throwOnTimeout: false,
    );
  }
  if (find.byType(SearchScopeMenuButton).evaluate().isEmpty) {
    _note('nav tap did not open the dialog; using MainWindowScreenState.openSearchDialog');
    tester
        .state<MainWindowScreenState>(find.byType(MainWindowScreen))
        .openSearchDialog(SearchingTab.newSearch('חיפוש', ''));
    await _waitUntil(
      tester,
      () => find.byType(SearchScopeMenuButton).evaluate().isNotEmpty,
      timeout: const Duration(minutes: 1),
    );
  }
  await _pumpFor(tester, const Duration(seconds: 2));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('search scope save row (#7633) $_phase', timeout: Timeout.none, (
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
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=${await AppPaths.getIndexPath()}',
    );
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
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode} platform=$defaultTargetPlatform',
    );
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1920, 1080));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _uiCheck('$_phase/startup');
    await _openSearch(tester);
    _note('search dialog open: scopeButtons=${find.byType(SearchScopeMenuButton).evaluate().length}');
    for (final (name, size) in [
      ('tall', const Size(1920, 1080)),
      ('low', const Size(1920, 520)),
    ]) {
      await windowManager.setSize(size);
      await _pumpFor(tester, const Duration(seconds: 2));
      if (find.byType(SearchScopeMenuButton).evaluate().isEmpty) {
        _note('search dialog closed, reopening');
        await _openSearch(tester);
      }
      final field = find.descendant(
        of: find.byType(SearchScopeMenuButton),
        matching: find.byType(TextField),
      );
      await tester.tap(field.first);
      await _pumpFor(tester, const Duration(seconds: 2));
      final ok = await _waitUntil(
        tester,
        () => find.text('כל הספרים').evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30),
        throwOnTimeout: false,
      );
      if (!ok) _abort('menu did not open', 4);
      await _pumpFor(tester, const Duration(seconds: 1));
      final scrollables = find.descendant(
        of: find.byType(Overlay),
        matching: find.byType(Scrollable),
      );
      final exts = [
        for (final e in scrollables.evaluate())
          if ((e as StatefulElement).state is ScrollableState)
            (e.state as ScrollableState).position.maxScrollExtent,
      ];
      final cb = find.byType(Checkbox).evaluate().first;
      final cbRect = _rectOfRender(cb.renderObject)!;
      final saveIcon = find.byIcon(FluentIcons.save_24_regular);
      final iconRect = tester.getRect(saveIcon.first);
      final saveText = tester.getRect(find.text('שמור את הבחירה הנוכחית…').last);
      final subText = find.text('בחרו ספרים או מסנן כדי לשמור קבוצה בשם');
      final subRect = subText.evaluate().isEmpty ? null : tester.getRect(subText.last);
      final rowText = tester.getRect(find.text('כל הספרים').last);
      _note('$name window=${size.width.toInt()}x${size.height.toInt()} scrollExtents=$exts');
      _note('$name firstCheckbox ${_r(cbRect)} center=${cbRect.center.dx.toStringAsFixed(1)}');
      _note('$name saveIcon ${_r(iconRect)} center=${iconRect.center.dx.toStringAsFixed(1)}');
      _note('$name saveText ${_r(saveText)} subtitle ${subRect == null ? 'none' : _r(subRect)}');
      _note('$name "כל הספרים" text ${_r(rowText)}');
      _note('MEASURE $name saveIconCenter-checkboxCenter=${(iconRect.center.dx - cbRect.center.dx).toStringAsFixed(1)} saveTextRight-rowTextRight=${(saveText.right - rowText.right).toStringAsFixed(1)}');
      await _shot(tester, 'menu_$name');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
