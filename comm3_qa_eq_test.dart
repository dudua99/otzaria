// QA btn-comm3 (99-U1): the real TextBookBloc + real repository on a real library.
// Per click: the links of the clicked rows (source line inside the clicked indices), dev vs branch.
// SG_LIB=/path/seforim.db SG_OUT=/path/out.tsv
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentators_tab_screen.dart';

import '../helpers/memory_settings_cache.dart';

class _Repo extends TextBookRepository {
  _Repo() : super(fileSystem: FileSystemData.instance);
  int reads = 0;

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) {
    reads++;
    return super.getBookLinksInRange(book, startIndex: startIndex, endIndex: endIndex, targetBookTitles: targetBookTitles);
  }
}

String key(Link l) => '${l.path2}|${l.index1}|${l.index1End}|${l.index2}|${l.connectionType}|${l.heRef}';
String hashOf(Iterable<String> xs) => sha1.convert(utf8.encode((xs.toList()..sort()).join('\n'))).toString().substring(0, 12);

Future<void> idle(TextBookBloc bloc) async {
  // quiet = not loading and no new state for 300 ms (a load first resolves the
  // commentators asynchronously before it sets linksLoading).
  final deadline = DateTime.now().add(const Duration(seconds: 90));
  var last = bloc.state;
  var quietSince = DateTime.now();
  while (true) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    if (DateTime.now().isAfter(deadline)) fail('timeout');
    final st = bloc.state;
    if (!identical(st, last) || (st as TextBookLoaded).linksLoading) {
      last = st;
      quietSince = DateTime.now();
      continue;
    }
    if (DateTime.now().difference(quietSince).inMilliseconds >= 300) return;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('btn-comm3 qa equality', () async {
    final env = Platform.environment;
    final log = debugPrint;
    debugPrint = (String? m, {int? wrapWidth}) {};
    await Settings.init(cacheProvider: MemorySettingsCache());
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, env['SG_LIB']!);
    await SqliteDataProvider.instance.initialize();
    final sink = File(env['SG_OUT']!).openWrite();
    sink.writeln('book\tstep\tkind\tfirst\tn\treads\trow_links_n\trow_hash\tstate_links_n');
    final cases = [
      ('רש"י על בראשית', 3695, 655, 3141),
      ('שולחן ערוך, אורח חיים', 382, 61, 5554),
      ('משנה תורה, הלכות שבת', 308, 48, 691),
    ];
    var step = 0;
    for (final (title, id, cat, total) in cases) {
      final book = TextBook(id: id, title: title, categoryId: cat);
      final toc = await SqliteDataProvider.instance.getBookTocFromDb(title, cat) ?? const [];
      final children = toc.expand((e) => e.children).toList();
      final chapters = children.isNotEmpty ? children : toc;
      final repo = _Repo();
      final bloc = TextBookBloc(repository: repo, initialState: TextBookInitial.named(book, 0, false, const []));
      final start = chapters.first.index;
      // ignore: invalid_use_of_visible_for_testing_member
      bloc.emit(TextBookLoaded(
        book: book, showLeftPane: false, content: List<String>.filled(total, ''), fontSize: 18,
        showSplitView: true, showPageShapeView: false, activeCommentators: const [], commentatorGroups: const [],
        availableCommentators: const [], commentatorsLoaded: true, hasExplicitCommentators: true,
        links: const [], visibleLinks: const [], linksByLine: const {}, tableOfContents: toc, removeNikud: false,
        visibleIndices: [start, start + 1, start + 2], selectedIndex: null, searchText: ''));
      List<int> chapterIdx(TocEntry ch) {
        final end = chapterEndLineIndex(chapters, ch, total);
        final count = (end - ch.index + 1).clamp(1, 3000);
        return List<int>.generate(count, (j) => ch.index + j);
      }
      List<List<int>> rowsOf(TocEntry ch) {
        final end = chapterEndLineIndex(chapters, ch, total);
        if (ch.children.isNotEmpty) {
          return [
            for (var vi = 0; vi < ch.children.length; vi++)
              () {
                final v = ch.children[vi];
                final vEnd = vi + 1 < ch.children.length ? ch.children[vi + 1].index - 1 : v.index + 50;
                return List<int>.generate((vEnd - v.index + 1).clamp(1, 200), (j) => v.index + j);
              }(),
          ];
        }
        return [for (var i = 1; i <= end - ch.index && i <= 40; i++) [ch.index + i]];
      }
      void record(String kind, List<int> indices, int r0) {
        final st = bloc.state as TextBookLoaded;
        final first = indices.reduce((a, b) => a < b ? a : b) + 1;
        final last = indices.reduce((a, b) => a > b ? a : b) + 1;
        final rows = [for (final l in st.links) if (l.overlapsSourceLines(first, last)) key(l)];
        sink.writeln('$title\t${step++}\t$kind\t${first - 1}\t${indices.length}\t${repo.reads - r0}\t${rows.length}\t${hashOf(rows)}\t${st.links.length}');
      }
      // jumps back and forth: 0, 1, 0, last-but-one, 2, last (the window is clamped at the end)
      final n = chapters.length;
      final order = [0, 1, 0, if (n > 3) n - 2, if (n > 2) 2, n - 1];
      for (final ci in order) {
        final ch = chapters[ci];
        var r0 = repo.reads;
        final rows = rowsOf(ch);
        // a row click before the chapter load ended (no await between them)
        bloc.add(LoadAllLinksForIndices(chapterIdx(ch)));
        if (rows.isNotEmpty) bloc.add(LoadAllLinksForIndices(rows.first));
        await idle(bloc);
        record('chapter+row-early', rows.isNotEmpty ? rows.first : chapterIdx(ch), r0);
        for (final row in rows) {
          r0 = repo.reads;
          bloc.add(LoadAllLinksForIndices(row));
          await idle(bloc);
          record('row', row, r0);
        }
      }
      await bloc.close();
    }
    await sink.close();
    debugPrint = log;
  }, timeout: const Timeout(Duration(minutes: 40)));
}
