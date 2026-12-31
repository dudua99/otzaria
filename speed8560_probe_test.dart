// speed8560 probe (local only, not for a PR): the app's search stream on a
// synthetic seforim library; times of each update from the request.
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria/search/seforim/seforim_index_writer.dart';
import 'package:otzaria/search/seforim/user_headings.dart';
import 'package:otzaria/search/seforim/seforim_search_engine_operations.dart';
import 'package:otzaria/search/utils/facet_helper.dart';
import 'package:otzaria_search/seforim_db.dart' as sdb;
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/search_repository.dart';

import '../support/search_engine_test_init.dart';
import '../support/small_seforim_library.dart';

final _books = int.parse(Platform.environment['P_BOOKS'] ?? '500');
final _lines = int.parse(Platform.environment['P_LINES'] ?? '200');
final _userDocs = int.parse(Platform.environment['P_USER'] ?? '0');
final _userPages = int.parse(Platform.environment['P_PAGES'] ?? '20');
final _textDocs = int.parse(Platform.environment['P_TEXT'] ?? '0');
final _runs = int.parse(Platform.environment['P_RUNS'] ?? '5');

const _letters = 'אבגדהוזחטיכלמנסעפצקרשת';

List<String> _vocabulary(Random r, int n) => [
  for (var i = 0; i < n; i++)
    String.fromCharCodes([
      for (var j = 0; j < 3 + r.nextInt(4); j++)
        _letters.codeUnitAt(r.nextInt(_letters.length)),
    ]),
];

