DONE

Environment: Ubuntu 24.04 native (no chroot), 4 CPU, Flutter 3.50.1, Rust 1.99.0 (pinned by super_native_extensions), WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5). Xvfb :99 1920x1080, openbox, LANG=he_IL.UTF-8, DPR 1. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
Library: v41-20261126162443 seforim.db (sha256 verified), no search index (indexing toast visible in the first BEFORE run, so BEFORE was re-run after indexing finished; the shots used are from the 2nd run: no indexing text).
BEFORE = upstream/dev 57a7b0b0f. AFTER = shots-after-7033 f258e34cd = cherry-pick of c066a36bf 519636ba0 ca86bd9f0 a57ae35b2 onto 57a7b0b0f (clean).
Window 1280x800 (wide reading, library) and 700x800 (medium reading). Two workspaces: גמרא ברכות (active), שיעור ערב; 5 tabs ברכות/שבת/עירובין/פסחים/יומא.

## [SHOTS] before
lib=/root/.local/share/otzaria/books
workspaces=[גמרא ברכות, שיעור ערב] active=גמרא ברכות
wide_reading: nameWidget=0 hasGemara=false indexingTexts=0 progress=0 rail={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} exception=null
ready wide_reading window=1280x800
wide_library: nameWidget=0 hasGemara=false indexingTexts=0 progress=0 rail={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} exception=null
ready wide_library window=1280x800
medium_reading: nameWidget=0 hasGemara=false indexingTexts=0 progress=0 rail={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} exception=null
ready medium_reading window=700x800
finished
## watch before
23:52:44 watching /tmp/shots_before
23:53:39 captured wide_reading wid=8388611 size=1280x800
23:53:47 captured wide_library wid=8388611 size=1280x800
23:53:58 captured medium_reading wid=8388611 size=700x800
23:53:58 finished
## [SHOTS] after
lib=/root/.local/share/otzaria/books
workspaces=[גמרא ברכות, שיעור ערב] active=גמרא ברכות
wide_reading: nameWidget=1 hasGemara=true indexingTexts=0 progress=0 rail={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} exception=null
ready wide_reading window=1280x800
wide_library: nameWidget=1 hasGemara=true indexingTexts=0 progress=0 rail={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} exception=null
ready wide_library window=1280x800
medium_reading: nameWidget=0 hasGemara=false indexingTexts=0 progress=0 rail={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} exception=null
ready medium_reading window=700x800
finished
## watch after
23:50:34 watching /tmp/shots_after
23:52:21 captured wide_reading wid=8388611 size=1280x800
23:52:29 captured wide_library wid=8388611 size=1280x800
23:52:40 captured medium_reading wid=8388611 size=700x800
23:52:40 finished
## PNGs
after_medium_reading.png 700x800
after_wide_library.png 1280x800
after_wide_reading.png 1280x800
before_medium_reading.png 700x800
before_wide_library.png 1280x800
before_wide_reading.png 1280x800
topbar_medium_reading_before_after.png 700x120
topbar_wide_library_before_after.png 1280x120
topbar_wide_reading_before_after.png 1280x120

nameWidget = count of ValueKey('title-bar-workspace-name'); hasGemara = Text 'גמרא ברכות' on screen.

## shots_7033_test.dart
```dart
// Local-only helper for the #7033 screenshots (never committed).
import 'dart:io';
import 'dart:ui';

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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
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

void _state(WidgetTester tester, String label) {
  final texts = <String>[
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
  ];
  final nameShown = find
      .byKey(const ValueKey('title-bar-workspace-name'))
      .evaluate()
      .length;
  final busy = texts.where((t) => t.contains('אינדוקס')).length;
  final rail = texts
      .where((t) => const {'ספרייה', 'חיפוש', 'עיון', 'הגדרות', 'כלים', 'איתור'}
          .contains(t))
      .toSet();
  _note('$label: nameWidget=$nameShown hasGemara=${texts.contains('גמרא ברכות')} '
      'indexingTexts=$busy progress=${find.byType(LinearProgressIndicator).evaluate().length} '
      'rail=$rail exception=${tester.takeException()}');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

Future<void> _resize(WidgetTester tester, double w, double h) async {
  await windowManager.setSize(Size(w, h));
  await windowManager.setPosition(Offset.zero);
  await _pumpFor(tester, const Duration(seconds: 3));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('workspace name in the top bar (#7033)', timeout: Timeout.none, (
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
    _note('lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final workspaces = ctx.read<WorkspaceBloc>();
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

    // Two workspaces: "גמרא ברכות" (active) and "שיעור ערב".
    await _waitUntil(tester, () => workspaces.state.activeWorkspace != null);
    final activeId = workspaces.state.activeWorkspace!.id;
    for (final w in [...workspaces.state.workspaces]) {
      if (w.id != activeId) workspaces.add(RemoveWorkspace(w.id));
    }
    await _pumpFor(tester, const Duration(seconds: 1));
    workspaces.add(RenameWorkspace(workspaceId: activeId, newName: 'גמרא ברכות'));
    workspaces.add(
      const AddWorkspace(name: 'שיעור ערב', tabs: [], currentTabIndex: 0),
    );
    await _waitUntil(tester, () => workspaces.state.workspaces.length == 2);
    _note('workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()} '
        'active=${workspaces.state.activeWorkspace?.name}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    TextBook text(String title) => books.firstWhere((b) => b.title == title);
    for (final t in ['ברכות', 'שבת', 'עירובין', 'פסחים', 'יומא']) {
      tabs.add(AddTab(TextBookTab(book: text(t), index: 0, commentators: const [])));
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    await _resize(tester, 1280, 800);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 15));
    await _shot(tester, 'wide_reading');

    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 4));
    await _shot(tester, 'wide_library');

    await _resize(tester, 700, 800);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 4));
    await _shot(tester, 'medium_reading');

    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
