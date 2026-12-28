// Local probe for #8367b (never committed to a fix branch): feeds the books of
// an attached database (one text file per book, ORDER.tsv) through the app's
// real user-index writer (SeforimBackend.indexWriter) with the app's commit
// policy, and logs the user index folder after every commit.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/indexing/models/index_commit_policy.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';

import '../support/search_engine_test_init.dart';
import '../support/small_seforim_library.dart';

void log(String s) =>
    stdout.writeln('PROBE ${DateTime.now().toUtc().toIso8601String()} $s');

String state(String dir) {
  final d = Directory(dir);
  if (!d.existsSync()) return 'missing';
  var bytes = 0, files = 0;
  final segs = <String>{};
  final seg = RegExp(r'^([0-9a-f]{32})');
  for (final f in d.listSync()) {
    if (f is! File) continue;
    files++;
    try {
      bytes += f.lengthSync();
    } catch (_) {}
    final m = seg.firstMatch(f.uri.pathSegments.last);
    if (m != null) segs.add(m[1]!);
  }
  return 'bytes=$bytes files=$files segs=${segs.length}';
}

void main() {
  test('probe 8367b', () async {
    expect(await tryInitSearchEngine(), isTrue, reason: searchEngineSkipReason);
    final texts = Platform.environment['PROBE_TEXTS']!;
    final optimize = Platform.environment['PROBE_OPTIMIZE'] == '1';
    final economy = Platform.environment['PROBE_ECONOMY'] == '1';
    final change = int.tryParse(Platform.environment['PROBE_CHANGE'] ?? '') ?? 0;
    final limit = int.tryParse(Platform.environment['PROBE_LIMIT'] ?? '');
    final library = await SmallSeforimLibrary.create();
    await library.buildIndex();
    final user = '${library.indexRoot}/user';
    File('${Platform.environment['HOME']}/probe_user_dir').writeAsStringSync(user);
    log('user dir $user optimize=$optimize economy=$economy');
    final backend = SeforimBackend.instance;
    backend.economyIndexing = economy;
    final writer = await backend.indexWriter();
    var order = File('$texts/ORDER.tsv')
        .readAsLinesSync()
        .map((l) => l.split('\t'))
        .toList();
    if (limit != null) order = order.take(limit).toList();
    final sampler = Timer.periodic(
      const Duration(seconds: 5),
      (_) => log('SAMPLE ${state(user)}'),
    );
    var commits = 0;
    Future<void> run(String label, List<List<String>> books, {bool del = false}) async {
      final policy = IndexCommitPolicy();
      final sw = Stopwatch()..start();
      log('RUN $label books=${books.length} start ${state(user)}');
      for (final (i, b) in books.indexed) {
        final key = 'attached:otzarya-unofficial-books/${b[0]}';
        if (del) await writer.deleteDocumentsByFilePaths(filePaths: [key]);
        List<int> bytes = File('$texts/${b[0]}.txt').readAsBytesSync();
        if (del) bytes = [...bytes, ...utf8.encode('\nשינוי')];
        final docs = await writer.addTextBookBytes(
          title: b[1],
          topics: '/מאגר/${b[1]}',
          filePath: key,
          text: bytes,
          textStorage: TextStorage.inIndex,
          sourceHash: BigInt.from(del ? 2 : 1),
        );
        policy.recordBook(docs: docs);
        if (policy.isDue) {
          await writer.commit();
          policy.committed();
          commits++;
          log('COMMIT $commits at book ${i + 1} ${state(user)}');
        }
        if ((i + 1) % 500 == 0) log('book ${i + 1}/${books.length} ${sw.elapsed}');
      }
      await writer.commit();
      commits++;
      log('COMMIT final $commits ${state(user)} ${sw.elapsed}');
      if (optimize) {
        await writer.optimize();
        log('OPTIMIZE returned ${state(user)} ${sw.elapsed}');
      }
    }

    Future<void> settle(String label) async {
      for (var i = 0; i < 24; i++) {
        await Future<void>.delayed(const Duration(seconds: 5));
      }
      log('SETTLED $label ${state(user)}');
    }

    await run('first', order);
    await settle('after first');
    await backend.close();
    log('CLOSED ${state(user)}');
    await library.search('שינוי'); // reopens the library and the user index
    log('REOPENED ${state(user)}');
    await settle('after reopen');
    if (change > 0) {
      final step = order.length ~/ change;
      final changed = [for (var i = 0; i < order.length; i += step) order[i]];
      await run('changed', changed, del: true);
      await settle('after changed');
      await backend.close();
      await library.search('שינוי');
      log('REOPENED2 ${state(user)}');
      await settle('after reopen2');
    }
    sampler.cancel();
    final r = await library.search('שינוי');
    log('search hits ${r.length}');
    log('END ${state(user)}');
  }, timeout: Timeout.none);
}
