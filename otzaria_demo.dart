import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data' show Int64List;

import 'package:otzaria_demo/update_command.dart';
import 'package:otzaria_search/otzaria_query.dart' hide splitQueryWords;
import 'package:otzaria_search/otzaria_query.dart' as oq show splitQueryWords;
import 'package:otzaria_search/acronym_lexicon.dart';
import 'package:otzaria_search/facets.dart';
import 'package:otzaria_search/line_readers.dart' show LineCheck, readLines;
import 'package:otzaria_search/otzaria_search.dart';

const _usage = '''
otzaria_demo build  [--db path] [--index dir] [--max-lines N] [--max-books N] [--keep-marks] [--no-positions]
                    [--text-parts]  (each line with its footnotes as its parts, IndexOptions.textParts:
                                     laid out as Otzaria 7.6.2 indexes them)
otzaria_demo search [--db path] [--index dir] [options] <query>
otzaria_demo typespeed [--db path] [--index dir] [search options] [--runs N] [--page N] [--dump-request file] [--no-warm] <query>
                    first-page time through the simple API (SeforimLibrary.search): 1 cold + N warm runs, JSON lines
                    (--no-warm: the worker's index runs no page warmer, SeforimLibrary.open warm: false)
otzaria_demo parity [--db path] [--index dir] [search options] [--page N] [--dump-request file] <query>
                    one JSON line for the Otzaria comparison (dev/full-library-runs/otzaria_parity.py): the exact
                    total and per-book counts, and the first page (--page rows, default 50) through the simple API
otzaria_demo update [--db path] [--index dir] [--wait] [--watch]
                    per-book update by book.contentHash, then the background merge

search options (Otzaria names):
  --mode exact|advanced|fuzzy     (default advanced)
  --grammar-prefixes  קידומות דקדוקיות     --grammar-suffixes  סיומות דקדוקיות
  --prefixes          קידומות              --suffixes          סיומות
  --ktiv              כתיב מלא/חסר          --partial           חלק ממילה
  --typos             שגיאות כתיב           --ignore-gershayim  התעלם מגרשיים
  --aramaic-prefixes  קידומות ארמיות        --aramaic-suffixes  סיומות ארמיות
  --nikud / --teamim  require typed marks (needs a --keep-marks index)
  --prefix-max N --suffix-max N --partial-max N --grammar-prefix-max N   (walk limits)
  --distance N        word gap (default 0)  --any-order
  --spacing a,b,..    gap per consecutive word pair (customSpacing; needs positions)
  --fuzzy-distance N  (fuzzy mode, 1..2)
  --lexical path      Otzaria's lexical.db (MagicDictionary): fuzzy mode adds each word's
                      dictionary forms (blacklisted lemmas searched, not marked)
  --match all|any|most|atleast  (wordMatchMode; default all)   --match-count N  (for atleast)
  --acronym           ראשי תיבות (needs --acronyms path to Otzaria's assets/Acronyms.json)
  --translation       תרגום ארמי (needs --dictionary path to Otzaria's assets/dictionary.json)
  --exclude "words"   negative query (same distance/order; a,b = alternatives of a negative word)
  --exclude-options grammar-prefixes,ktiv,...   the negative words' own options (Otzaria's
                      negative options, on every negative word; "" = none). Absent: the options above
  --exclude-scope distance|paragraph|section   (negativeScope; default distance; section: in the engine)
  --exclude-distance N   (negativeDistance; default --distance)
  --scope section     Otzaria's SameSection scope (words anywhere under one heading)
  --scope paragraph   Otzaria's SameParagraph scope (every word in the line, any order and distance)
  --cross-line        a match may continue onto the next line (Otzaria's continues_to_next_line)
  --book TEXT         only books whose title/category contains TEXT
  --group section     (Otzaria's grouping; limit/offset then count groups)
  --limit N (100: rows per page) --offset N (0) --pages N (1: pages shown one after another)  --context N (8)
  --count             exact totals: all lines passing every filter, and per book
  --order catalog|relevance|generation  results order (Otzaria's sortBy; default catalog)
  --otzaria-relevance relevance ranked as Otzaria 7.6.2 (search option bm25Relevance: exact word by BM25, no tiers, no base books first)
  --max-expanded N    each word's expansion cap (Otzaria's maxExpansions; default the engine's)
  --typo-mode edit_roots|sampled_list|full_edit1   the typo option's mode instead of the Otzaria
                      profile's sampled_list (edit_roots = the engine's default)
  --generations file  generation order: {"bookId": generation} (the app's chronologicalOrderForBook)
  --books 1,2,3       only these book ids
  word alternatives: write a,b in the query (Otzaria sets them per word in the UI)
  library paths: --native path (seforim_search_native), --zstd path (libzstd)
''';

Map<String, String?> _parse(List<String> args, List<String> rest) {
  final m = <String, String?>{};
  const valued = {
    'db', 'index', 'max-lines', 'mode', 'prefix-max', 'suffix-max', 'partial-max', 'grammar-prefix-max', //
    'distance', 'fuzzy-distance', 'book', 'limit', 'offset', 'pages', 'context', 'native', 'zstd', 'spacing', 'match',
    'match-count', 'exclude', 'exclude-scope', 'exclude-options', 'dictionary', 'acronyms', 'group', 'group-scan',
    'order', 'scope', 'lexical', 'max-books', 'books', 'k', 'ort', 'model', 'query-file', 'vectors', 'line', //
    'lines', 'query', 'threads', 'repeat', 'chunking-identity', 'report', 'graph', 'identity', 'queries', 'segment', 'manifest', //
    'replay', 'runs', 'page', 'dump-request', 'generations', 'max-expanded', 'exclude-distance', 'typo-mode',
  };
  for (var i = 0; i < args.length; i++) {
    final a = args[i];
    if (a.startsWith('--')) {
      final k = a.substring(2);
      m[k] = valued.contains(k) && i + 1 < args.length ? args[++i] : null;
    } else {
      rest.add(a);
    }
  }
  return m;
}

