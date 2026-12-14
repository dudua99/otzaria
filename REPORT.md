DONE

# 7245q — real-app shots
Environment: same as prbody/7269q-qa REPORT (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7, Xvfb+openbox, he_IL, v41, 1280x800, DPR 1).
BEFORE = upstream/dev aa2dcb38d; AFTER = 0bc73d82f (directly on aa2dcb38d). Second workspace 'שולחן לימוד ערב' added with AddWorkspace; selection collapsed to the end before the shot so the text itself is visible.
PNGs: qa-shots/7245-real 680fc5000: before_/after_/compare_ rename_light, rename_dark.
## BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
workspaces: [שולחן עבודה 1, שולחן לימוד ערב]
light_view brightness=Brightness.light
light_view dialog=1 names=["שולחן לימוד ערב" size=14.0 weight=FontWeight.w700] edits=[]
light_view indexing texts: []
light rename buttons in row=1
light_editing brightness=Brightness.light
light_editing dialog=1 names=[] edits=[field "שולחן לימוד ערב" size=16.0 weight=FontWeight.w400 color=Color(alpha: 1.0000, red: 0.1255, green: 0.1059, blue: 0.0745, colorSpace: ColorSpace.sRGB)]
light_editing indexing texts: []
ready rename_light window=1280x800
dark_view brightness=Brightness.dark
dark_view dialog=1 names=["שולחן לימוד ערב" size=14.0 weight=FontWeight.w700] edits=[]
dark_view indexing texts: []
dark rename buttons in row=1
dark_editing brightness=Brightness.dark
dark_editing dialog=1 names=[] edits=[field "שולחן לימוד ערב" size=16.0 weight=FontWeight.w400 color=Color(alpha: 1.0000, red: 0.9294, green: 0.8784, blue: 0.8314, colorSpace: ColorSpace.sRGB)]
dark_editing indexing texts: []
ready rename_dark window=1280x800
finished
08:26:09 watching /tmp/shots_before
08:26:56 captured rename_light wid=8388611 size=1280x800
08:27:07 captured rename_dark wid=8388611 size=1280x800
08:27:11 finished
```
## AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
workspaces: [שולחן עבודה 1, שולחן לימוד ערב]
light_view brightness=Brightness.light
light_view dialog=1 names=["שולחן לימוד ערב" size=14.0 weight=FontWeight.w700] edits=[]
light_view indexing texts: []
light rename buttons in row=1
light_editing brightness=Brightness.light
light_editing dialog=1 names=[] edits=[field "שולחן לימוד ערב" size=14.0 weight=FontWeight.w700 color=Color(alpha: 1.0000, red: 0.1255, green: 0.1059, blue: 0.0745, colorSpace: ColorSpace.sRGB)]
light_editing indexing texts: []
ready rename_light window=1280x800
dark_view brightness=Brightness.dark
dark_view dialog=1 names=["שולחן לימוד ערב" size=14.0 weight=FontWeight.w700] edits=[]
dark_view indexing texts: []
dark rename buttons in row=1
dark_editing brightness=Brightness.dark
dark_editing dialog=1 names=[] edits=[field "שולחן לימוד ערב" size=14.0 weight=FontWeight.w700 color=Color(alpha: 1.0000, red: 0.9294, green: 0.8784, blue: 0.8314, colorSpace: ColorSpace.sRGB)]
dark_editing indexing texts: []
ready rename_dark window=1280x800
finished
08:27:20 watching /tmp/shots_after
08:28:10 captured rename_light wid=8388611 size=1280x800
08:28:21 captured rename_dark wid=8388611 size=1280x800
08:28:24 finished
```
## Test file (local only)
```dart
// Local-only helper for the #7245 screenshots (never committed).

import 'dart:io';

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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/workspaces/view/workspace_switcher_dialog.dart';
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
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}


const _other = 'שולחן לימוד ערב';

void _logStyles(WidgetTester tester, String phase) {
  final dialog = find.byType(WorkspaceSwitcherDialog);
  final names = [
    for (final w in find.descendant(of: dialog, matching: find.byType(Text)).evaluate())
      if ((w.widget as Text).data == _other || (w.widget as Text).data == 'ברירת מחדל')
        '"${(w.widget as Text).data}" size=${DefaultTextStyle.of(w).style.merge((w.widget as Text).style).fontSize} weight=${DefaultTextStyle.of(w).style.merge((w.widget as Text).style).fontWeight}',
  ];
  final edits = [
    for (final e in tester.widgetList<EditableText>(find.descendant(of: dialog, matching: find.byType(EditableText))))
      if (e.controller.text == _other)
        'field "${e.controller.text}" size=${e.style.fontSize} weight=${e.style.fontWeight} color=${e.style.color}',
  ];
  _note('$phase brightness=${dialog.evaluate().isEmpty ? '-' : Theme.of(dialog.evaluate().first).brightness}');
  _note('$phase dialog=${dialog.evaluate().length} names=$names edits=$edits');
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('$phase indexing texts: $busy');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('workspace rename style (#7245)', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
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
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));

    final ws = ctx.read<WorkspaceBloc>();
    if (!ws.state.workspaces.any((w) => w.name == _other)) {
      ws.add(const AddWorkspace(name: _other, tabs: [], currentTabIndex: 0));
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('workspaces: ${ws.state.workspaces.map((w) => w.name).toList()}');

    Future<void> phase(String theme) async {
      final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
      showDialog<void>(
        context: nav.context,
        builder: (_) => const WorkspaceSwitcherDialog(),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      _logStyles(tester, '${theme}_view');
      final nameText = find.descendant(
        of: find.byType(WorkspaceSwitcherDialog),
        matching: find.text(_other),
      );
      final row = find.ancestor(of: nameText.first, matching: find.byType(Row)).first;
      final edit = find.descendant(of: row, matching: find.byTooltip('שנה שם'));
      _note('$theme rename buttons in row=${edit.evaluate().length}');
      await tester.tap(edit.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      // הסמן בסוף, בלי סימון כל השם, כדי שהטקסט עצמו ייראה.
      final field = tester.widget<EditableText>(find.descendant(
        of: find.byType(WorkspaceSwitcherDialog),
        matching: find.byType(EditableText),
      ).last);
      field.controller.selection =
          TextSelection.collapsed(offset: field.controller.text.length);
      await _pumpFor(tester, const Duration(seconds: 1));
      _logStyles(tester, '${theme}_editing');
      await _shot(tester, 'rename_$theme');
      Navigator.of(nav.context).pop();
      await _pumpFor(tester, const Duration(seconds: 1));
    }

    await phase('light');
    ctx.read<SettingsBloc>().add(const UpdateDarkMode(true));
    await _pumpFor(tester, const Duration(seconds: 2));
    await phase('dark');
    ctx.read<SettingsBloc>().add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
