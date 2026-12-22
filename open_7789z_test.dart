// Harness for #7789: time the data-layer steps a text-book open awaits, on the real seforim.db.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/utils/link_processing.dart' show splitContentLines;
import 'package:sqlite3/sqlite3.dart' as sq;

import '../test_helpers/memory_cache_provider.dart';

final _dbPath = Platform.environment['OTZARIA_DB']!;
final _rounds = int.parse(Platform.environment['ROUNDS'] ?? '30');
final _repeat = int.parse(Platform.environment['REPEAT'] ?? '1');

int _rssMb() {
  final s = File('/proc/self/status').readAsLinesSync().firstWhere((l) => l.startsWith('VmRSS'));
  return int.parse(RegExp(r'\d+').firstMatch(s)!.group(0)!) ~/ 1024;
}

int _majflt() {
  final st = File('/proc/self/stat').readAsStringSync();
  return int.parse(st.substring(st.lastIndexOf(')') + 2).split(' ')[9]);
}

Future<Map<String, int>> _open(TextBookRepository repo, TextBook book, {bool full = true}) async {
  final t = <String, int>{};
  final f0 = _majflt();
  final sw = Stopwatch()..start();
  final range = await repo.getBookContentRange(book, startLine: 0, endLine: 180);
  t['range'] = sw.elapsedMilliseconds;
  final toc = await repo.getTableOfContents(book);
  t['toc'] = sw.elapsedMilliseconds;
  t['tocN'] = toc.length;
  t['rangeN'] = range?.lines.length ?? -1;
  final av = await repo.getAvailableCommentators(book);
  t['commentators'] = sw.elapsedMilliseconds;
  t['commentatorsN'] = av.length;
  final links = await repo.getBookLinksInRange(book, startIndex: 0, endIndex: 180);
  t['links'] = sw.elapsedMilliseconds;
  t['linksN'] = links.length;
  if (full) {
    final content = await repo.getBookContent(book);
    t['fullText'] = sw.elapsedMilliseconds;
    final lines = await splitContentLines(content);
    t['split'] = sw.elapsedMilliseconds;
    t['lines'] = lines.length;
    t['chars'] = content.length;
  }
  t['rssMb'] = _rssMb();
  t['majflt'] = _majflt() - f0;
  return t;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('7789 open timings', () async {
    if (Platform.environment['WAITGO'] != null) {
      // ignore: avoid_print
      print('[7789] waiting pid=$pid');
      while (!File(Platform.environment['WAITGO']!).existsSync()) {
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
    }
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, File(_dbPath).parent.path);
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
    final sw = Stopwatch()..start();
    await SqliteDataProvider.instance.initialize();
    // ignore: avoid_print
    print('[7789] init ${sw.elapsedMilliseconds} ms');
    final repo = TextBookRepository(fileSystem: FileSystemData.instance);
    final db = sq.sqlite3.open(_dbPath, mode: sq.OpenMode.readOnly);
    TextBook bookOf(int id) {
      final r = db.select('select title, categoryId from book where id=?', [id]).single;
      return TextBook(title: r['title'] as String, categoryId: r['categoryId'] as int);
    }
    final target = bookOf(8042);
    // the 30 largest other text books, as "opened during a long session"
    final others = db
        .select('select id from book where id<>8042 and totalLines>20000 order by totalLines desc limit ?', [_rounds])
        .map((r) => bookOf(r['id'] as int))
        .toList();
    db.close();
    for (var i = 0; i < 3; i++) {
      // ignore: avoid_print
      print('[7789] fresh#$i ${await _open(repo, target)}');
    }
    final bg = Stopwatch()..start();
    for (var rep = 0; rep < _repeat; rep++)
    for (final b in others) {
      final r = await _open(repo, b);
      // ignore: avoid_print
      print('[7789] other ${DateTime.now().toIso8601String().substring(11, 19)} ${b.title} ${r['lines']} lines total ${r['split']} ms rss ${r['rssMb']} majflt ${r['majflt']}');
    }
    // ignore: avoid_print
    print('[7789] others done in ${bg.elapsedMilliseconds} ms');
    for (var i = 0; i < 3; i++) {
      // ignore: avoid_print
      print('[7789] after#$i ${await _open(repo, target)}');
    }
  }, timeout: Timeout.none);
}