int? _int(Map<String, String?> o, String k) => o[k] == null ? null : int.parse(o[k]!);

Future<void> main(List<String> args) async {
  if (args.isEmpty) {
    stdout.write(_usage);
    exit(64);
  }
  final rest = <String>[];
  final o = _parse(args.sublist(1), rest);
  SeforimNative.load(o['native']);
  final dbPath = o['db'] ?? defaultDbPath();
  if (dbPath == null) {
    stderr.writeln('seforim.db not found; pass --db');
    exit(66);
  }
  final indexDir = o['index'] ?? '${Directory.systemTemp.path}/otzaria_demo_index';
  final db = SeforimDb.open(dbPath, zstdLib: o['zstd']);
  try {
    switch (args[0]) {
      case 'build':
        _build(db, indexDir, o);
      case 'update':
        // issue #29: changed / new / removed books re-indexed, then the background merge
        final index = SeforimIndex.open(indexDir);
        try {
          exitCode = await runUpdateCommand(index, db, wait: o.containsKey('wait'), watch: o.containsKey('watch'));
        } finally {
          index.close();
        }
      case 'typespeed':
        await _typespeed(db, indexDir, o, rest.join(' '));
      case 'parity':
        await _parity(db, indexDir, o, rest.join(' '));
      case 'search':
        db.clearUnreadable();
        await _search(db, indexDir, o, rest.join(' '));
        // issue #13: unreadable rows were read as empty, never silently
        if (db.unreadableLineIds.isNotEmpty) {
          final ids = db.unreadableLineIds.take(20).join(', ');
          stderr.writeln('${db.unreadableLineIds.length} rows unreadable (line ids: $ids'
              '${db.unreadableLineIds.length > 20 ? ', ...' : ''})');
        }
      default:
        stdout.write(_usage);
        exit(64);
    }
  } finally {
    db.close();
  }
}

void _build(SeforimDb db, String dir, Map<String, String?> o) {
  final maxLines = _int(o, 'max-lines') ?? 0;
  final maxBooks = _int(o, 'max-books') ?? 0;
  db.checkNoteIds(); // issue #13: fail loudly before any line goes in
  final sw = Stopwatch()..start();
  stdout.writeln('DB: ${db.path} (split=${db.splitContent}, zstd=${db.compressed})');
  final textParts = o.containsKey('text-parts');
  // the database and the per-book record as of the build's start (index_builder's payload)
  final fingerprint = db.fingerprint();
  final hashes = maxBooks > 0 || maxLines > 0 ? null : db.bookContentHashes();
  final index = SeforimIndex.create(
      dir,
      IndexOptions(positions: !o.containsKey('no-positions'), keepMarks: o.containsKey('keep-marks'), textParts: textParts));
  final w = index.openWriter(); // auto mode (issue #19)
  var position = 0;
  // lines go to the engine in batches (one FFI call per 1000 lines), bounded by
  // bytes too (issue #20): a batch is sent at 1000 lines or 16 MB of text
  final batch = <LineDocument>[];
  var batchBytes = 0, peakBatchLines = 0, peakBatchBytes = 0;
  final addWatch = Stopwatch(); // time in the engine's add (the rest is the DB read)
  final mem = _StageMemory();
  final stageWatch = Stopwatch()..start();
  void flush() {
    if (batch.length > peakBatchLines) peakBatchLines = batch.length;
    if (batchBytes > peakBatchBytes) peakBatchBytes = batchBytes;
    addWatch.start();
    w.addAll(batch);
    addWatch.stop();
    batch.clear();
    batchBytes = 0;
    mem.sample();
  }

  // this feeding thread (DB reads) in the OS background mode too; commits,
  // the final merge and the FM sidecar leave it by themselves
  runInBackgroundPriority(() {
    try {
      oneDatabaseReads(db, true);
      final order = fedBookOrder(db, null, textParts);
      outer:
      for (final bookId in maxBooks > 0 ? order.take(maxBooks) : order) {
        // the package's feed (bookLineDocuments): sections by Otzaria's rule (a new
        // section at each heading; a footnote takes its anchor line's), a heading
        // interrupts the text, a footnote stands alone (issue #13); with
        // --text-parts each line carries its footnotes as parts instead
        final mayHaveNotes = !textParts || db.bookHasNotes(bookId);
        for (final doc in bookLineDocuments(db, bookId, position, textParts: textParts, mayHaveNotes: mayHaveNotes)) {
          if (maxLines > 0 && position >= maxLines) break outer;
          batch.add(doc);
          position++;
          batchBytes += lineDocumentBytes(doc);
          if (batch.length == 1000 || batchBytes >= 16000000) flush();
          if (position % 100000 == 0) stdout.writeln('  $position lines, ${sw.elapsed.inSeconds}s');
        }
      }
      flush();
      w.commit(jsonEncode({
        'lines': position,
        'db': fingerprint,
        'notes': db.hasNotes ? 1 : 0,
        if (textParts) 'note_layout': 'otzaria',
        if (hashes != null) ...{
          'books': bookRecord(hashes, fedLineCounts(db, textParts), textParts),
          'order': bookOrderStamp(order),
        },
      }));
    } catch (_) {
      w.rollback();
      rethrow;
    } finally {
      oneDatabaseReads(db, false);
      w.close();
    }
  });
  final indexingMs = stageWatch.elapsedMilliseconds;
  stdout.writeln(
      '  stage: indexing: ${_ms(indexingMs)} (DB read + commit ${_ms(indexingMs - addWatch.elapsedMilliseconds)}, '
      'engine add ${_ms(addWatch.elapsedMilliseconds)})');
  stdout.writeln('  stage memory: indexing: ${mem.take()}');
  stdout.writeln('  read queue (batch cap 1,000 lines / 16 MB, chunk cap ${SeforimSqlDb.bookLinesChunk} lines / '
      '${SeforimSqlDb.bookLinesChunkBytes ~/ 1000000} MB): peak batch $peakBatchLines lines / '
      '${(peakBatchBytes / 1e6).toStringAsFixed(1)} MB; synchronous feed, no queue waits');
  // One segment (the walks and their caps run per segment), then the
  // FM-index sidecar for leading-* wildcards and fuzzy words.
  stageWatch.reset();
  index.openWriter().mergeAndClose();
  stdout.writeln('  stage: merge into one segment: ${_ms(stageWatch.elapsedMilliseconds)}');
  stdout.writeln('  stage memory: merge into one segment: ${mem.take()}');
  final fmWatch = Stopwatch()..start();
  try {
    final built = index.buildFmSidecar();
    stdout.writeln('  stage memory: FM-index sidecar: ${mem.take()}');
    final fmi = Directory(dir)
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.fmi'))
        .fold<int>(0, (n, f) => n + f.lengthSync());
    stdout.writeln(built
        ? 'FM sidecar: ${fmWatch.elapsedMilliseconds} ms, ${(fmi / 1e6).toStringAsFixed(1)} MB'
        : 'FM sidecar not built (several segments or no terms): leading-* and fuzzy use the walk');
  } catch (e) {
    stderr.writeln('FM sidecar FAILED: $e (the index is complete; leading-* and fuzzy use the walk)');
    rethrow;
  }
  stdout.writeln('process peak RSS: ${(ProcessInfo.maxRss / 1e6).toStringAsFixed(1)} MB');
  stdout.writeln('Indexed $position lines into $dir in ${sw.elapsed.inMilliseconds} ms; '
      'payload ${index.info().payload}');
  index.close();
}

