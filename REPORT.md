DONE

# 7150s — real-app shots for 7150s13

Environment: same machine/setup as prbody/7117s-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libs, Xvfb+openbox, he_IL, v41 seforim.db, window 1280x800, DPR 1).
BEFORE = upstream/dev 6f0668b34; AFTER = 3f3c8e5c9 + 0319b9f5b cherry-picked (local 8644f7fc7, 8e6c63f8d).

## [SHOTS] log — BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
companion of "ברכות": ברכות
companion of "ספר אישי": null
personal page context menu: [[חיפוש (disabled) | העתקה (disabled) | הערה], ---, חיפוש בספר, מפרשים, קישורים (disabled), ---, הוסף סימניה לעמוד זה]
personal "פתח כרטיסיית מפרשים": count=1 enabled=[true] visibleByTooltip=1
personal indexing texts: []
personal menu "מפרשים" texts on screen=1
ready personal_menu window=1280x800
ready personal_toolbar window=1280x800
control_berakhot page context menu: [[חיפוש (disabled) | העתקה (disabled) | הערה], ---, חיפוש בספר, מפרשים, קישורים, ---, הוסף סימניה לעמוד זה]
control_berakhot "פתח כרטיסיית מפרשים": count=1 enabled=[true] visibleByTooltip=1
control_berakhot indexing texts: []
control_berakhot menu "מפרשים" texts on screen=1
ready control_berakhot_menu window=1280x800
ready control_berakhot_toolbar window=1280x800
finished
11:00:54 watching /tmp/shots_before7150
11:01:46 captured personal_menu wid=8388611 size=1280x800
11:01:51 captured personal_toolbar wid=8388611 size=1280x800
11:02:06 captured control_berakhot_menu wid=8388611 size=1280x800
11:02:10 captured control_berakhot_toolbar wid=8388611 size=1280x800
11:02:12 finished
```

## [SHOTS] log — AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
companion of "ברכות": ברכות
companion of "ספר אישי": null
personal page context menu: [[חיפוש (disabled) | העתקה (disabled) | הערה], ---, חיפוש בספר, מפרשים (disabled), קישורים (disabled), ---, הוסף סימניה לעמוד זה]
personal "פתח כרטיסיית מפרשים": count=1 enabled=[false] visibleByTooltip=1
personal indexing texts: []
personal menu "מפרשים" texts on screen=1
ready personal_menu window=1280x800
ready personal_toolbar window=1280x800
control_berakhot page context menu: [[חיפוש (disabled) | העתקה (disabled) | הערה], ---, חיפוש בספר, מפרשים, קישורים, ---, הוסף סימניה לעמוד זה]
control_berakhot "פתח כרטיסיית מפרשים": count=1 enabled=[true] visibleByTooltip=1
control_berakhot indexing texts: []
control_berakhot menu "מפרשים" texts on screen=1
ready control_berakhot_menu window=1280x800
ready control_berakhot_toolbar window=1280x800
finished
11:02:12 watching /tmp/shots_after7150
11:03:06 captured personal_menu wid=8388611 size=1280x800
11:03:11 captured personal_toolbar wid=8388611 size=1280x800
11:03:26 captured control_berakhot_menu wid=8388611 size=1280x800
11:03:30 captured control_berakhot_toolbar wid=8388611 size=1280x800
11:03:32 finished
```

## PNGs (qa-shots/7150-real 20aa38584)
- after_control_berakhot_menu.png 1280x800
- after_control_berakhot_toolbar.png 1280x800
- after_personal_menu.png 1280x800
- after_personal_toolbar.png 1280x800
- before_control_berakhot_menu.png 1280x800
- before_control_berakhot_toolbar.png 1280x800
- before_personal_menu.png 1280x800
- before_personal_toolbar.png 1280x800
- compare_control_berakhot_menu.png 2560x800
- compare_control_berakhot_toolbar.png 2560x800
- compare_personal_menu.png 2560x800
- compare_personal_toolbar.png 2560x800

