// LOCAL harness for btn-comm3 (never committed to the PR branch).
// OTZARIA_BENCH_DB=/path/seforim.db flutter test test/zz_local/comm3_equality_test.dart
//
// The real TextBookBloc + real repository on the real v44 DB. For every clicked
// line: the reader selects it (UpdateSelectedIndex) and the commentators tab
// asks for its chapter (LoadAllLinksForIndices), exactly as the tab does.
// Dumps, per click, a hash of state.links (ordered) and of linksByLine of the
// clicked line, plus the number of getBookLinksInRange reads and their time.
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

import '../test_helpers/memory_cache_provider.dart';

class _Repo extends TextBookRepository {
  _Repo() : super(fileSystem: FileSystemData.instance);
  int reads = 0;
  int micros = 0;

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async {
    reads++;
    final sw = Stopwatch()..start();
    final r = await super.getBookLinksInRange(
      book,
      startIndex: startIndex,
      endIndex: endIndex,
      targetBookTitles: targetBookTitles,
    );
    micros += sw.elapsedMicroseconds;
    return r;
  }
}

String key(Link l) =>
    '${l.path2}|${l.index1}|${l.index1End}|${l.index2}|${l.connectionType}|${l.heRef}';

String hashOf(Iterable<String> xs) =>
    sha1.convert(utf8.encode(xs.join('\n'))).toString().substring(0, 12);

Future<void> idle(TextBookBloc bloc) async {
  for (var i = 0; i < 4; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 2));
  }
  final deadline = DateTime.now().add(const Duration(seconds: 60));
  while ((bloc.state as TextBookLoaded).linksLoading) {
    if (DateTime.now().isAfter(deadline)) fail('timeout');
    await Future<void>.delayed(const Duration(milliseconds: 2));
  }
  for (var i = 0; i < 4; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 2));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dbPath = Platform.environment['OTZARIA_BENCH_DB']!;
  final out = Platform.environment['OTZARIA_BENCH_OUT'] ?? '/tmp/comm3_eq.tsv';

  test('btn-comm3 equality', () async {
    final log = debugPrint;
    debugPrint = (String? m, {int? wrapWidth}) {};
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(
      SettingsRepository.keyDbEffectivePath,
      dbPath,
    );
    await SqliteDataProvider.instance.initialize();
    final sink = File(out).openWrite();
    sink.writeln('book\tline\tchapter\treads\tread_ms\tlinks_n\tlinks_hash\tline_hash');
    // (title, id, categoryId, total lines, chapters to click)
    final cases = [
      ('בראשית', 1, 2, 1584, 4),
      ('ברכות', 103, 13, 2875, 4),
      ('משנה ברורה', 3860, 703, 18119, 3),
    ];
    var clicks = 0;
    for (final (title, id, cat, total, nChapters) in cases) {
      final book = TextBook(id: id, title: title, categoryId: cat);
      final toc =
          await SqliteDataProvider.instance.getBookTocFromDb(title, cat) ??
          const [];
      final children = toc.expand((e) => e.children).toList();
      final chapters = children.isNotEmpty ? children : toc;
      final repo = _Repo();
      final bloc = TextBookBloc(
        repository: repo,
        initialState: TextBookInitial.named(book, 0, false, const []),
      );
      final start = chapters.first.index;
      // ignore: invalid_use_of_visible_for_testing_member
      bloc.emit(
        TextBookLoaded(
          book: book,
          showLeftPane: false,
          content: List<String>.filled(total, ''),
          fontSize: 18,
          showSplitView: true,
          showPageShapeView: false,
          activeCommentators: const [],
          commentatorGroups: const [],
          availableCommentators: const [],
          commentatorsLoaded: true,
          hasExplicitCommentators: true,
          links: const [],
          visibleLinks: const [],
          linksByLine: const {},
          tableOfContents: toc,
          removeNikud: false,
          visibleIndices: [start, start + 1, start + 2],
          selectedIndex: null,
          searchText: '',
        ),
      );
      for (final ch in chapters.take(nChapters)) {
        final end = chapterEndLineIndex(chapters, ch, total);
        final count = (end - ch.index + 1).clamp(1, 3000);
        final chapterIdx = List<int>.generate(count, (j) => ch.index + j);
        // Clicks exactly as the tab's navigation sends them: the chapter row
        // (_loadLinksForChapter), then every verse / paragraph row of it
        // (_selectVerseInChapter / _selectParaInChapter).
        final clicksOf = <(String, List<int>)>[('chapter', chapterIdx)];
        if (ch.children.isNotEmpty) {
          for (var vi = 0; vi < ch.children.length; vi++) {
            final verse = ch.children[vi];
            final vEnd = vi + 1 < ch.children.length
                ? ch.children[vi + 1].index - 1
                : verse.index + 50;
            final n = (vEnd - verse.index + 1).clamp(1, 200);
            clicksOf.add(('verse', List<int>.generate(n, (j) => verse.index + j)));
          }
        } else {
          for (var i = 1; i <= end - ch.index; i++) {
            clicksOf.add(('para', [ch.index + i]));
          }
        }
        for (final (kind, indices) in clicksOf) {
          final line = indices.first;
          final r0 = repo.reads;
          final m0 = repo.micros;
          bloc.add(LoadAllLinksForIndices(indices));
          await idle(bloc);
          final st = bloc.state as TextBookLoaded;
          final lineLinks = st.linksByLine[line + 1] ?? const <Link>[];
          sink.writeln(
            '$title\t$kind:$line\t${ch.index}\t${repo.reads - r0}\t'
            '${((repo.micros - m0) / 1000).toStringAsFixed(1)}\t'
            '${st.links.length}\t${hashOf(st.links.map(key))}\t'
            '${hashOf(lineLinks.map(key))}',
          );
          clicks++;
        }
      }
      await bloc.close();
    }
    await sink.close();
    debugPrint = log;
    stdout.writeln('clicks: $clicks -> $out');
  }, timeout: const Timeout(Duration(minutes: 30)));
}
