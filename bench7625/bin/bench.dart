// re7915 (#7625): how much does it cost, with the new engine (otzaria_search
// a4748615), to show the results of a far category without loading the pages
// before it? Synthetic seforim.db: [cats] categories x [perCat] books x
// [lines] lines; the common word in every second line.
import 'dart:io';
import 'dart:math';

import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db_sqlite.dart';
import 'package:sqlite3/sqlite3.dart';

import 'fts_terms.dart';

const cats = 30, perCat = 100, lines = 300, page = 50;
const word = 'אמר';
final fill = ['רבי', 'יוחנן', 'שמעון', 'הלכה', 'כמותו', 'תניא', 'איתמר', 'מתני', 'גמרא', 'פשיטא'];

void createDb(String path) {
  final w = sqlite3.open(path);
  w.execute('CREATE TABLE category (id INTEGER PRIMARY KEY, parentId INTEGER, title TEXT, level INTEGER, '
      'orderIndex INTEGER)');
  w.execute('CREATE TABLE book (id INTEGER PRIMARY KEY, categoryId INTEGER, title TEXT, orderIndex INTEGER, '
      'contentHash INTEGER)');
  w.execute('CREATE TABLE line (id INTEGER PRIMARY KEY, bookId INTEGER, lineIndex INTEGER, content, '
      'heRef TEXT, tocEntryId INTEGER)');
  w.execute('CREATE TABLE line_note (lineId INTEGER NOT NULL, noteIndex INTEGER NOT NULL, charPos INTEGER, '
      'hasMarker INTEGER, body, PRIMARY KEY (lineId, noteIndex)) WITHOUT ROWID');
  w.execute('BEGIN');
  final r = Random(7);
  final ins = w.prepare('INSERT INTO line VALUES (?, ?, ?, ?, ?, NULL)');
  var id = 1, book = 1;
  for (var c = 1; c <= cats; c++) {
    w.execute('INSERT INTO category VALUES (?, NULL, ?, 0, ?)', [c, 'cat$c', c]);
    for (var b = 0; b < perCat; b++, book++) {
      w.execute('INSERT INTO book VALUES (?, ?, ?, ?, ?)', [book, c, 'book$book', b, book]);
      for (var k = 0; k < lines; k++) {
        final words = [for (var i = 0; i < 12; i++) fill[r.nextInt(fill.length)]];
        if (k.isEven) words[r.nextInt(words.length)] = word;
        ins.execute([id++, book, k, words.join(' '), 'book$book $k']);
      }
    }
  }
  ins.close();
  w.execute('COMMIT');
  w.close();
}

Future<T> timed<T>(String what, Future<T> Function() f, Map<String, int> out) async {
  final sw = Stopwatch()..start();
  final v = await f();
  out[what] = sw.elapsedMicroseconds;
  return v;
}

String ms(int us) => (us / 1000).toStringAsFixed(1);

Future<void> main(List<String> args) async {
  final native = Platform.environment['SEFORIM_SEARCH_NATIVE']!;
  SeforimNative.load(native);
  final dir = args.isNotEmpty ? args[0] : '${Directory.systemTemp.path}/bench7625';
  final db = '$dir/seforim.db', idx = '$dir/idx';
  if (!File(db).existsSync()) {
    Directory(dir).createSync(recursive: true);
    final sw = Stopwatch()..start();
    createDb(db);
    await SeforimLibrary.buildOrUpdateIndex(SeforimDb.opener(db), idx, nativePath: native).toList();
    stdout.writeln('built ${cats * perCat} books, ${cats * perCat * lines} lines in ${sw.elapsed.inSeconds}s');
  }
  final lib = await SeforimLibrary.open(idx,
      source: SeforimDb.open(db), opener: SeforimDb.opener(db), closeSource: true, nativePath: native);
  final catalog = lib.source.catalogBookOrder();
  final catOf = {for (final b in catalog) b: (b - 1) ~/ perCat + 1};
  final gen = Random(11);
  final generations = {for (final b in catalog) b: gen.nextInt(40)};

  stdout.writeln('order\tcategory\trow\tfind_us\trows_at_0_ms\trows_at_row_ms\tcheck\tpages_before\tpages_before_ms'
      '\tfilter_first_page_ms\tengine_scan_ms');
  for (final order in [ResultsOrder.generation, ResultsOrder.catalog, ResultsOrder.relevance]) {
    SearchOptions opts({List<int>? books}) {
      final o = SearchOptions(terms: ftsTerms(word))..order = order;
      if (order == ResultsOrder.generation) o.bookGenerations.addAll(generations);
      if (books != null) o.books = books;
      return o;
    }

    final t = <String, int>{};
    // warm-up, then the measured run (the engine holds the search afterwards)
    await lib.search(opts()).last;
    final list = await timed('search', () => lib.search(opts()).last, t);
    final counts = list.counts!;

    // the app's book order for this sort: generation, then catalog
    final pos = {for (final (i, b) in catalog.indexed) b: i};
    final books = [...counts.byBook.keys]..sort((a, b) {
        if (order == ResultsOrder.generation) {
          final c = generations[a]!.compareTo(generations[b]!);
          if (c != 0) return c;
        }
        return pos[a]!.compareTo(pos[b]!);
      });

    for (final cat in [2, 15, 30]) {
      final sw = Stopwatch()..start();
      int? row;
      if (order != ResultsOrder.relevance) {
        // first row of the category = the hits of every book before its first book
        var before = 0;
        for (final b in books) {
          if (catOf[b] == cat) {
            row = before;
            break;
          }
          before += counts.byBook[b]!;
        }
      }
      final findUs = sw.elapsedMicroseconds;

      // relevance: what an engine-side scan of the held hits' books would cost
      var scanMs = '-';
      if (order == ResultsOrder.relevance) {
        final s = await lib.worker.search(opts());
        final sw2 = Stopwatch()..start();
        final hits = await s.hits(0, s.hitCount);
        row = hits.indexWhere((h) => catOf[h.bookId] == cat);
        scanMs = ms(sw2.elapsedMicroseconds);
        await s.close();
      }
      final r = row!;

      await timed('rows0', () => lib.rows(list, 0, page), t);
      final window = await timed('rowsAt', () => lib.rows(list, r, page), t);
      final prev = r == 0 ? null : (await lib.rows(list, r - 1, 1)).single;
      final ok = catOf[window.first.bookId] == cat && (prev == null || catOf[prev.bookId] != cat);

      // the closed PRs: every page before the target
      var pages = 0;
      final sw3 = Stopwatch()..start();
      for (var from = 0; from < r; from += page) {
        await lib.rows(list, from, page);
        pages++;
      }
      final beforeMs = sw3.elapsedMicroseconds;

      // dev today: a click filters = a new search of the category's books
      final catBooks = [for (final b in catalog) if (catOf[b] == cat) b];
      final filtered = await timed('filter', () async {
        final l = await lib.search(opts(books: catBooks)).last;
        return lib.rows(l, 0, page);
      }, t);
      if (catOf[filtered.first.bookId] != cat) throw StateError('filter');

      stdout.writeln('${order.name}\tcat$cat\t$r/${list.length}\t$findUs\t${ms(t['rows0']!)}\t${ms(t['rowsAt']!)}'
          '\t${ok ? 'ok' : 'WRONG'}\t$pages\t${ms(beforeMs)}\t${ms(t['filter']!)}\t$scanMs');
    }
    stdout.writeln('# ${order.name}: search ${ms(t['search']!)} ms, ${list.length} rows, ${counts.byBook.length} books');
  }
  await lib.close();
}