/// The `search` index reads lines of parts (IndexOptions.textParts): every
/// line text it checks or shows is the line with its notes.
var _textParts = false;

Map<int, String> _lineTexts(SeforimDb db, Iterable<int> ids) =>
    _textParts ? db.lineTextsWithNotes(ids) : db.lineTexts(ids);

Map<int, SnippetText> _snippetTexts(SeforimDb db, Iterable<int> lineIds, Iterable<int> shortLineIds) =>
    _textParts
        ? db.snippetTextsWithNotes(lineIds, shortLineIds)
        : db.snippetTexts(lineIds, shortLineIds);

String _ms(int ms) => ms < 1000 ? '$ms ms' : '${(ms / 60000).toStringAsFixed(2)} min';

/// Peak process memory of one build stage (issue #20). The OS keeps only a
/// lifetime peak (`ProcessInfo.maxRss`: Windows PeakWorkingSetSize, Linux
/// ru_maxrss), so a stage's peak is the RSS sampled after every engine batch,
/// raised to the lifetime peak when that grew during the stage (then the stage
/// set it: exact). A merge or FM sidecar build is one native call: its peak is
/// exact when it set a new lifetime peak, else only its start/end are seen.
class _StageMemory {
  _StageMemory() {
    _restart();
  }
  late int _startRss, _startPeak, _max;
  void _restart() {
    _startRss = ProcessInfo.currentRss;
    _startPeak = ProcessInfo.maxRss;
    _max = _startRss;
  }

  void sample() {
    final r = ProcessInfo.currentRss;
    if (r > _max) _max = r;
  }

  String take() {
    sample();
    final peak = ProcessInfo.maxRss;
    var p = _max;
    if (peak > _startPeak && peak > p) p = peak;
    final d = p - _startRss;
    _restart();
    return 'peak ${(p / 1e6).toStringAsFixed(1)} MB (${d >= 0 ? '+' : ''}${(d / 1e6).toStringAsFixed(1)} MB over the stage start)';
  }
}

/// Issue #13: a hit on a notes line names its source.
String _noteTag(SeforimDb db, int lineId, int bookId) {
  final s = db.noteSource(lineId, bookId);
  return s == null ? '' : ' [note ${s.noteIndex} of line ${s.sourceLineId}, book ${s.sourceBookId}]';
}

const _open = '⟦', _close = '⟧';