void main() {
  test('speed8560 probe', () async {
    final r = Random(8560);
    final vocab = _vocabulary(r, 20000);
    // common query words, with prefixes in the text
    const words = ['תורה', 'שבת', 'משה', 'ישראל', 'אמר', 'כהן', 'מלך', 'עולם'];
    for (final (i, w) in words.indexed) {
      vocab[i] = w;
    }
    String word() {
      // zipf-like
      final i = (pow(r.nextDouble(), 3) * vocab.length).floor();
      final w = vocab[i];
      return r.nextInt(8) == 0 ? 'ו$w' : (r.nextInt(10) == 0 ? 'ב${w}ים' : w);
    }

    expect(await tryInitSearchEngine(), isTrue);
    SearchRepository.debugEngine = null;
    final lib = await SmallSeforimLibrary.create(books: 0);
    final sw = Stopwatch()..start();
    lib.edit((db) {
      for (var id = 1; id <= _books; id++) {
        SmallSeforimLibrary.writeBook(db, id, [
          for (var i = 0; i < _lines; i++)
            [for (var k = 0; k < 12; k++) word()].join(' '),
        ]);
      }
    });
    for (var i = 0; i < _userDocs; i++) {
      lib.personal.add(
        (shelf) => PdfBook(
          title: 'אישי $i',
          path: '/personal/$i.pdf',
          category: shelf,
        ),
      );
    }
    for (var i = 0; i < _textDocs; i++) {
      lib.personal.add(
        (shelf) => TextBook(
          title: 'טקסט $i',
          category: shelf,
          filePath: '/personal/t$i.txt',
        ),
      );
    }
    await lib.loadLibrary();
    print('DB books=$_books lines=$_lines ${sw.elapsedMilliseconds}ms');
    sw.reset();
    await lib.buildIndex();
    print('INDEX ${sw.elapsedMilliseconds}ms');
    Future<void> addUserDocs() async {
      if (_userDocs == 0 && _textDocs == 0) return;
      final u = Stopwatch()..start();
      final (slib, catalog) = await SeforimBackend.instance.library();
      var batch = <sdb.UserDocument>[];
      var bytes = 0;
      for (var i = 0; i < _userDocs; i++) {
        final pages = [
          for (var pg = 0; pg < _userPages; pg++)
            sdb.PdfPageText(
              pg,
              [
                for (var l = 0; l < 35; l++)
                  [for (var k = 0; k < 10; k++) word()].join(' '),
              ].join('\n'),
              reference: 'אישי $i, עמוד ${pg + 1}',
            ),
        ];
        bytes += pages.fold(0, (s, p) => s + p.text.length * 2);
        batch.add(
          sdb.UserDocuments.fromPdfPages(
            storedUserKey('/personal/$i.pdf'),
            'otz1;m=1;s=2;t=3',
            pages,
          ),
        );
        if (bytes > 64 << 20) {
          await slib.updateUserDocuments(put: batch, merge: false, threads: 1);
          batch = [];
          bytes = 0;
        }
      }
      await slib.updateUserDocuments(put: batch, merge: false, threads: 1);
      batch = [];
      final library = await DataRepository.instance.library;
      for (final book in library.getIndexableBooks().whereType<TextBook>()) {
        if (!book.title.startsWith('טקסט ')) continue;
        // a text book of 400 lines with a heading every 10 lines
        final text = [
          for (var l = 0; l < 400; l++)
            l % 10 == 0
                ? '<h2>פרק ${l ~/ 10}</h2>'
                : [for (var k = 0; k < 12; k++) word()].join(' '),
        ].join('\n');
        batch.add(
          withHeadingLocators(
            sdb.UserDocuments.fromText(
              storedUserKey(BookIdentity.indexedFilePath(book)),
              text,
              stamp: 'otz1;m=1;s=2;t=3',
            ),
          ),
        );
        if (batch.length >= 300) {
          await slib.updateUserDocuments(put: batch, merge: false, threads: 1);
          batch = [];
        }
      }
      await slib.updateUserDocuments(put: batch, merge: false, threads: 1);
      await catalog.refreshUserBooks();
      catalog.attachUserDocuments(await slib.documents());
      final userDir = await SeforimBackend.userIndexDir();
      final segs = Directory(userDir)
          .listSync()
          .where((f) => f.path.endsWith('.idx'))
          .length;
      print('USERDIR $userDir segments(.idx)=$segs');
      print(
        'USER docs=$_userDocs pages=$_userPages ${u.elapsedMilliseconds}ms attached=${catalog.byUserBookId.length}',
      );
    }

    await addUserDocs();
    if (Platform.environment['P_MERGE'] != null) {
      final m = Stopwatch()..start();
      final (slib, catalog) = await SeforimBackend.instance.library();
      await slib.updateUserDocuments(merge: true, threads: 1);
      catalog.attachUserDocuments(await slib.documents());
      final userDir = await SeforimBackend.userIndexDir();
      print('MERGED ${m.elapsedMilliseconds}ms segments(.idx)=${Directory(userDir).listSync().where((f) => f.path.endsWith('.idx')).length}');
    }
    final repo = SearchRepository();
    const grammar = {'קידומות דקדוקיות': true, 'סיומות דקדוקיות': true};
    for (final name in ['exact', 'exact-grammar', 'exact-2words-grammar']) {
      for (var run = 0; run < _runs; run++) {
        // another word each run: the engine holds the last searches
        final w1 = words[run % words.length];
        final w2 = words[(run + 3) % words.length];
        final query = name.contains('2words') ? '$w1 $w2' : w1;
        final options = name == 'exact'
            ? const <String, Map<String, bool>>{}
            : {
                '${w1}_0': grammar,
                if (name.contains('2words')) '${w2}_1': grammar,
              };
        // the UI isolate's longest stop while the search runs
        final t = Stopwatch()..start();
        var lastTick = Stopwatch()..start();
        var maxGap = 0;
        final gaps = <String>[];
        probeLog.clear();
        final ticker = Timer.periodic(const Duration(milliseconds: 1), (_) {
          final g = lastTick.elapsedMicroseconds;
          if (g > 10000) gaps.add('${g ~/ 1000}ms@${t.elapsedMilliseconds}');
          maxGap = max(maxGap, g);
          lastTick = Stopwatch()..start();
        });
        Map<String, int>? bookCounts;
        int? first, counts, end;
        var n = 0;
        int? total;
        await for (final u in repo.searchTextsStreamWithCounts(
          SearchEngineRequest(
            query: query,
            facets: const ['/'],
            limit: 100,
            order: ResultsOrder.catalogue,
            searchMode: SearchMode.exact,
            distance: 0,
            searchOptions: options,
          ),
          chunkSize: 50,
        )) {
          final update = u is SearchSnapshotUpdate ? u.update : u;
          if (update.results.isNotEmpty && first == null) {
            first = t.elapsedMicroseconds;
          }
          n += update.results.length;
          if (update.totalCount != null && update is! SearchCountProgress) {
            counts ??= t.elapsedMicroseconds;
            total = update.totalCount;
            bookCounts = update.bookCounts;
          }
        }
        end = t.elapsedMicroseconds;
        ticker.cancel();
        final f = Stopwatch()..start();
        final library = await DataRepository.instance.library;
        final byPath = <String, Book>{
          for (final book in library.getIndexableBooks())
            BookIdentity.indexedFilePath(book): book,
        };
        final pathMs = f.elapsedMicroseconds / 1000;
        f.reset();
        final facets = FacetHelper.buildFacetCountsFromBookCounts(
          bookCounts ?? const {},
          byPath,
        );
        final facetMs = f.elapsedMicroseconds / 1000;
        print('  LOG ${probeLog.join(' | ')}');
        print('  GAPS ${gaps.join(' ')}');
        print(
          'RUN $name #$run q=$query first=${(first ?? -1) / 1000}ms counts=${(counts ?? -1) / 1000}ms end=${end / 1000}ms results=$n total=$total books=${bookCounts?.length} maxStallUI=${maxGap / 1000}ms byPath=${pathMs}ms facets=${facetMs}ms(${facets.length})',
        );
      }
    }
    if (_userDocs > 0) {
      final (slib, _) = await SeforimBackend.instance.library();
      final docs = await slib.documents();
      int first(int bookId) =>
          sdb.userIdBase + ((bookId - sdb.userIdBase) << sdb.userLineBits);
      for (var b = 0; b < 3; b++) {
        final ids = [
          for (final d in docs.reversed.skip(b * 50).take(50)) first(d.bookId),
        ];
        final i = Stopwatch()..start();
        final texts = await slib.userLineTexts(ids);
        print(
          'IDLE userLineTexts ids=${ids.length} ${i.elapsedMicroseconds}us nonNull=${texts.nonNulls.length}',
        );
      }
      // the same read while a search runs
      final repo2 = SearchRepository();
      final ids = [
        for (final d in docs.reversed.skip(200).take(50)) first(d.bookId),
      ];
      for (final (k, word) in ['עולם', 'מלך', 'שבת אמר', 'משה כהן'].indexed) {
        final ids = [
          for (final d in docs.reversed.skip(200 + 50 * k).take(50))
            first(d.bookId),
        ];
        var asked = false;
        final w = Stopwatch()..start();
        await for (final u in repo2.searchTextsStreamWithCounts(
          SearchEngineRequest(
            query: word,
            facets: const ['/'],
            limit: 100,
            order: ResultsOrder.catalogue,
            searchMode: SearchMode.exact,
            distance: 0,
            searchOptions: {
              for (final (j, x) in word.split(' ').indexed) '${x}_$j': grammar,
            },
          ),
          chunkSize: 50,
        )) {
          final update = u is SearchSnapshotUpdate ? u.update : u;
          if (!asked && update.results.isNotEmpty) {
            asked = true;
            final at = w.elapsedMilliseconds;
            final i = Stopwatch()..start();
            await slib.userLineTexts(ids);
            print(
              'BUSY($word) userLineTexts after first page @${at}ms ids=${ids.length} ${i.elapsedMicroseconds}us',
            );
          }
        }
        print('BUSY($word) search end @${w.elapsedMilliseconds}ms');
      }
    }
    await lib.dispose();
  }, timeout: const Timeout(Duration(hours: 2)));
}
