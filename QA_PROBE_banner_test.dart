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
import 'package:otzaria/text_book/view/reading_viewport/line_scroll_controller.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_bloc.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_event.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_state.dart';
import 'package:otzaria/tzurat_hadaf/repository/daf_source_coverage.dart';
import 'package:otzaria/tzurat_hadaf/repository/talmud_daf_fonts.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_strategy.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_view.dart';
import 'package:path/path.dart' as p;

import '../helpers/memory_settings_cache.dart';
import 'daf_reader_connections_test.dart'
    show HostTextBloc, HostSettingsBloc, EmptyRepository, HostTab, theme;
import 'talmud_daf_test_support.dart';

void main() {
  setUp(() async => Settings.init(cacheProvider: MemorySettingsCache()));
  for (final paneOpen in [false, true]) {
    testWidgets('QA: banner follows protected pages in a tab (pane $paneOpen)', (
      t,
    ) async {
      TalmudDafFontLoader.debugReset();
      final dir = tempDir();
      addTearDown(() {
        try {
          dir.deleteSync(recursive: true);
        } on FileSystemException {/**/}
      });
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
      DafOutputPolicy.debugResolve = (source) async => source.firstLine == 9
          ? const BookProtection(level: 1, bannerText: 'מוגן')
          : BookProtection.none;
      addTearDown(() => DafOutputPolicy.debugResolve = null);
      final book = TextBook(
        id: 7,
        title: 'ברכות',
        categoryPath: 'תלמוד בבלי/סדר זרעים',
      );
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
      final lines = LineScrollController();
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
                  lines: lines,
                  openBookCallback: (_) {},
                  initialSidebarTabIndex: paneOpen ? 0 : null,
                ),
              ),
            ),
          ),
        ),
      );
      Future<void> wait() async {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 300)),
        );
        await t.pump();
      }

      String? shown() {
        final pager = find.byType(TalmudDafPager);
        if (pager.evaluate().isEmpty) return null;
        final s = t.element(pager).read<TalmudDafBloc>().state;
        return s is TalmudDafReady ? s.current.stem : null;
      }

      for (var i = 0; i < 60 && shown() == null; i++) {
        await wait();
      }
      expect(shown(), 'ב-א');
      for (var i = 0; i < 5; i++) {
        await wait();
      }
      final daf = t.element(find.byType(TalmudDafPager)).read<TalmudDafBloc>();
      var viewBuilds = 0;
      debugOnRebuildDirtyWidget = (element, builtOnce) {
        if (element.widget is TalmudDafBookView) viewBuilds++;
      };
      addTearDown(() => debugOnRebuildDirtyWidget = null);
      final banners = <int>[], builds = <int>[];
      for (final (index, stem) in [
        (1, 'ב-ב'),
        (2, 'ג-א'),
        (3, 'ג-ב'),
        (2, 'ג-א'),
        (0, 'ב-א'),
      ]) {
        viewBuilds = 0;
        daf.add(TalmudDafPageRequested(index));
        for (var i = 0; i < 20 && shown() != stem; i++) {
          await wait();
        }
        for (var i = 0; i < 5; i++) {
          await wait();
        }
        expect(shown(), stem);
        banners.add(find.text('מוגן').evaluate().length);
        builds.add(viewBuilds);
      }
      debugOnRebuildDirtyWidget = null;
      // ignore: avoid_print
      print('QA banners=$banners builds=$builds');
      expect(banners, [0, 1, 0, 1, 0]);
      await t.pumpWidget(const SizedBox());
      await wait();
      lines.dispose();
      for (var i = 0; i < 10; i++) {
        await t.pump(const Duration(milliseconds: 20));
      }
    });
  }
}