/// Snippet text with marks bracketed and HTML stripped. Each piece is
/// stripped on its own, so a mark that ends inside a tag cannot swallow
/// its bracket.
String _render(String text, Snippet s) {
  String plain(String t) =>
      t.replaceAll('&nbsp;', ' ').replaceAll(RegExp(r'<[^>]*>?'), ' ').replaceAll(RegExp(r'^[^<]*>'), ' ');
  final b = StringBuffer();
  if (s.leadingEllipsis) b.write('… ');
  var at = s.start;
  for (final m in s.marks) {
    if (m.start < at || m.start + m.length > s.end) continue;
    b
      ..write(plain(text.substring(at, m.start)))
      ..write(_open)
      ..write(plain(text.substring(m.start, m.start + m.length)).trim())
      ..write(_close);
    at = m.start + m.length;
  }
  b.write(plain(text.substring(at, s.end)));
  if (s.trailingEllipsis) b.write(' …');
  return b.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// The page's withContext (KitveiHakodesh fullTextSearchSnippets.ts): plain
/// context for a short window, the last [words] words of the text before and
/// the first [words] after, tags stripped, "…" where the context is cut. A side
/// the window itself already cut (its own "…") gets no context.
String _withContext(String window, SnippetText text, Snippet s, int words) {
  List<String> wordsOf(String t) => t
      .replaceAll('&nbsp;', ' ')
      .replaceAll(RegExp(r'<[^>]*>?'), ' ')
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();
  var out = window;
  if (text.before.isNotEmpty && !s.leadingEllipsis) {
    final all = wordsOf(text.before);
    final kept = all.length > words ? all.sublist(all.length - words) : all;
    if (kept.isNotEmpty) out = '${kept.length < all.length ? '…' : ''}${kept.join(' ')} $out';
  }
  if (text.after.isNotEmpty && !s.trailingEllipsis) {
    final all = wordsOf(text.after);
    final kept = all.length > words ? all.sublist(0, words) : all;
    if (kept.isNotEmpty) out = '$out ${kept.join(' ')}${kept.length < all.length ? '…' : ''}';
  }
  return out;
}

Future<void> _search(SeforimDb db, String dir, Map<String, String?> o, String query) async {
  if (query.trim().isEmpty) {
    stderr.writeln('empty query');
    exit(64);
  }
  final index = SeforimIndex.open(dir);
  final info = index.info();
  _textParts = info.textParts;
  if (info.oldNoteLayout) {
    stderr.writeln('the index was built with the old appended footnote layout: rebuild it (build --text-parts)');
    exit(65);
  }
  final request = _buildRequest(db, info, o, query);
  final contextWords = request.contextWords;

  // Otzaria's line kind (a pattern crossing spaces, ^, $, \b): candidates the
  // texts decide (the pages below keep the passing ones, as without positions)
  final textDecided = request.lineRegex != null;

  final limit = _int(o, 'limit') ?? 100, offset = _int(o, 'offset') ?? 0;
  final titles = db.bookTitles();
  // The plain result page goes through the package's non-blocking API
  // (issue #16): the search runs on a worker isolate, hits and snippets come
  // back as Futures, texts are still read here. Grouping and exact counts
  // keep the sync session.
  if (o['group'] != 'section' && !o.containsKey('count')) {
    index.close();
    await _pageAsync(db, dir, o['native'], request, contextWords, titles, limit, offset, _int(o, 'pages') ?? 1,
        info.positions && !textDecided);
    return;
  }
  final sw = Stopwatch()..start();
  await _findRegexWords(db, index, request, _textParts);
  final session = index.search(request);
  final searchMs = sw.elapsedMilliseconds;
  final searchInfo = session.info();
  for (final n in searchInfo.notices) {
    stderr.writeln('notice: $n');
  }
  if (searchInfo.truncated) stderr.writeln('truncated: a walk hit its expansion cap');

  // The negative sameSection scope is the engine's (the index keeps each
  // line's section id): the hits come back already filtered.
  final hits = session.allHits().toList();

  // KitveiHakodesh (Core 5e1091b8): a hit's snippet is the window the check
  // located over the matched line alone; a SHORT window (fewer words than the
  // context) is shown with its same-book +-2 neighbour lines as PLAIN context,
  // never located again. One SQL statement fetches the context of every short
  // row on the page.
  List<String> renderAll(List<(PlacedHit, String, Snippet)> rows) {
    bool isShort(Snippet s) => s.isShort(contextWords) && s.breakAt == null;
    final context = _snippetTexts(db, const [], [
      for (final r in rows)
        if (isShort(r.$3)) r.$1.lineId
    ]);
    return [
      for (final (h, text, s) in rows)
        isShort(s) && context[h.lineId] != null
            ? _withContext(_render(text, s), context[h.lineId]!, s, contextWords)
            : _render(text, s)
    ];
  }

  final grouping = switch (o['group']) {
    'section' => Grouping.sameSection,
    _ => null,
  };
  if (grouping != null) {
    _grouped(db, index, session, hits, request, o, grouping, titles, limit, offset, sw, searchMs, renderAll);
    index.close();
    return;
  }

  // The plain result pages: KitveiHakodesh's snippet model (_showPages).
  await _showPages(
      db,
      titles,
      info.positions && !textDecided,
      contextWords,
      limit,
      offset,
      _int(o, 'pages') ?? 1,
      session.hitCount,
      (from, count) async => session.hits(from, count),
      (from, count) async => session.wordWindows(from, count),
      (windows, lineTexts, nextTexts) async => session.finishWindows(windows, lineTexts, nextTexts),
      (first, batch, lineTexts, nextTexts) async => batch.any((h) => h.nextLineId != null)
          ? session.locatePairs(lineTexts, nextTexts)
          : session.locateLines([
              for (var i = 0; i < batch.length; i++) HitLines(first + i, [(batch[i].lineId, lineTexts[i])])
            ]), () async {
    final terms = session.takeNewTerms();
    stdout.writeln('Query: ${_label(request)}, matching lines: ${session.hitCount}'
        ', search ${searchMs}ms, '
        'page ${sw.elapsedMilliseconds}ms');
    stdout.writeln('Matched words: ${terms.take(30).join(', ')}${terms.length > 30 ? ' …' : ''}');
    if (o.containsKey('count')) _printCounts(db, session, titles);
  });
  session.close();
  index.close();
}

/// The step before a search with regex words in one book ([BookRegex]), as [SeforimLibrary] takes
/// it: part of the search's time.
Future<void> _findRegexWords(SeforimDb db, SeforimIndex index, SearchOptions request, bool textParts) async {
  final regex = BookRegex.open(index, request);
  if (regex == null) return;
  try {
    for (var ids = regex.wanted(1000); ids.isNotEmpty; ids = regex.wanted(1000)) {
      regex.addLines(ids, await readLines(db, _check(Int64List.fromList(ids), textParts)));
    }
    regex.fillTerms(request);
  } finally {
    regex.close();
  }
}

LineCheck _check(Int64List ids, bool textParts) => (lines: ids, next: null, given: const {}, textParts: textParts);

/// The result page through [SearchWorker] (issue #16): the same hits,
/// snippets and output as the sync path, with the engine on a worker isolate.
/// `typespeed`: the time to the first page of ready results through the simple API the app calls
/// ([SeforimLibrary.search]: worker isolate, streamed search; [SeforimLibrary.rows]: the page's texts
/// from seforim.db, located snippets, short rows' context, references and titles). The clock starts at
/// the search call and stops when the first `--page` rows (default 50) are in the caller's hands;
/// the subscription is then cancelled (the rest of the list is not a goal), and no search is held, so
/// every run searches. The library (worker +
/// index) is opened before the clock, timed apart. Run 0 = cold (the process's first search), then
/// `--runs` warm runs (default 5). One JSON line per run on stdout.
Future<void> _typespeed(SeforimDb db, String dir, Map<String, String?> o, String query) async {
  final openWatch = Stopwatch()..start();
  final lib = await SeforimLibrary.open(dir, source: db, opener: SeforimDb.opener(db.path, zstdLib: o['zstd']), nativePath: o['native'], warm: !o.containsKey('no-warm'));
  final info = await lib.worker.info();
  stdout.writeln(jsonEncode({'open_ms': openWatch.elapsedMicroseconds / 1000}));
  try {
    final request = _buildRequest(db, info, o, query);
    if (o['dump-request'] != null) File(o['dump-request']!).writeAsStringSync(jsonEncode(request.toJson()));
    final page = _int(o, 'page') ?? 50, runs = _int(o, 'runs') ?? 5;
    lib.maxHeldSearches = 0;
    for (var run = 0; run <= runs; run++) {
      final sw = Stopwatch()..start();
      final lists = StreamIterator(lib.search(request));
      while (await lists.moveNext()) {
        if (lists.current.length >= page || lists.current.complete) break;
      }
      final first = lists.current;
      final rows = await lib.rows(first, 0, page);
      final ms = sw.elapsedMicroseconds / 1000;
      await lists.cancel();
      stdout.writeln(jsonEncode({
        'run': run,
        'first_ms': ms,
        'rows': rows.length,
        'snippets': rows.where((h) => h.snippet != null).length,
        'hits_so_far': first.hitCount,
        'complete': first.complete,
      }));
    }
  } finally {
    await lib.close();
  }
}

/// `parity`: what the Otzaria comparison compares, as one JSON line: `total` / `by_book` = the exact
/// counts (every hit passing every filter, texts validated where the engine needs them, as `--count`),
/// `page` = the first `--page` rows (default 50) the simple API ([SeforimLibrary.search]) shows, as
/// `[bookId, lineId]` in result order.
Future<void> _parity(SeforimDb db, String dir, Map<String, String?> o, String query) async {
  final index = SeforimIndex.open(dir);
  final out = <String, Object?>{};
  try {
    final request = _buildRequest(db, index.info(), o, query);
    if (o['dump-request'] != null) File(o['dump-request']!).writeAsStringSync(jsonEncode(request.toJson()));
    await _findRegexWords(db, index, request, index.info().textParts);
    final session = index.search(request);
    try {
      final info = session.info();
      completeCounts(db, session, textParts: index.info().textParts);
      final c = session.counts();
      out.addAll({
        'total': c.total,
        'candidates': session.hitCount,
        'truncated': info.truncated,
        'notices': info.notices,
        'by_book': {for (final e in c.byBook.entries) '${e.key}': e.value},
      });
    } finally {
      session.close();
    }
  } finally {
    index.close();
  }
  final pageSize = _int(o, 'page') ?? 50;
  final lib = await SeforimLibrary.open(dir, source: db, opener: SeforimDb.opener(db.path, zstdLib: o['zstd']), nativePath: o['native']);
  try {
    final request = _buildRequest(db, await lib.worker.info(), o, query);
    final list = await lib.search(request).last;
    out['page'] = [for (final h in await lib.rows(list, 0, pageSize)) [h.bookId, h.lineId]];
  } finally {
    await lib.close();
  }
  stdout.writeln(jsonEncode(out));
}

/// The engine request of the `search` options (Otzaria's query model, [OtzariaSearch]).
SearchOptions _buildRequest(SeforimDb db, IndexInfo info, Map<String, String?> o, String query) {
  final words = oq.splitQueryWords(query);
  // a,b alternatives per word (Otzaria's alternativeWords map).
  final alts = <int, List<String>>{};
  final mainWords = <String>[];
  for (var i = 0; i < words.length; i++) {
    final parts = words[i].split(',').where((p) => p.isNotEmpty).toList();
    mainWords.add(parts.first);
    if (parts.length > 1) alts[i] = parts.sublist(1);
  }
  const flagToOption = {
    'grammar-prefixes': OtzariaOption.grammaticalPrefixes,
    'grammar-suffixes': OtzariaOption.grammaticalSuffixes,
    'prefixes': OtzariaOption.prefixes,
    'suffixes': OtzariaOption.suffixes,
    'ktiv': OtzariaOption.fullOrDefective,
    'partial': OtzariaOption.partial,
    'typos': OtzariaOption.typoTolerance,
    'ignore-gershayim': OtzariaOption.ignoreGershayim,
    'aramaic-prefixes': OtzariaOption.aramaicPrefixes,
    'aramaic-suffixes': OtzariaOption.aramaicSuffixes,
    'nikud': OtzariaOption.nikud,
    'teamim': OtzariaOption.teamim,
    'translation': OtzariaOption.aramaicTranslation,
    'acronym': OtzariaOption.acronyms,
  };
  // The negative words: a,b alternatives per word (negativeAlternativeWords)
  // and, with --exclude-options, their own option set on every negative word
  // (Otzaria's negative options as the app sends them, per word).
  final negWords = <String>[];
  final negAlts = <int, List<String>>{};
  for (final w in oq.splitQueryWords(o['exclude'] ?? '')) {
    final parts = w.split(',').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) continue;
    if (parts.length > 1) negAlts[negWords.length] = parts.sublist(1);
    negWords.add(parts.first);
  }
  final negOptions = o['exclude-options']
      ?.split(',')
      .map((f) => f.trim())
      .where((f) => f.isNotEmpty)
      .map((f) => flagToOption[f] ?? (throw ArgumentError('--exclude-options: unknown option "$f"')))
      .toSet();
  final contextWords = _int(o, 'context') ?? 8;
  final req = OtzariaSearch(
    // a user regex /.../ goes whole (Otzaria's UserRegexQuery); else the words without their a,b alternatives
    query: isUserRegex(query) ? query.trim() : mainWords.join(' '),
    mode: SearchMode.values.byName(o['mode'] ?? 'advanced'),
    globalOptions: {
      for (final e in flagToOption.entries)
        if (o.containsKey(e.key)) e.value: true
    },
    alternativeWords: alts,
    distance: _int(o, 'distance') ?? 0,
    anyOrder: o.containsKey('any-order'),
    wordMatchMode: switch (o['match'] ?? 'all') {
      'any' => WordMatchMode.anyWord,
      'most' => WordMatchMode.mostWords,
      'atleast' => WordMatchMode.atLeast,
      _ => WordMatchMode.all,
    },
    wordMatchCount: _int(o, 'match-count') ?? 1,
    negativeQuery: negWords.join(' '),
    negativeDistance: _int(o, 'exclude-distance'),
    negativeWordOptions: negOptions == null ? null : {for (var i = 0; i < negWords.length; i++) i: negOptions},
    negativeAlternativeWords: negAlts,
    acronymLexicon: o['acronyms'] == null ? null : AcronymLexicon.load(o['acronyms']!),
    translations: o['dictionary'] == null ? null : TranslationLexicon.load(o['dictionary']!),
    magicDictionary: o['lexical'] == null ? null : LexicalDb.open(o['lexical']!),
    negativeScope: switch (o['exclude-scope'] ?? 'distance') {
      'paragraph' => NegativeScope.sameParagraph,
      'section' => NegativeScope.sameSection,
      _ => NegativeScope.wordDistance,
    },
    fuzzyDistance: _int(o, 'fuzzy-distance') ?? 1,
    prefixMaxLetters: _int(o, 'prefix-max'),
    suffixMaxLetters: _int(o, 'suffix-max'),
    partOfWordMaxLetters: _int(o, 'partial-max'),
    grammarPrefixMaxLetters: _int(o, 'grammar-prefix-max'),
    marksIndex: info.keepMarks,
    positionsIndex: info.positions,
    customSpacing:
        o['spacing'] == null ? null : {for (final (i, g) in o['spacing']!.split(',').indexed) i: int.parse(g.trim())},
    // Otzaria's positive scope and cross-line rule: the profile decides both
    scope: switch (o['scope']) {
      'paragraph' => ProximityScope.sameParagraph,
      'section' => ProximityScope.sameSection,
      _ => ProximityScope.wordDistance,
    },
    crossLine: o.containsKey('cross-line'),
    // the demo prints seforim.db's heRef
    hitReference: HitReference.heRef,
  );
  final request = req.toOptions(contextWords: contextWords);
  final bookFilter = o['book'] == null ? null : db.booksMatching(o['book']!);
  // filtered search by book: done by the engine (book_id is in the index)
  if (bookFilter != null) request.books = bookFilter.toList();
  // --books 1,2,3: these book ids (the speed harness's book filters)
  if (o['books'] != null) request.books = [for (final b in o['books']!.split(',')) int.parse(b.trim())];
  // Otzaria's sortBy
  request.order = switch (o['order'] ?? 'catalog') {
    'relevance' => ResultsOrder.relevance,
    'catalog' || 'catalogue' => ResultsOrder.catalog,
    'generation' => ResultsOrder.generation,
    final other => throw ArgumentError('--order: catalog, relevance or generation, not "$other"'),
  };
  // generation order: the app's per-book generation (chronologicalOrderForBook) from a JSON
  // file {"bookId": generation} (--generations); books absent come last
  if (request.order == ResultsOrder.generation && o['generations'] != null) {
    final m = jsonDecode(File(o['generations']!).readAsStringSync()) as Map<String, dynamic>;
    request.bookGenerations.addAll({for (final e in m.entries) int.parse(e.key): e.value as int});
  }
  // relevance: base books (isBaseBook) first within each tier (issue #6)
  if (request.order == ResultsOrder.relevance) request.baseBooks.addAll(db.baseBooks());
  request.bm25Relevance = o.containsKey('bm25-relevance') || o.containsKey('otzaria-relevance');
  if (o['max-expanded'] != null) request.maxExpandedTerms = int.parse(o['max-expanded']!);
  // --typo-mode: the engine's own typo modes beside the profile's sampled list (the speed harness)
  if (o['typo-mode'] case final m?) {
    request.typoMode = TypoMode.values.firstWhere((t) => t.wire == m,
        orElse: () => throw ArgumentError('--typo-mode: edit_roots, sampled_list or full_edit1, not "$m"'));
  }
  req.warnings.toSet().forEach((w) => stderr.writeln('warning: $w'));
  // positions index: each hit keeps the window decided during the search
  // (word-level descriptor); display only finishes it with the text
  request.wordWindows = info.positions;
  return request;
}