## Not as planned
- First run right-clicked the tab-bar context region (first AppContextMenuRegion); the test now picks the region whose menu has 'מפרשים' (the page).

## Test file (integration_test/shots_7150_test.dart, local only)
```dart
// Local-only helper for the #7150 screenshots (never committed).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:otzaria/widgets/navigation/responsive_action_bar.dart';
import 'package:pdf/widgets.dart' as pw;
import '../test/test_helpers/context_menu_description.dart';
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




/// אזור ההקשר של עמוד ה-PDF: זה שבתפריט שלו יש "מפרשים".
Finder? _pageRegion(WidgetTester tester) {
  final all = find.byType(AppContextMenuRegion);
  for (var i = 0; i < all.evaluate().length; i++) {
    final f = all.at(i);
    final r = tester.widget<AppContextMenuRegion>(f);
    final lines = describeContextMenu(
      r.menuBuilder(tester.element(f), tester.getCenter(f)),
    );
    if (lines.any((l) => l.startsWith('מפרשים'))) return f;
  }
  return null;
}

void _logState(WidgetTester tester, String phase) {
  final page = _pageRegion(tester);
  if (page != null) {
    final r = tester.widget<AppContextMenuRegion>(page);
    final lines = describeContextMenu(
      r.menuBuilder(tester.element(page), tester.getCenter(page)),
    );
    _note('$phase page context menu: ${lines.where((l) => !l.startsWith(' ')).toList()}');
  } else {
    _note('$phase page context menu region: absent');
  }
  final openTab = [
    for (final bar in tester.widgetList<ResponsiveActionBar>(
      find.byType(ResponsiveActionBar),
    ))
      for (final action in bar.actions)
        if (action.tooltip == 'פתח כרטיסיית מפרשים') action,
  ];
  _note('$phase "פתח כרטיסיית מפרשים": count=${openTab.length} '
      'enabled=${openTab.map((a) => a.onPressed != null).toList()} '
      'visibleByTooltip=${find.byTooltip('פתח כרטיסיית מפרשים').evaluate().length}');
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

  testWidgets('pdf without commentators (#7150)', timeout: Timeout.none, (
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
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    Future<File> makePdf(String name, String text) async {
      final f = File('/root/shots/pdf7150/$name.pdf');
      f.parent.createSync(recursive: true);
      final doc = pw.Document()
        ..addPage(pw.Page(build: (_) => pw.Center(child: pw.Text(text))));
      await f.writeAsBytes(await doc.save());
      return f;
    }

    final personal = await makePdf('ספר אישי', 'personal PDF page');
    final shas = await makePdf('ברכות', 'Berakhot PDF page (control)');
    _note('companion of "ברכות": ${library.getCompanionBook(PdfBook(title: 'ברכות', path: shas.path), TextBook)?.title}');
    _note('companion of "ספר אישי": ${library.getCompanionBook(PdfBook(title: 'ספר אישי', path: personal.path), TextBook)?.title}');

    Future<void> openPdf(String title, File file, String name) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tabs.add(AddTab(
        PdfBookTab(book: PdfBook(title: title, path: file.path), pageNumber: 1),
      ));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 8));
      _logState(tester, name);
      // לחיצה ימנית אמיתית על העמוד: תפריט ההקשר.
      final page = _pageRegion(tester)!;
      final at = tester.getCenter(page);
      await tester.tapAt(at, buttons: kSecondaryMouseButton, kind: PointerDeviceKind.mouse);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('$name menu "מפרשים" texts on screen=${find.text('מפרשים').evaluate().length}');
      await _shot(tester, '${name}_menu');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 1));
      await _shot(tester, '${name}_toolbar');
    }

    await openPdf('ספר אישי', personal, 'personal');
    await openPdf('ברכות', shas, 'control_berakhot');

    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
