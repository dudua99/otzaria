// מדידה מקומית של speed55 (לא ל-PR): כמה רכיבים נבנים מחדש בדפדוף עמוד
// בצורת הדף, ומה גורם לזה.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_protection/models/book_protection.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/view/reading_viewport/line_scroll_controller.dart';
import 'package:otzaria/theme/app_seed_colors.dart';
import 'package:otzaria/theme/app_theme_data.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_bloc.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_event.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_state.dart';
import 'package:otzaria/tzurat_hadaf/repository/daf_source_coverage.dart';
import 'package:otzaria/tzurat_hadaf/repository/talmud_daf_fonts.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_strategy.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_view.dart';
import 'package:path/path.dart' as p;

import '../test_helpers/memory_cache_provider.dart';
import '../tzurat_hadaf/talmud_daf_test_support.dart';

void main() {
  setUpAll(() async => Settings.init(cacheProvider: MemoryCacheProvider()));

  testWidgets('speed55 probe: rebuilds per page turn', (tester) async {
    TalmudDafFontLoader.debugReset();
    final dir = tempDir();
    final navDb = p.join(dir.path, 'nav.db');
    writeTestDb(navDb, {
      'ברכות': ['ב-א', 'ב-ב', 'ג-א', 'ג-ב'],
    });
    final root = TocEntry(text: 'ברכות', index: 0, level: 0);
    root.children = [
      for (final (label, index) in [
        ('דף ב.', 1),
        ('דף ב:', 5),
        ('דף ג.', 9),
        ('דף ג:', 12),
      ])
        TocEntry(text: label, index: index, level: 1, parent: root),
    ];
    const ranges = {
      'ב-א': (1, 4),
      'ב-ב': (5, 8),
      'ג-א': (9, 11),
      'ג-ב': (12, 14),
    };
    await tester.runAsync(
      () => trustTestDb(
        navDb,
        source: (page) => DafCoveredSource(
          7,
          'ברכות',
          ranges[page]!.$1,
          ranges[page]!.$2,
          'x',
        ),
      ),
    );
    DafOutputPolicy.debugResolve = (_) async => BookProtection.none;
    addTearDown(() => DafOutputPolicy.debugResolve = null);
    final lines = LineScrollController();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppThemeData.light(
          AppThemeData.createColorScheme(
            AppSeedColors.defaultLight,
            Brightness.light,
          ),
          compactMenuMode: false,
        ),
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: TalmudDafBookView(
              dbPath: navDb,
              book: TextBook(
                id: 7,
                title: 'ברכות',
                categoryPath: 'תלמוד בבלי/סדר זרעים',
              ),
              textIndex: 1,
              lineCount: 15,
              lines: lines,
              tableOfContents: [root],
            ),
          ),
        ),
      ),
    );
    Future<void> wait() async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pump();
    }

    String? shown() {
      final pager = find.byType(TalmudDafPager);
      if (pager.evaluate().isEmpty) return null;
      final state = tester.element(pager).read<TalmudDafBloc>().state;
      return state is TalmudDafReady ? state.current.stem : null;
    }

    for (var i = 0; i < 60 && shown() == null; i++) {
      await wait();
    }
    expect(shown(), 'ב-א');
    for (var i = 0; i < 5; i++) {
      await wait();
    }
    final bloc = tester
        .element(find.byType(TalmudDafPager))
        .read<TalmudDafBloc>();
    final counts = <String, int>{};
    debugOnRebuildDirtyWidget = (element, builtOnce) {
      final name = element.widget.runtimeType.toString();
      counts[name] = (counts[name] ?? 0) + 1;
    };
    for (final (index, stem) in [(1, 'ב-ב'), (2, 'ג-א'), (3, 'ג-ב')]) {
      bloc.add(TalmudDafPageRequested(index));
      for (var i = 0; i < 20 && shown() != stem; i++) {
        await wait();
      }
      for (var i = 0; i < 5; i++) {
        await wait();
      }
      expect(shown(), stem);
    }
    debugOnRebuildDirtyWidget = null;
    final total = counts.values.fold(0, (a, b) => a + b);
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final out = StringBuffer('TOTAL\t$total\n');
    for (final e in sorted) {
      out.writeln('${e.key}\t${e.value}');
    }
    File(
      Platform.environment['SPEED55_OUT'] ?? '/tmp/w/speed55_counts.tsv',
    ).writeAsStringSync(out.toString());
    // ignore: avoid_print
    print(out);

    await tester.pumpWidget(const SizedBox());
    await wait();
    lines.dispose();
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  });
}