Future<void> _pageAsync(SeforimDb db, String dir, String? nativePath, SearchOptions request, int contextWords,
    Map<int, String> titles, int limit, int offset, int pages, bool positions) async {
  final worker = await SearchWorker.spawn(dir, nativePath: nativePath);
  final sw = Stopwatch()..start(); // as the sync path: the search, not the isolate start
  final cancel = SearchCancelToken();
  try {
    if (await AsyncBookRegex.open(worker, request, cancel: cancel) case final regex?) {
      try {
        for (var more = true; more;) {
          final lines = await regex.wanted(1000);
          more = lines.more;
          if (lines.ids.isNotEmpty) await regex.addLines(lines.ids, await readLines(db, _check(lines.ids, _textParts)));
        }
        request = await regex.filled();
      } finally {
        await regex.close();
      }
    }
    final session = await worker.search(request, cancel: cancel);
    final searchMs = sw.elapsedMilliseconds;
    try {
      final searchInfo = await session.info();
      for (final n in searchInfo.notices) {
        stderr.writeln('notice: $n');
      }
      if (searchInfo.truncated) stderr.writeln('truncated: a walk hit its expansion cap');
      await _showPages(
          db,
          titles,
          positions,
          contextWords,
          limit,
          offset,
          pages,
          session.hitCount,
          (from, count) => session.hits(from, count),
          (from, count) => session.wordWindows(from, count),
          (windows, lineTexts, nextTexts) => session.finishWindows(windows, lineTexts, nextTexts),
          (first, batch, lineTexts, nextTexts) => batch.any((h) => h.nextLineId != null)
              ? session.locatePairs(lineTexts, nextTexts)
              : session.locateLines([
                  for (var i = 0; i < batch.length; i++) HitLines(first + i, [(batch[i].lineId, lineTexts[i])])
                ]), () async {
        final terms = await session.takeNewTerms();
        stdout.writeln('Query: ${_label(request)}, matching lines: ${session.hitCount}'
            ', search ${searchMs}ms, page ${sw.elapsedMilliseconds}ms (worker isolate)');
        stdout.writeln('Matched words: ${terms.take(30).join(', ')}${terms.length > 30 ? ' …' : ''}');
      });
    } finally {
      await session.close();
    }
  } finally {
    await worker.close();
  }
}

