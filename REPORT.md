DONE

# 6967b — real-app shots

Environment: Ubuntu 24.04 native (x86_64, 4 cpu), Flutter 3.50.1, rustc 1.100.1, WPE 2.48.7 SDK (+ lunar libicu72/libavif15/libdav1d6, libjpeg.so.62 from libjpeg-turbo 2.1.5 WITH_SIMD=OFF), Xvfb 1920x1080 + openbox, he_IL.UTF-8, RUST_BACKTRACE unset, DPR 1, window 1280x800.
Library: v43-20261212161059 seforim-schema7.db (parts 000+001, decompressed; same DB Y-PLONI measured on) — deviation from v41 on purpose. No prebuilt index (indexing toast visible in the BEFORE hover shot; none in AFTER).
BEFORE = upstream/dev 04dd3bb51; AFTER = 013a07d9e + cceed66df cherry-picked onto it (ec0419e48, 011e9a13b).

## PNGs (qa-shots/6967-real2 2eca9dccc; qa-shots/6967-real already existed from #7309)
- after_hover.png 1280x800
- after_opened.png 1280x800
- before_hover.png 1280x800
- before_opened.png 1280x800
- compare_hover.png 2560x800
- compare_opened.png 2560x800

## [SHOTS] BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
book=רש"י על עירובין line779=<h2>דף יז:</h2> line780 links=[עירובין:611/SOURCE/p2]
linked heading widgets: 1
heading paragraphs: 3
heading point=Offset(1123.0, 158.8)
previews: 1
preview link עירובין index2=611 index2End=null (0-based 610–610) chars=143
preview starts: דְּאִית לֵיהּ קוֹבְרִין, דְּתַנְיָא: אֵיזֶהוּ מֵת מִצְוָה? כ
preview ends: ין. קוֹרֵא וַאֲחֵרִים עוֹנִין אוֹתוֹ — אֵין זֶה מֵת מִצְוָה.
hover indexing texts: [אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=0
ready hover window=1280x800
tabs: [רש"י על עירובין, עירובין] current=עירובין
opened עירובין index=610 selected=610
opened indexing texts: [אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=0
ready opened window=1280x800
finished
08:16:53 watching /tmp/shots_before
08:20:25 captured hover wid=8388611 size=1280x800
08:20:40 captured opened wid=8388611 size=1280x800
08:20:42 finished
```
## [SHOTS] AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
book=רש"י על עירובין line779=<h2>דף יז:</h2> line780 links=[עירובין:611/SOURCE/p2]
linked heading widgets: 1
heading paragraphs: 3
heading point=Offset(1123.0, 158.8)
previews: 1
preview link עירובין index2=611 index2End=630 (0-based 610–629) chars=2615
preview starts: דְּאִית לֵיהּ קוֹבְרִין, דְּתַנְיָא: אֵיזֶהוּ מֵת מִצְוָה? כ
preview ends: ְּהֵא פָּרָה רֹאשָׁהּ וְרוּבָּהּ בִּפְנִים וְשׁוֹתָה.מוּתָּר
hover indexing texts: [] progress=0
ready hover window=1280x800
tabs: [רש"י על עירובין, עירובין] current=עירובין
opened עירובין index=610 selected=610
opened indexing texts: [] progress=0
ready opened window=1280x800
finished
08:21:00 watching /tmp/shots_after
08:22:56 captured hover wid=8388611 size=1280x800
08:23:09 captured opened wid=8388611 size=1280x800
08:23:12 finished
```
## Test file (local only, integration_test/shots_6967_test.dart)
```dart
// Local-only helper for the #6967 screenshots (never committed).

import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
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
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/misc/link_context_menu_entry.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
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
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('$name indexing texts: $busy progress=${find.byType(LinearProgressIndicator).evaluate().length}');
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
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

  testWidgets('daf heading link (#6967)', timeout: Timeout.none, (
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
    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    ctx.read<SettingsBloc>().add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'רש"י על עירובין',
    );
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: book, index: 779, commentators: const []);
    tabs.add(AddTab(tab));
    await _waitUntil(
      tester,
      () =>
          tab.bloc.state is TextBookLoaded &&
          (tab.bloc.state as TextBookLoaded).isContentLineLoaded(800),
    );
    await _pumpFor(tester, const Duration(seconds: 5));
    final state = tab.bloc.state as TextBookLoaded;
    _note('book=${state.book.title} line779=${state.content[779]} line780 links=${[for (final l in state.linksByLine[781] ?? const []) '${l.path2}:${l.index2}/${l.connectionType}/p${l.baseProvenance}']}');
    final linked = tester
        .widgetList<SmartTextWidget>(find.byType(SmartTextWidget))
        .where(
          (t) =>
              t.text.contains('class="section-source"') &&
              t.text.contains('דף יז:'),
        )
        .toList();
    _note('linked heading widgets: ${linked.length}');
    final paragraph = tester.allRenderObjects
        .whereType<RenderParagraph>()
        .where((p) => p.text.toPlainText().trim() == 'דף יז:')
        .toList();
    _note('heading paragraphs: ${paragraph.length}');
    final box = paragraph.first.getBoxesForSelection(
      const TextSelection(baseOffset: 0, extentOffset: 6),
    ).first;
    final point = paragraph.first.localToGlobal(box.toRect().center);
    _note('heading point=$point');
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(5, 5));
    await mouse.moveTo(point);
    await _pumpFor(tester, const Duration(seconds: 4));
    final previews = find.byType(LinkHoverPreviewContent).evaluate().toList();
    _note('previews: ${previews.length}');
    if (previews.isNotEmpty) {
      final link = (previews.first.widget as LinkHoverPreviewContent).link;
      final content = await link.content;
      final plain = content.replaceAll(RegExp(r'<[^>]*>'), '');
      _note('preview link ${link.path2} index2=${link.index2} index2End=${link.index2End} (0-based ${link.index2 - 1}–${(link.index2End ?? link.index2) - 1}) chars=${plain.length}');
      _note('preview starts: ${plain.substring(0, plain.length.clamp(0, 60))}');
      _note('preview ends: ${plain.substring((plain.length - 60).clamp(0, plain.length))}');
    }
    await _shot(tester, 'hover');
    await mouse.down(point);
    await mouse.up();
    await _pumpFor(tester, const Duration(seconds: 6));
    final tabsState = tabs.state;
    final current = tabsState.tabs[tabsState.currentTabIndex];
    _note('tabs: ${[for (final t in tabsState.tabs) t.title]} current=${current.title}');
    if (current is TextBookTab) {
      await _waitUntil(tester, () => current.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 4));
      _note('opened ${current.book.title} index=${current.index} selected=${(current.bloc.state as TextBookLoaded).selectedIndex}');
    }
    await _shot(tester, 'opened');
    await mouse.removePointer();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
