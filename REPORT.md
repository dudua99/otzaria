DONE

# 7730 real-app shots — Ubuntu 24.04 native, Xvfb 1920x1080 + openbox, window 1280x800 DPR1, Flutter 3.50.1, Rust 1.99.0, WPE 2.48.7 (+lunar libicu72/libavif15/libdav1d6, libjpeg62 from libjpeg-turbo 2.1.5), library v42-20261206004418 (no search index; indexing cancelled), LANG he_IL.UTF-8, Hebrew UI

before = upstream/dev 796a8aa69; after = same + 53444a19a (fix, cherry-picked as 9dae467e5); one worktree, only lib/ swapped. Images NOT opened; state verified from the widget-tree log and pixel diffs.

## Pixel diff (compare -fuzz 10%, AE + bbox)
```
about AE=86 bbox=11x12++492++410
system_tour AE=174 bbox=19x20++890++118
tour_card AE=318 bbox=101x227++807++118
about_dark AE=89 bbox=11x12++492++410
system_tour_dark AE=177 bbox=19x20++890++118
tour_card_dark AE=324 bbox=101x227++807++118
```
about: divider icon rect (from tree) 490.5,408.5–504.5,422.5 = the diff bbox. system_tour: the tour row icon. tour_card: tour row icon + card icon.

