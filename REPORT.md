DONE
Real-app shots for #8581 (QA draft8581).
Environment: Ubuntu 24.04.5 native x86_64, nproc 4, Flutter 3.50.1, Rust (rustup preinstalled), WPE SDK 2.48.7 + libicu72/libavif15/libdav1d6 (lunar) + libjpeg.so.62 (libjpeg-turbo 2.1.5) per SHOTS.md. Xvfb 1920x1080, openbox, LANG he_IL.UTF-8.
BEFORE = upstream/dev aa70ad07f. AFTER = 668a89744 07c47d754 abdc03e3a cherry-picked onto aa70ad07f (local ce21b3374; the QA commit 5f1f4d37f only touches tests).
Library v41-20261126162443 (seforim-schema7.db, sha256 verified), no search index. Window 1280x800, DPR 1.0. Report drafts deleted at start of each phase.
PNGs (qa-shots/draft8581-real @ 720fa193533798c5b525224ec98c1dab1a5f7eb5, all 1280x800 except compare 2560x800):
before_form, before_after_save, before_settings_drafts, after_form, after_after_save, after_settings_drafts, compare_after_save (left before, right after).

## [SHOTS] before
lib=/root/.local/share/otzaria/books
drafts at start=0
dpr=1.0 locale=he_IL
book state=TextBookLoaded
rail [ספרייה=1, חיפוש=1, הגדרות=1]
dialog=1 detailsField=1 saveDraft=1
detailsField now=1
ready form window=1280x800 indexing=0 progress=0
after save: dialog=0 notice=0 texts=[]
ready after_save window=1280x800 indexing=0 progress=0
settings: "מערכת"=2
  "מערכת" at Rect.fromLTRB(1019.0, 351.0, 1151.0, 367.0)
  "מערכת" at Rect.fromLTRB(232.6, 330.0, 274.4, 350.0)
system tab built=1
drafts heading=1 reports card=1
drafts heading rect=Rect.fromLTRB(83.5, 108.0, 911.5, 132.0)
continue buttons=1 book title=1
ready settings_drafts window=1280x800 indexing=0 progress=0
finished
## watch before
13:07:32 watching /tmp/w/shots_before
13:08:30 captured form wid=8388611 size=1280x800
13:08:32 captured after_save wid=8388611 size=1280x800
13:08:47 captured settings_drafts wid=8388611 size=1280x800
13:08:47 finished
## [SHOTS] after
lib=/root/.local/share/otzaria/books
drafts at start=0
dpr=1.0 locale=he_IL
book state=TextBookLoaded
rail [ספרייה=1, חיפוש=1, הגדרות=1]
dialog=1 detailsField=1 saveDraft=1
detailsField now=1
ready form window=1280x800 indexing=0 progress=0
after save: dialog=0 notice=1 texts=[הטיוטה נשמרה. אפשר להמשיך אותה בהגדרות › מערכת › דיווחים.]
ready after_save window=1280x800 indexing=0 progress=0
settings: "מערכת"=2
  "מערכת" at Rect.fromLTRB(1019.0, 351.0, 1151.0, 367.0)
  "מערכת" at Rect.fromLTRB(232.6, 330.0, 274.4, 350.0)
system tab built=1
drafts heading=1 reports card=1
drafts heading rect=Rect.fromLTRB(83.5, 108.0, 911.5, 132.0)
continue buttons=1 book title=1
ready settings_drafts window=1280x800 indexing=0 progress=0
finished
## watch after
13:08:51 watching /tmp/w/shots_after
13:10:50 captured form wid=8388611 size=1280x800
13:10:51 captured after_save wid=8388611 size=1280x800
13:11:06 captured settings_drafts wid=8388611 size=1280x800
13:11:07 finished

Not as planned: two earlier BEFORE runs while building the harness (settings navigation, then draft cleanup); only the last BEFORE is used. No FLUTTER ERROR lines.

