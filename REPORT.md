DONE
# 6986 real-app run
Env: Ubuntu 24.04.5 (cloud, native, no chroot), 4 cores, 15 GB. Flutter 3.50.1, Rust stable (rustup update), WPE SDK 2.48.7 plus the lunar sonames and libjpeg.so.62 per SHOTS.md. Xvfb :99 1920x1080x24 + openbox, LANG=he_IL.UTF-8.
Library: SeforimLibrary v42-20261206004418, seforim-schema7.db (part sha256 7491237e…/2f044e6c… verified against build_provenance.json). No search index.
BEFORE = upstream/dev ea86a4da06. AFTER = fix/page-shape-mishna-6986 d64d868540 (= dev + 2 commits). Window 1536x864, DPR 1.
Probe/shot test (local only): integration_test/shots_6986_test.dart (below). SCENARIO=clean: no saved settings. SCENARIO=bavli_seder: Bavli Nazir's columns saved for parseCategories('תלמוד בבלי, סדר נשים').last, then Mishnah Nazir opened in page shape.

## clean (dev)
[SHOTS] paths lib=/root/.local/share/otzaria/books scenario=clean
[SHOTS] books 8300
[SHOTS] book: משנה נזיר cat=משנה, סדר נשים he=null
[SHOTS] loaded he=משנה, סדר נשים commentatorsLoaded=true
[SHOTS] available=[בועז על משנה נזיר, ברטנורא על משנה נזיר, הון עשיר על משנה נזיר, יכין נזיר, לחם שמים על משנה נזיר, מלאכת שלמה על משנה נזיר, עיקר תוספות יום טוב על משנה נזיר, רמב"ם על משנה נזיר, רש״ש על משנה נזיר, תוספות יום טוב על משנה נזיר, תוספות רבי עקיבא איגר על משנה נזיר]
[SHOTS] active category=null
[SHOTS] stored=null
[SHOTS] defaults={right: תוספות יום טוב על משנה נזיר, left: ברטנורא על משנה נזיר, bottom: יכין נזיר, bottomRight: null} vis={left: true, right: true, bottom: true, bottomRight: true}
[SHOTS] page shape screens=1
[SHOTS] page texts=[ברטנורא על משנה נזיר, תוספות יום טוב על משנה נזיר, יכין נזיר]
[SHOTS] ready 1_page_shape window=1536x864 progress=1 indexText=2
[SHOTS] ready 2_settings window=1536x864 progress=1 indexText=2
[SHOTS] finished
## bavli_seder BEFORE (dev)
[SHOTS] paths lib=/root/.local/share/otzaria/books scenario=bavli_seder
[SHOTS] books 8300
[SHOTS] book: משנה נזיר cat=משנה, סדר נשים he=null
[SHOTS] saved Bavli config to category key "סדר נשים"
[SHOTS] loaded he=משנה, סדר נשים commentatorsLoaded=true
[SHOTS] available=[בועז על משנה נזיר, ברטנורא על משנה נזיר, הון עשיר על משנה נזיר, יכין נזיר, לחם שמים על משנה נזיר, מלאכת שלמה על משנה נזיר, עיקר תוספות יום טוב על משנה נזיר, רמב"ם על משנה נזיר, רש״ש על משנה נזיר, תוספות יום טוב על משנה נזיר, תוספות רבי עקיבא איגר על משנה נזיר]
[SHOTS] active category=סדר נשים
[SHOTS] stored={left: תוספות, right: רש"י, bottom: null, bottomRight: null}
[SHOTS] defaults={right: תוספות יום טוב על משנה נזיר, left: ברטנורא על משנה נזיר, bottom: יכין נזיר, bottomRight: null} vis={left: true, right: true, bottom: true, bottomRight: true}
[SHOTS] page shape screens=1
[SHOTS] page texts=[תוספות יום טוב על משנה נזיר, בחר מפרש, הסתר טור זה]
[SHOTS] ready 1_page_shape window=1536x864 progress=0 indexText=0
[SHOTS] settings texts=[תוספות יום טוב על משנה נזיר, בחר מפרש, הסתר טור זה, הגדרות תצוגת טורים, הגדרות תצוגה גלובליות, הדגשת פרשנים קשורים תחול על כל הספרים, ספר זה, שולחן עבודה זה, גלובלי, הדגש פרשנים קשורים, הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה, החל את רוחב הטקסט, הגבלת רוחב הטקסט שבהגדרות תחול גם על הדף כולו, בחר מפרשים להצגה, לחץ על סמל העין כדי להציג או להסתיר טור, שמירת בחירת מפרשים, המפרשים והטורים המוסתרים יחולו על כל ספרי "סדר נשים", ספר זה, ספר זה בשולחן, קטגוריה, לשונית זו, בחר קטגוריה, סדר נשים, מפרש ימני, תוספות יום טוב על משנה נזיר, מפרש שמאלי, רש"י, מפרש תחתון, ללא מפרש, מפרש תחתון נוסף, ללא מפרש, גופן ועיצוב מפרשים, גודל גופן מפרשים, 16, גופן מפרשים תחתונים, פרנק-רוהל, איפוס מפרשים]
[SHOTS] ready 2_settings window=1536x864 progress=0 indexText=0
[SHOTS] bavli he=תלמוד בבלי, סדר נשים active=סדר נשים stored={left: תוספות, right: רש"י, bottom: null, bottomRight: null}
[SHOTS] bavli page texts=[]
[SHOTS] ready 3_bavli_nazir window=1536x864 progress=0 indexText=0
[SHOTS] finished
## bavli_seder AFTER (branch)
[SHOTS] paths lib=/root/.local/share/otzaria/books scenario=bavli_seder
[SHOTS] books 8300
[SHOTS] book: משנה נזיר cat=משנה, סדר נשים he=null
[SHOTS] saved Bavli config to category key "תלמוד בבלי, סדר נשים"
[SHOTS] loaded he=משנה, סדר נשים commentatorsLoaded=true
[SHOTS] available=[בועז על משנה נזיר, ברטנורא על משנה נזיר, הון עשיר על משנה נזיר, יכין נזיר, לחם שמים על משנה נזיר, מלאכת שלמה על משנה נזיר, עיקר תוספות יום טוב על משנה נזיר, רמב"ם על משנה נזיר, רש״ש על משנה נזיר, תוספות יום טוב על משנה נזיר, תוספות רבי עקיבא איגר על משנה נזיר]
[SHOTS] active category=null
[SHOTS] stored=null
[SHOTS] defaults={right: תוספות יום טוב על משנה נזיר, left: ברטנורא על משנה נזיר, bottom: יכין נזיר, bottomRight: null} vis={left: true, right: true, bottom: true, bottomRight: true}
[SHOTS] page shape screens=1
[SHOTS] page texts=[ברטנורא על משנה נזיר, תוספות יום טוב על משנה נזיר, יכין נזיר]
[SHOTS] ready 1_page_shape window=1536x864 progress=0 indexText=0
[SHOTS] settings texts=[ברטנורא על משנה נזיר, תוספות יום טוב על משנה נזיר, יכין נזיר, הגדרות תצוגת טורים, הגדרות תצוגה גלובליות, הדגשת פרשנים קשורים תחול על כל הספרים, ספר זה, שולחן עבודה זה, גלובלי, הדגש פרשנים קשורים, הדגשת קטעים בפרשנים הקשורים לשורה שנבחרה, החל את רוחב הטקסט, הגבלת רוחב הטקסט שבהגדרות תחול גם על הדף כולו, בחר מפרשים להצגה, לחץ על סמל העין כדי להציג או להסתיר טור, שמירת בחירת מפרשים, המפרשים והטורים המוסתרים יחולו על "משנה נזיר" בכל שולחנות הע…, ספר זה, ספר זה בשולחן, קטגוריה, לשונית זו, מפרש ימני, ברטנורא על משנה נזיר, מפרש שמאלי, תוספות יום טוב על משנה נזיר, מפרש תחתון, יכין נזיר, מפרש תחתון נוסף, ללא מפרש, גופן ועיצוב מפרשים, גודל גופן מפרשים, 16, גופן מפרשים תחתונים, פרנק-רוהל, איפוס מפרשים]
[SHOTS] ready 2_settings window=1536x864 progress=0 indexText=0
[SHOTS] bavli he=תלמוד בבלי, סדר נשים active=תלמוד בבלי, סדר נשים stored={left: תוספות, right: רש"י, bottom: null, bottomRight: null}
[SHOTS] bavli page texts=[]
[SHOTS] ready 3_bavli_nazir window=1536x864 progress=0 indexText=0
[SHOTS] finished

Not as planned: Bavli 'נזיר' with showPageShapeView:true (+showFixedPageView:false) opened without a PageShapeScreen (integrated fixed-page view), so the Bavli panel was not captured (3_bavli_nazir shots identical md5 — not published).
The reporter's commit 463030539 (0.9.98.3) was not built — dev with clean settings is already fine; the bug needs the stored category key.
PNGs (qa-shots/6986-real): 6986_after_page_shape.png 1536x864; 6986_after_settings.png 1536x864; 6986_before_page_shape.png 1536x864; 6986_before_settings.png 1536x864; 6986_page_shape_side_by_side.png 1536x432; 6986_settings_side_by_side.png 1536x432; 

## shots_6986_test.dart
```dart
// Local-only probe for #6986 (never committed).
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
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_default_commentators.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _scenario = String.fromEnvironment('SCENARIO', defaultValue: 'clean');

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
  final busy = find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final idx = find.textContaining('אינדוקס').evaluate().length;
  _note('ready $name window=${size.width.round()}x${size.height.round()} progress=$busy indexText=$idx');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

List<String> _texts(Finder scope) {
  final out = <String>[];
  for (final e in find.descendant(of: scope, matching: find.byType(Text)).evaluate()) {
    final w = e.widget as Text;
    final s = w.data ?? w.textSpan?.toPlainText() ?? '';
    if (s.trim().isEmpty) continue;
    out.add(s.length > 60 ? '${s.substring(0, 60)}…' : s);
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape mishna nazir (#6986)', timeout: Timeout.none, (tester) async {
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
    _note('paths lib=$libPath scenario=$_scenario');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: wrong library path');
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
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    final books = library.getAllBooks();
    _note('books ${books.length}');
    TextBook text(String title) =>
        books.whereType<TextBook>().firstWhere((b) => b.title == title);
    final nazir = text('משנה נזיר');
    _note('book: ${nazir.title} cat=${nazir.categoryPath} he=${nazir.heCategories}');

    // The category the panel offers last (most specific) for Bavli Nazir.
    final bavliCategory = PageShapeSettingsManager.parseCategories(
      'תלמוד בבלי, סדר נשים',
    ).last;
    Future<void> clearCategoryKeys() async {
      for (final c in ['סדר נשים', 'תלמוד בבלי, סדר נשים', 'משנה, סדר נשים']) {
        await Settings.setValue<String?>('page_shape_category_$c', null);
        await Settings.setValue<String?>('page_shape_category_${c}_hidden_columns', null);
      }
    }
    await clearCategoryKeys();
    if (_scenario == 'bavli_seder') {
      // As if the reader saved Bavli Nazir's columns for the category "סדר נשים".
      await PageShapeSettingsManager.saveConfiguration('נזיר', {
        'left': 'תוספות על נזיר',
        'right': 'רש"י על נזיר',
        'bottom': null,
        'bottomRight': null,
      }, saveToCategory: bavliCategory);
      _note('saved Bavli config to category key "$bavliCategory"');
    }

    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(
      book: nazir,
      index: 5,
      commentators: const [],
      splitedView: false,
      showPageShapeView: true,
    );
    tabs.add(AddTab(tab));
    TextBookLoaded? st;
    for (var i = 0; i < 40; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
      final s = tab.bloc.state;
      if (s is TextBookLoaded && s.commentatorsLoaded && s.book.heCategories != null) {
        st = s;
        break;
      }
    }
    await _pumpFor(tester, const Duration(seconds: 5));
    st = tab.bloc.state as TextBookLoaded;
    _note('loaded he=${st.book.heCategories} commentatorsLoaded=${st.commentatorsLoaded}');
    _note('available=${st.availableCommentators}');
    _note('active category=${PageShapeSettingsManager.getActiveCategory(st.book.heCategories)}');
    _note('stored=${PageShapeSettingsManager.loadConfiguration(st.book.title, heCategories: st.book.heCategories)}');
    final d = await PageShapeDefaultCommentators.getPageShapeDefaults(st.book,
        availableCommentators: st.availableCommentators);
    _note('defaults=${d.commentators} vis=${d.visibility}');
    final screen = find.byType(PageShapeScreen);
    _note('page shape screens=${screen.evaluate().length}');
    _note('page texts=${_texts(screen).take(80).toList()}');
    await _shot(tester, '1_page_shape');

    (tester.widget(screen.first) as PageShapeScreen).openSettingsNotifier?.value++;
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('settings texts=${_texts(find.byType(PageShapeScreen)).where((t) => !t.contains('׃')).take(120).toList()}');
    await _shot(tester, '2_settings');

    if (_scenario == 'bavli_seder') {
      (tester.widget(screen.first) as PageShapeScreen).openSettingsNotifier?.value++;
      await _pumpFor(tester, const Duration(seconds: 2));
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final bavli = TextBookTab(
        book: text('נזיר'),
        index: 5,
        commentators: const [],
        splitedView: false,
        showPageShapeView: true,
        showFixedPageView: false,
      );
      tabs.add(AddTab(bavli));
      for (var i = 0; i < 40; i++) {
        await _pumpFor(tester, const Duration(seconds: 1));
        final s = bavli.bloc.state;
        if (s is TextBookLoaded && s.commentatorsLoaded && s.book.heCategories != null) break;
      }
      await _pumpFor(tester, const Duration(seconds: 5));
      final bs = bavli.bloc.state as TextBookLoaded;
      _note('bavli he=${bs.book.heCategories} active=${PageShapeSettingsManager.getActiveCategory(bs.book.heCategories)} stored=${PageShapeSettingsManager.loadConfiguration(bs.book.title, heCategories: bs.book.heCategories)}');
      _note('bavli page texts=${_texts(find.byType(PageShapeScreen)).take(40).toList()}');
      for (var i = 0; i < 30 && find.byType(PageShapeScreen).evaluate().isEmpty; i++) {
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      _note('bavli screens=${find.byType(PageShapeScreen).evaluate().length} ');
      _note('bavli page texts2=${_texts(find.byType(PageShapeScreen)).take(40).toList()}');
      await _shot(tester, '3_bavli_nazir');
      final bscreen = find.byType(PageShapeScreen);
      if (bscreen.evaluate().isNotEmpty) {
        (tester.widget(bscreen.first) as PageShapeScreen).openSettingsNotifier?.value++;
        await _pumpFor(tester, const Duration(seconds: 3));
        _note('bavli settings texts=${_texts(bscreen).take(60).toList()}');
        await _shot(tester, '4_bavli_settings');
      }
      await clearCategoryKeys();
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