## [SHOTS] log — before
```
phase=before lib=/root/.local/share/otzaria/books LANG=he_IL.UTF-8
tap "אודות" candidates=1
quote found=1
quote rect=Rect.fromLTRB(363.2, 439.5, 631.8, 468.5) dividerIcon=1 rect=Rect.fromLTRB(490.5, 408.5, 504.5, 422.5)
before/about navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=1 book=0 lightbulb=0 tourCards=0 indexing=0 progress=0 snack=0 dialogs=0
ready about window=1280x800
tap "מערכת" candidates=1
tour tile found=1
before/system_tour navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=2 book=0 lightbulb=0 tourCards=0 indexing=0 progress=0 snack=0 dialogs=0
ready system_tour window=1280x800
before/tour_card navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=3 book=0 lightbulb=0 tourCards=1 indexing=0 progress=0 snack=0 dialogs=0
ready tour_card window=1280x800
tour cards after skip: 0
tap "אודות" candidates=1
quote found=1
quote rect=Rect.fromLTRB(363.2, 439.5, 631.8, 468.5) dividerIcon=1 rect=Rect.fromLTRB(490.5, 408.5, 504.5, 422.5)
before/about_dark navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=1 book=0 lightbulb=0 tourCards=0 indexing=0 progress=0 snack=0 dialogs=0
ready about_dark window=1280x800
tap "מערכת" candidates=1
tour tile found=1
before/system_tour_dark navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=2 book=0 lightbulb=0 tourCards=0 indexing=0 progress=0 snack=0 dialogs=0
ready system_tour_dark window=1280x800
before/tour_card_dark navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=3 book=0 lightbulb=0 tourCards=1 indexing=0 progress=0 snack=0 dialogs=0
ready tour_card_dark window=1280x800
tour cards after skip: 0
```
## [SHOTS] log — after
```
phase=after lib=/root/.local/share/otzaria/books LANG=he_IL.UTF-8
tap "אודות" candidates=1
quote found=1
quote rect=Rect.fromLTRB(363.2, 439.5, 631.8, 468.5) dividerIcon=1 rect=Rect.fromLTRB(490.5, 408.5, 504.5, 422.5)
after/about navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=0 book=1 lightbulb=0 tourCards=0 indexing=0 progress=0 snack=0 dialogs=0
ready about window=1280x800
tap "מערכת" candidates=1
tour tile found=1
after/system_tour navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=1 book=0 lightbulb=1 tourCards=0 indexing=0 progress=0 snack=0 dialogs=0
ready system_tour window=1280x800
after/tour_card navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=1 book=0 lightbulb=2 tourCards=1 indexing=0 progress=0 snack=0 dialogs=0
ready tour_card window=1280x800
tour cards after skip: 0
tap "אודות" candidates=1
quote found=1
quote rect=Rect.fromLTRB(363.2, 439.5, 631.8, 468.5) dividerIcon=1 rect=Rect.fromLTRB(490.5, 408.5, 504.5, 422.5)
after/about_dark navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=0 book=1 lightbulb=0 tourCards=0 indexing=0 progress=0 snack=0 dialogs=0
ready about_dark window=1280x800
tap "מערכת" candidates=1
tour tile found=1
after/system_tour_dark navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=1 book=0 lightbulb=1 tourCards=0 indexing=0 progress=0 snack=0 dialogs=0
ready system_tour_dark window=1280x800
after/tour_card_dark navRail={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} sparkle=1 book=0 lightbulb=2 tourCards=1 indexing=0 progress=0 snack=0 dialogs=0
ready tour_card_dark window=1280x800
tour cards after skip: 0
```
## watch.log
```
23:13:04 watching /root/shots/s_before
23:13:51 captured about wid=8388611 size=1280x800
23:13:58 captured system_tour wid=8388611 size=1280x800
23:14:06 captured tour_card wid=8388611 size=1280x800
23:14:22 captured about_dark wid=8388611 size=1280x800
23:14:30 captured system_tour_dark wid=8388611 size=1280x800
23:14:37 captured tour_card_dark wid=8388611 size=1280x800
23:14:41 finished
23:14:43 watching /root/shots/s_after
23:15:32 captured about wid=8388611 size=1280x800
23:15:39 captured system_tour wid=8388611 size=1280x800
23:15:47 captured tour_card wid=8388611 size=1280x800
23:16:03 captured about_dark wid=8388611 size=1280x800
23:16:11 captured system_tour_dark wid=8388611 size=1280x800
23:16:19 captured tour_card_dark wid=8388611 size=1280x800
23:16:22 finished
```
## PNGs
```
after_about.png 1280x800
after_about_dark.png 1280x800
after_system_tour.png 1280x800
after_system_tour_dark.png 1280x800
after_tour_card.png 1280x800
after_tour_card_dark.png 1280x800
before_about.png 1280x800
before_about_dark.png 1280x800
before_system_tour.png 1280x800
before_system_tour_dark.png 1280x800
before_tour_card.png 1280x800
before_tour_card_dark.png 1280x800
cmp_about.png 1280x1600
cmp_about_dark.png 1280x1600
cmp_system_tour.png 1280x1600
cmp_system_tour_dark.png 1280x1600
cmp_tour_card.png 1280x1600
cmp_tour_card_dark.png 1280x1600
crop_about.png 1448x264
crop_about_dark.png 1448x264
crop_system_tour.png 1688x164
crop_system_tour_dark.png 1688x164
crop_tour_card.png 2088x604
crop_tour_card_dark.png 2088x604
```
## Notes
- First runs: Settings.setValue before app.main asserted (removed); TourCubit is not above App (read from the tour row's context); the tour card was not closed by Escape (TourCubit.skip()); first About shots were byte-identical because the quote divider was outside the captured area — re-run with Scrollable.ensureVisible(alignment 0.5) and rect logging (the shots above are from the re-run).
- sparkle count 1 on system_tour after = the unchanged 'מה חדש בגרסת הספרייה' button.

## Test file (integration_test/shots_7730_test.dart, local only)
```dart
// Local-only helper for the #7730 real-app screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tour/widgets/tour_tooltip_card.dart';
import 'package:otzaria_icons/otzaria_icons.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void _state(String name) {
  int n(Finder f) => f.evaluate().length;
  final he = {for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות']) l: n(find.text(l))};
  _note('$name navRail=$he sparkle=${n(find.byIcon(FluentIcons.sparkle_24_regular))} '
      'book=${n(find.byIcon(OtzariaIcons.book_24_regular))} lightbulb=${n(find.byIcon(FluentIcons.lightbulb_24_regular))} '
      'tourCards=${n(find.byType(TourTooltipCard))} indexing=${n(find.textContaining('אינדוקס'))} '
      'progress=${n(find.byType(CircularProgressIndicator)) + n(find.byType(LinearProgressIndicator))} '
      'snack=${n(find.byType(SnackBar))} dialogs=${n(find.byType(Dialog))}');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state('$_phase/$name');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

Future<void> _tapText(WidgetTester tester, String text) async {
  final f = find.text(text);
  _note('tap "$text" candidates=${f.evaluate().length}');
  await tester.ensureVisible(f.first);
  await _pumpFor(tester, const Duration(milliseconds: 600));
  await tester.tap(f.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 2));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('7730 shots', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase lib=$libPath LANG=${Platform.environment['LANG']}');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 10));
    try {
      ctx.read<IndexingBloc>().add(CancelIndexing());
    } catch (e) {
      _note('cancel indexing failed $e');
    }
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    for (final dark in [false, true]) {
      final suffix = dark ? '_dark' : '';
      ctx.read<SettingsBloc>().add(const UpdateFollowSystemTheme(false));
      ctx.read<SettingsBloc>().add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.settings));
      await _pumpFor(tester, const Duration(seconds: 3));
      await _tapText(tester, 'אודות');
      final quote = find.text('זֶה הַכּוֹתֵב סְפָרִים וּמַשְׁאִילָן לַאֲחֵרִים');
      _note('quote found=${quote.evaluate().length}');
      await Scrollable.ensureVisible(tester.element(quote.first), alignment: 0.5);
      await _pumpFor(tester, const Duration(seconds: 2));
      final divIcon = find.byWidgetPredicate((w) => w is Icon && w.size == 14 &&
          (w.icon == FluentIcons.sparkle_24_regular || w.icon == OtzariaIcons.book_24_regular));
      _note('quote rect=${tester.getRect(quote.first)} dividerIcon=${divIcon.evaluate().length} '
          'rect=${divIcon.evaluate().isEmpty ? null : tester.getRect(divIcon.first)}');
      await _shot(tester, 'about$suffix');

      await _tapText(tester, 'מערכת');
      final tile = find.text('סיור מודרך להכרת התוכנה');
      _note('tour tile found=${tile.evaluate().length}');
      await tester.ensureVisible(tile.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      await _shot(tester, 'system_tour$suffix');

      final tourCubit = tester.element(tile.first).read<TourCubit>();
      await tourCubit.restart(libraryLoaded: true);
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, 'tour_card$suffix');
      await tourCubit.skip();
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('tour cards after skip: ${find.byType(TourTooltipCard).evaluate().length}');
      await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    }
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
```