/// The plain result pages, page by page, in KitveiHakodesh's snippet model
/// (Core SearchInBatches / BuildBatch, the service's ftsSnippetTexts, the
/// page's ensureSnippets):
///
/// - each hit's window is decided ONCE. Index without positions (FtsLib): the
///   search reads the texts of a batch of 256 hits, locates them, keeps the ones
///   that pass; index with positions: every hit passed during the search
///   (issue #21) with its window decided from the positions (word-level
///   descriptor, `wordWindows`), so no text is read during the search; a row
///   reached for display is finished with its text (`finishWindows`: context,
///   marks and offsets only, no window search; a cross-line pair, which has no
///   descriptor, is located from its two lines).
/// - the first [seedSnippetTextHitCount] passing hits' texts ride along (the
///   batch already read them); a later row's text is fetched when its page is
///   shown, at most [snippetFetchBatch] ids per request, [snippetLookAhead] rows
///   ahead / [snippetLookBehind] behind, a SHORT row's +-2 neighbour lines in the
///   same statement, cached ([SnippetTextCache]).
Future<void> _showPages(
  SeforimDb db,
  Map<int, String> titles,
  bool positions,
  int contextWords,
  int limit,
  int offset,
  int pages,
  int hitCount,
  Future<List<PlacedHit>> Function(int from, int count) hits,
  Future<List<WordWindow>> Function(int from, int count) windowsOf,
  Future<List<Snippet?>> Function(List<WordWindow> windows, List<String> lineTexts, List<String?> nextTexts) finish,
  Future<List<Snippet?>> Function(int first, List<PlacedHit> batch, List<String> lineTexts, List<String?> nextTexts)
      locate,
  Future<void> Function() header,
) async {
  final cache = SnippetTextCache((ids, shorts) => _snippetTexts(db, ids, shorts));
  bool isShort(Snippet s) => s.isShort(contextWords) && s.breakAt == null;
  SnippetRow rowOf(PlacedHit h, Snippet s) => (lineId: h.lineId, short: isShort(s));
  List<SnippetRow> linesOf(PlacedHit h) =>
      [(lineId: h.lineId, short: false), if (h.nextLineId != null) (lineId: h.nextLineId!, short: false)];

  final rows = <(PlacedHit, Snippet)>[]; // passing hits from [offset] on, located
  var hitNo = 0, passed = 0;
  if (positions) hitNo = passed = offset < hitCount ? offset : hitCount; // every hit passes

  // Locates hits until [need] rows exist or the hits run out.
  Future<void> fill(int need) async {
    while (rows.length < need && hitNo < hitCount) {
      if (positions) {
        // the rows to show plus the lookahead: their texts in one request each 200
        final batch = await hits(hitNo, need - rows.length + snippetLookAhead);
        if (batch.isEmpty) break;
        final shown = batch.sublist(0, need - rows.length < batch.length ? need - rows.length : batch.length);
        await cache.ensure([for (final h in batch) ...linesOf(h)]);
        String textOf(int id) => cache.textOf((lineId: id, short: false))?.text ?? '';
        final windows = await windowsOf(hitNo, shown.length);
        final snippets = await finish(
            windows.length == shown.length ? windows : List.filled(shown.length, WordWindow.none),
            [for (final h in shown) textOf(h.lineId)],
            [for (final h in shown) h.nextLineId == null ? null : textOf(h.nextLineId!)]);
        hitNo += shown.length;
        for (var i = 0; i < shown.length; i++) {
          if (snippets[i] != null) rows.add((shown[i], snippets[i]!));
        }
        continue;
      }
      final batch = await hits(hitNo, 256);
      if (batch.isEmpty) break;
      final first = hitNo;
      hitNo += batch.length;
      final texts = _lineTexts(db, [
        ...batch.map((h) => h.lineId),
        for (final h in batch)
          if (h.nextLineId != null) h.nextLineId!
      ]);
      final lineTexts = [for (final h in batch) texts[h.lineId] ?? ''];
      final nextTexts = [for (final h in batch) h.nextLineId == null ? null : texts[h.nextLineId] ?? ''];
      final snippets = await locate(first, batch, lineTexts, nextTexts);
      final seedShort = <int>[];
      for (var i = 0; i < batch.length; i++) {
        final s = snippets[i];
        if (s == null) continue;
        // seed: the first passing hits keep the texts the batch read (Core SeedSnippetTexts)
        if (passed < seedSnippetTextHitCount) {
          if (isShort(s)) {
            seedShort.add(batch[i].lineId);
          } else {
            cache.seed([
              SnippetText(batch[i].lineId, lineTexts[i], '', ''),
              if (batch[i].nextLineId != null) SnippetText(batch[i].nextLineId!, nextTexts[i]!, '', ''),
            ]);
          }
        }
        if (passed++ >= offset) rows.add((batch[i], s));
      }
      // the seeded short rows' context: one statement for the batch
      if (seedShort.isNotEmpty) cache.seed(_snippetTexts(db, const [], seedShort).values, withContext: true);
    }
  }

  await fill(limit);
  await header();
  for (var page = 0; page < pages; page++) {
    final from = page * limit;
    if (page > 0) await fill(from + limit);
    if (from >= rows.length) break;
    final count = from + limit > rows.length ? rows.length - from : limit;
    // the rows shown, with the lookahead, before any of them is printed
    final display = [for (final (h, s) in rows) rowOf(h, s)];
    await cache.ensureAround(display, from, count);
    await cache.ensure([for (final (h, _) in rows.sublist(from, from + count)) ...linesOf(h).skip(1)]);
    final shown = rows.sublist(from, from + count);
    final refs = db.heRefs(shown.map((r) => r.$1.lineId));
    if (pages > 1) stdout.writeln('-- page ${page + 1} (rows ${offset + from + 1}-${offset + from + count}) --');
    var n = offset + from;
    for (final (h, s) in shown) {
      final t = cache.textOf(rowOf(h, s)) ?? SnippetText(h.lineId, '', '', '');
      final text =
          s.breakAt == null ? t.text : '${t.text}\n${cache.textOf((lineId: h.nextLineId!, short: false))?.text ?? ''}';
      final window = _render(text, s);
      final row = isShort(s) ? _withContext(window, t, s, contextWords) : window;
      stdout.writeln('${++n}. ${titles[h.bookId] ?? h.bookId} | ${refs[h.lineId] ?? ''}  (line ${h.lineId})'
          '${_noteTag(db, h.lineId, h.bookId)}');
      stdout.writeln('   $row');
    }
  }
  stderr.writeln('snippet texts: ${cache.requests} on-demand requests (at most $snippetFetchBatch ids each)');
}

