// מדידה מקומית של speed71 (לא ל-PR): דפדוף בצורת הדף כשחלונית המפרשים פתוחה.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_protection/models/book_protection.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentary_list_base.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_bloc.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_event.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_state.dart';
import 'package:otzaria/tzurat_hadaf/repository/daf_source_coverage.dart';
import 'package:otzaria/tzurat_hadaf/repository/talmud_daf_fonts.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_strategy.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_view.dart';
import 'package:otzaria/widgets/navigation/panel_tab_header.dart';
import 'package:path/path.dart' as p;

import '../helpers/memory_settings_cache.dart';
import '../tzurat_hadaf/daf_reader_connections_test.dart'
    show HostTextBloc, HostSettingsBloc, HostTab, EmptyRepository, theme;
import '../tzurat_hadaf/talmud_daf_test_support.dart';

void main() {
  setUp(() async => Settings.init(cacheProvider: MemorySettingsCache()));

  for (final open in [false, true]) {
    testWidgets('speed71 probe: page turns, pane open=$open', (t) async {
      TalmudDafFontLoader.debugReset();
      final dir = tempDir();
      final path = p.join(dir.path, 'nav.db');
      writeTestDb(path, {
        'ברכות': ['ב-א', 'ב-ב', 'ג-א', 'ג-ב'],
      });
      const ranges = {
        'ב-א': (1, 4),
        'ב-ב': (5, 8),
        'ג-א': (9, 11),
        'ג-ב': (12, 14),
      };
      await t.runAsync(
        () => trustTestDb(
          path,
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
      final book = TextBook(
        id: 7,
        title: 'ברכות',
        categoryPath: 'תלמוד בבלי/סדר זרעים',
      );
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
      final bloc = HostTextBloc(
        TextBookLoaded.initial(
          book: book,
          index: 1,
          showLeftPane: false,
          splitView: false,
        ),
        EmptyRepository(),
      );
      final settings = HostSettingsBloc(), tab = HostTab(bloc);
      addTearDown(bloc.close);
      addTearDown(settings.close);
      await t.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<SettingsBloc>.value(value: settings),
            BlocProvider<TextBookBloc>.value(value: bloc),
          ],
          child: MaterialApp(
            theme: theme(Brightness.light),
            home: Directionality(
              textDirection: TextDirection.rtl,
              child: Scaffold(
                body: TalmudDafBookView(
                  dbPath: path,
                  book: book,
                  textIndex: 1,
                  lineCount: 15,
                  tab: tab,
                  tableOfContents: [root],
                  openBookCallback: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      Future<void> wait() async {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 100)),
        );
        await t.pump();
      }

      String? shown() {
        final pager = find.byType(TalmudDafPager);
        if (pager.evaluate().isEmpty) return null;
        final state = t.element(pager).read<TalmudDafBloc>().state;
        return state is TalmudDafReady ? state.current.stem : null;
      }

      for (var i = 0; i < 60 && shown() == null; i++) {
        await wait();
      }
      expect(shown(), 'ב-א');
      if (open) {
        await t.tap(find.byType(PanelOpenHandle));
        for (var i = 0; i < 5; i++) {
          await wait();
        }
        expect(find.byType(CommentaryListBase), findsOneWidget);
      }
      for (var i = 0; i < 5; i++) {
        await wait();
      }
      final daf = t.element(find.byType(TalmudDafPager)).read<TalmudDafBloc>();
      final counts = <String, int>{};
      debugOnRebuildDirtyWidget = (element, builtOnce) {
        final name = element.widget.runtimeType.toString();
        counts[name] = (counts[name] ?? 0) + 1;
      };
      for (final (index, stem) in [(1, 'ב-ב'), (2, 'ג-א'), (3, 'ג-ב')]) {
        daf.add(TalmudDafPageRequested(index));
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
        '${Platform.environment['SPEED71_OUT'] ?? '/tmp/s71'}-open$open.tsv',
      ).writeAsStringSync(out.toString());
      await t.pumpWidget(const SizedBox());
      await wait();
      tab.toggleCommentatorsPaneNotifier.dispose();
    });
  }
}
