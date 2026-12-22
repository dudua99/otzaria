// 7783c local measurement harness — NOT for a PR.
// Real engine (native build) + real v41 index at $IDX7783.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/library_line_source.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as utils;
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../support/search_engine_test_init.dart';

Map<String, Map<String, bool>> opts(String q, List<String> names) {
  if (names.isEmpty) return const {};
  final words = q.split(' ');
  return {
    for (var i = 0; i < words.length; i++)
      '${words[i]}_$i': {for (final n in names) n: true},
  };
}

class Kind {
  final String name;
  final SearchMode mode;
  final int distance;
  final List<String> options;
  final bool alts;
  const Kind(this.name, this.mode,
      {this.distance = 0, this.options = const [], this.alts = false});
}

final kinds = [for (final k in _kinds) if (Platform.environment['KINDS7783'] == null || Platform.environment['KINDS7783']!.split(',').contains(k.name)) k];
const _kinds = [
  Kind('exact', SearchMode.exact),
  Kind('adv-plain', SearchMode.advanced),
  Kind('adv-dist3', SearchMode.advanced, distance: 3),
  Kind('adv-prefix', SearchMode.advanced, options: ['קידומות']),
  Kind('adv-suffix', SearchMode.advanced, options: ['סיומות']),
  Kind('adv-gram', SearchMode.advanced,
      options: ['קידומות דקדוקיות', 'סיומות דקדוקיות']),
  Kind('adv-full-spelling', SearchMode.advanced, options: ['כתיב מלא/חסר']),
  Kind('adv-part-of-word', SearchMode.advanced, options: ['חלק ממילה']),
  Kind('adv-alternatives', SearchMode.advanced, alts: true),
  Kind('adv-typo', SearchMode.advanced, options: ['שגיאות כתיב']),
  Kind('adv-aramaic', SearchMode.advanced,
      options: ['קידומות ארמיות', 'סיומות ארמיות']),
  Kind('adv-ignore-quotes', SearchMode.advanced, options: ['התעלם מגרשיים']),
  Kind('adv-nikud', SearchMode.advanced, options: ['ניקוד']),
  Kind('fuzzy1', SearchMode.fuzzy, distance: 1),
  Kind('fuzzy2', SearchMode.fuzzy, distance: 2),
];

const queries = ['אמר', 'ירושלים', 'אמר רבי', 'קל וחומר', 'משה רבנו עליו השלום'];

SearchEngineRequest requestFor(Kind k, String q, int id) => SearchEngineRequest(
  query: q,
  facets: [Platform.environment['FACET7783'] ?? '/'],
  limit: 100,
  distance: k.distance,
  searchMode: k.mode,
  order: ResultsOrder.generation,
  searchOptions: opts(q, k.options),
  alternativeWords: k.alts
      ? const {
          0: ['אומר', 'דיבר'],
        }
      : const {},
  cancelRequestId: id,
);

double med(List<double> v) {
  final s = [...v]..sort();
  return s[s.length ~/ 2];
}

Future<void> main() async {
  final ready = await tryInitSearchEngine();
  final idx = Platform.environment['IDX7783'] ?? '/opt/dl/idx/index';
  final reps = int.parse(Platform.environment['REPS7783'] ?? '5');

  test('7783c app layer', () async {
    if (!ready) fail('engine not ready');
    final db = Platform.environment['DB7783'];
    if (db != null) {
      final ok = await LibraryLineSource.ensureHostSqlite();
      await configureLineSource(dbPath: db);
      // ignore: avoid_print
      print('LINESOURCE host=$ok status=${await lineSourceStatus()}');
    }
    final att = Platform.environment['ATT7783'];
    if (att != null) {
      await configureAttachedLineSource(
          slug: 'unoff', dbPath: att, immutable: true);
    }
    final engine = await SearchEngine.newInstance(path: idx);
    final repo = SearchRepository(
      engineProvider: () async => RustSearchEngineOperations(engine),
    );
    var id = 1000;
    // warm-up
    await repo.searchTextsStreamWithCounts(
      requestFor(kinds.first, 'שלום', ++id), chunkSize: 50).drain<void>();

    final rows = <String, List<List<double>>>{};
    for (var rep = 0; rep < reps; rep++) {
      for (final k in kinds) {
        for (final q in queries) {
          final rev0 = utils.highlightPatternRevision.value;
          final revAt = Completer<double>();
          final sw = Stopwatch()..start();
          void onRev() {
            if (!revAt.isCompleted) {
              revAt.complete(sw.elapsedMicroseconds / 1000);
            }
          }

          utils.highlightPatternRevision.addListener(onRev);
          double? counts, firstChunk;
          var n = 0;
          var emits = 0;
          final texts = <String>[];
          final statuses = <String, int>{};
          await for (final u in repo.searchTextsStreamWithCounts(
              requestFor(k, q, ++id), chunkSize: 50)) {
            emits++;
            if (u.totalCount != null) counts ??= sw.elapsedMicroseconds / 1000;
            if (u.results.isNotEmpty) {
              firstChunk ??= sw.elapsedMicroseconds / 1000;
            }
            n += u.results.length;
            for (final r in u.results) {
              texts.add(r.text);
              final key = '${r.filePath.startsWith('db:') ? 'att' : 'lib'}-${r.textStatus.name}';
              statuses[key] = (statuses[key] ?? 0) + 1;
            }
          }
          final done = sw.elapsedMicroseconds / 1000;
          // the warm-up of the exact highlight pattern (non-exact only)
          final rev = await revAt.future
              .timeout(Duration(seconds: k.mode == SearchMode.exact ? 1 : 20),
                  onTimeout: () => -1);
          utils.highlightPatternRevision.removeListener(onRev);
          final revChanged = utils.highlightPatternRevision.value != rev0;
          // highlight cost over the 100 result lines, as the reader/preview
          // would paint them (plain text, html stripped)
          final plain = [
            for (final t in texts) t.replaceAll(RegExp(r'<[^>]*>'), ''),
          ];
          final req = requestFor(k, q, 0);
          final hsw = Stopwatch()..start();
          var ranges = 0;
          for (final t in plain) {
            ranges += utils
                .computeHighlightRanges(
                  t,
                  q,
                  searchOptions: req.searchOptions,
                  alternativeWords: req.alternativeWords,
                  isFuzzy: k.mode == SearchMode.fuzzy,
                  searchDistance: k.distance,
                )
                .length;
          }
          final hl = hsw.elapsedMicroseconds / 1000;
          // ignore: avoid_print
          print('RAW rep=$rep kind=${k.name} q=$q counts=$counts '
              'first=$firstChunk done=$done emits=$emits n=$n '
              'hlReady=${revChanged ? rev : '-'} hl100=$hl ranges=$ranges '
              'status=$statuses');
          rows.putIfAbsent('${k.name}|$q', () => []).add([
            counts ?? -1,
            firstChunk ?? -1,
            done,
            revChanged ? rev : -1,
            hl,
          ]);
        }
      }
    }
    for (final e in rows.entries) {
      final v = e.value;
      String m(int i) => med([for (final r in v) r[i]]).toStringAsFixed(1);
      // ignore: avoid_print
      print('MED ${e.key} counts=${m(0)} first=${m(1)} done=${m(2)} '
          'hlReady=${m(3)} hl100=${m(4)}');
    }
    engine.dispose();
  }, timeout: const Timeout(Duration(minutes: 60)));
}