## harness (integration_test/shots_8581_test.dart, local only)
```dart
// Local-only harness for the #8581 real-app screenshots (never committed).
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
import 'package:otzaria/reports/repository/report_draft_store.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/tabs/system_settings_tab.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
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

int _count(Finder f) => f.evaluate().length;

Future<void> _shot(WidgetTester tester, String name, {bool settle = true}) async {
  if (settle) await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'indexing=${_count(find.textContaining('אינדוקס'))} '
    'progress=${_count(find.byType(LinearProgressIndicator)) + _count(find.byType(CircularProgressIndicator))}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('shots 8581', timeout: Timeout.none, (tester) async {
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
      SettingsRepository.keyErrorReportSenderEmail,
      'reader@example.com',
    );
    final libPath = await AppPaths.getLibraryPath();
    _note('lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    // Same start for both phases: no report drafts from an earlier run.
    for (final d in await ReportDraftStore.instance.list()) {
      await ReportDraftStore.instance.delete(d.id);
    }
    _note('drafts at start=${(await ReportDraftStore.instance.list()).length}');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 1));
    final mq = MediaQuery.of(tester.element(find.byType(App)));
    _note('dpr=${mq.devicePixelRatio} locale=${Localizations.maybeLocaleOf(tester.element(find.byType(Scaffold).first))}');

    final book = library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == 'בראשית');
    final tab = TextBookTab(book: book, index: 0, commentators: const []);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 40; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded) break;
    }
    await _pumpFor(tester, const Duration(seconds: 5));
    final st = tab.bloc.state;
    _note('book state=${st.runtimeType}');
    final rail = [
      for (final l in ['ספרייה', 'חיפוש', 'הגדרות'])
        '$l=${_count(find.text(l))}',
    ];
    _note('rail $rail');
    if (st is! TextBookLoaded) {
      _note('ABORT: book not loaded');
      exit(4);
    }
    // As the reader's "report a mistake" action does: the first verse.
    final screenCtx = tester.element(find.byType(Scaffold).last);
    final opening = ErrorReportHelper.showErrorReportDialog(
      context: screenCtx,
      selectedText: 'בְּרֵאשִׁית בָּרָא אֱלֹהִים',
      state: st,
      fontSize: st.fontSize,
      bookTitle: st.book.title,
      savedSelectedIndex: 1,
    );
    await _waitUntil(
      tester,
      () => _count(find.byType(TabbedReportDialog)) > 0,
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    final details = find.byKey(const ValueKey('report-details-field'));
    _note('dialog=${_count(find.byType(TabbedReportDialog))} detailsField=${_count(details)} '
        'saveDraft=${_count(find.byKey(const ValueKey('book-report-save-draft')))}');
    if (_count(details) == 0) {
      // The form may open in another mode: pick free text.
      final free = find.textContaining('טקסט חופשי');
      _note('free-text choices=${_count(free)}');
      if (_count(free) > 0) {
        await tester.tap(free.first);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
    }
    _note('detailsField now=${_count(details)}');
    await tester.enterText(details.first, 'חסרה מילה בפסוק הראשון');
    await _pumpFor(tester, const Duration(seconds: 2));
    await _shot(tester, 'form');
    final save = find.byKey(const ValueKey('book-report-save-draft'));
    await tester.ensureVisible(save);
    await tester.tap(save);
    // The notice stays 3 seconds: capture without waiting.
    await _waitUntil(
      tester,
      () => _count(find.byType(TabbedReportDialog)) == 0,
      timeout: const Duration(seconds: 20),
    );
    await _pumpFor(tester, const Duration(milliseconds: 400));
    final notice = find.textContaining('הטיוטה נשמרה');
    _note('after save: dialog=${_count(find.byType(TabbedReportDialog))} notice=${_count(notice)} '
        'texts=${[for (final e in notice.evaluate()) (e.widget as Text).data]}');
    await _shot(tester, 'after_save', settle: false);
    await opening;
    await _pumpFor(tester, const Duration(seconds: 4));

    // Where the message points: Settings › System › Reports › report drafts.
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 3));
    final system = find.text('מערכת');
    _note('settings: "מערכת"=${_count(system)}');
    for (final e in system.evaluate()) {
      _note('  "מערכת" at ${tester.getRect(find.byWidget(e.widget).first)}');
    }
    await tester.tap(system.first);
    await _pumpFor(tester, const Duration(seconds: 4));
    final tabView = find.byType(SystemSettingsTab);
    _note('system tab built=${_count(tabView)}');
    final drafts = find.text('טיוטות דיווחים');
    if (_count(tabView) > 0) {
      final scrollable = find
          .descendant(of: tabView, matching: find.byType(Scrollable))
          .first;
      for (var i = 0; i < 60 && _count(drafts) == 0; i++) {
        await tester.drag(scrollable, const Offset(0, -200));
        await _pumpFor(tester, const Duration(milliseconds: 300));
      }
    }
    _note('drafts heading=${_count(drafts)} reports card=${_count(find.text('דיווחים'))}');
    if (_count(drafts) > 0) {
      await tester.ensureVisible(drafts.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      final r = tester.getRect(drafts.first);
      _note('drafts heading rect=$r');
    }
    _note('continue buttons=${_count(find.text('המשך עריכה'))} book title=${_count(find.textContaining('בראשית'))}');
    await _shot(tester, 'settings_drafts');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