/// Exact totals (Otzaria's count / countByBook) from the engine: when no
/// text-level check applies the hit list is the answer, otherwise the texts
/// are fed in hit order (a hit's next line too, cross-line) and the engine
/// validates them.
void _printCounts(SeforimDb db, SearchSession session, Map<int, String> titles) {
  final sw = Stopwatch()..start();
  completeCounts(db, session, textParts: _textParts);
  final c = session.counts();
  stdout.writeln('Exact count: ${c.total} lines in ${c.byBook.length} books '
      '(${session.countNeedsText ? 'texts validated' : 'no text needed'}, '
      '${sw.elapsedMilliseconds < 1000 ? '${sw.elapsedMilliseconds} ms' : '${(sw.elapsedMilliseconds / 60000).toStringAsFixed(2)} min'})');
  final top = c.byBook.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  for (final e in top.take(5)) {
    stdout.writeln('  ${titles[e.key] ?? e.key}: ${e.value}');
  }
}

/// Otzaria's grouped results (see lib/grouping.dart). Groups are formed over
/// the raw hits, as Otzaria's GroupCollector does. A card's representative is
/// its first member, in hit order, whose snippet passes the filters; a
/// group with none is not shown. Counts are raw members (Otzaria's "found X
/// results in range").
void _grouped(
  SeforimDb db,
  SeforimIndex index,
  SearchSession session,
  List<PlacedHit> all,
  SearchOptions request,
  Map<String, String?> o,
  Grouping grouping,
  Map<int, String> titles,
  int limit,
  int offset,
  Stopwatch sw,
  int searchMs,
  List<String> Function(List<(PlacedHit, String, Snippet)>) renderAll,
) {
  final texts = <int, String>{};
  // the index's section keys, read in one pass
  final keys = session.sectionKeys([for (final h in all) h.lineId]);
  final sections = {for (var i = 0; i < all.length; i++) all[i].lineId: keys[i]};
  final groups = groupInOrder<PlacedHit>(
    all,
    (h) => groupKey(grouping, sectionKey: sections[h.lineId] ?? 0, lineId: h.lineId),
  );

  final cards = <(HitGroup<PlacedHit>, PlacedHit, String, Snippet)>[];
  var shown = 0;
  for (final g in groups) {
    if (cards.length >= limit) break;
    // the representative: first member whose snippet passes
    (PlacedHit, String, Snippet)? rep;
    for (var i = 0; i < g.members.length && rep == null; i += 64) {
      final part = g.members.sublist(i, i + 64 > g.members.length ? g.members.length : i + 64);
      final have = part.every((h) => texts.containsKey(h.lineId));
      final t = have ? texts : _lineTexts(db, part.map((h) => h.lineId));
      final lineTexts = [for (final h in part) t[h.lineId] ?? ''];
      final snippets = session.locateBatch(lineTexts);
      for (var j = 0; j < part.length; j++) {
        final s = snippets[j];
        if (s != null) {
          rep = (part[j], lineTexts[j], s);
          break;
        }
      }
    }
    if (rep == null) continue;
    if (shown++ < offset) continue;
    cards.add((g, rep.$1, rep.$2, rep.$3));
  }

  final refs = db.heRefs([
    for (final c in cards) ...[
      c.$2.lineId,
      ...c.$1.members.where((m) => m != c.$2).take(mergedSiblingsCap).map((m) => m.lineId)
    ]
  ]);
  stdout.writeln('Query: ${_label(request)}, matching lines: ${session.hitCount}, '
      'groups: ${groups.length} (${grouping.name}), search ${searchMs}ms, '
      'page ${sw.elapsedMilliseconds}ms');
  var n = offset;
  final rendered = renderAll([for (final c in cards) (c.$2, c.$3, c.$4)]);
  var k = 0;
  for (final (g, h, _, _) in cards) {
    final count = '${g.members.length}';
    stdout.writeln(
        '${++n}. ${titles[h.bookId] ?? h.bookId} | ${refs[h.lineId] ?? ''}  (line ${h.lineId})${_noteTag(db, h.lineId, h.bookId)} '
        '[$count results]');
    stdout.writeln('   ${rendered[k++]}');
    for (final m in g.members.where((m) => m != h).take(mergedSiblingsCap)) {
      stdout.writeln('     - ${titles[m.bookId] ?? m.bookId} | ${refs[m.lineId] ?? ''}  (line ${m.lineId})');
    }
  }
  session.close();
}

/// The request's words for display (the engine takes words + flags).
String _label(SearchOptions o) =>
    o.lineRegex ?? [for (final t in o.terms) if (t.exclude != true) t.regex ?? t.wildcard ?? t.text].join(' ');
