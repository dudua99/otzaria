import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/migration/models/model_adapters.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/utils/text/ref_helper.dart';

Future<List<TocEntry>> _toc(SeforimRepository repo, int bookId) async {
  final entries = await repo.getBookToc(bookId);
  final byId = <int, TocEntry>{};
  final roots = <TocEntry>[];
  for (final m in entries) {
    final parent = m.parentId == null ? null : byId[m.parentId];
    final e = migrationTocToOtzariaToc(m, parent);
    byId[m.id] = e;
    (parent?.children ?? roots).add(e);
  }
  return roots;
}

// copy of bookLineRef with the DbReadWorker call replaced by the same repo call
Future<String> _newRef(SeforimRepository repo, String title, int id, int index,
    List<TocEntry> toc) async {
  final heRef = await repo.getLineHeRef(id, index);
  final isLineNumber = heRef != null && heRef.endsWith(' ${index + 1}');
  final ref = (isLineNumber ? null : heRef) ??
      await repo.getLineBreadcrumb(id, index) ??
      refFromTocList(index, toc);
  final location = addBookTitleToRef(refUpToDaf(ref), title);
  return isLineNumber && location == title ? heRef : location;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('compare', () async {
    final db = MyDatabase.withPath(Platform.environment['QA_DB']!,
        readOnly: true, official: true);
    final repo = SeforimRepository(db);
    final raw = await db.database;
    final out = StringBuffer();
    final mode = Platform.environment['QA_MODE'] ?? 'table';
    Future<void> one(int id, String title, int index) async {
      final toc = await _toc(repo, id);
      final old = addBookTitleToRef(refFromTocList(index, toc), title);
      final neu = await _newRef(repo, title, id, index, toc);
      out.writeln('$id\t$title\t$index\t$old\t$neu');
    }
    if (mode == 'table') {
      for (final line in Platform.environment['QA_ITEMS']!.split(';')) {
        final p = line.split('|');
        final id = int.parse(p[0]);
        final title = raw.select('select title from book where id=?', [id])
            .first['title'] as String;
        for (final i in p[1].split(',')) {
          await one(id, title, int.parse(i));
        }
      }
    } else {
      final rnd = Random(24);
      final books = raw.select(
          'select id,title,totalLines from book where totalLines>0 order by id');
      final picked = List.of(books)..shuffle(rnd);
      for (final b in picked.take(int.parse(mode))) {
        final n = b['totalLines'] as int;
        for (var k = 0; k < 4; k++) {
          await one(b['id'] as int, b['title'] as String, rnd.nextInt(n));
        }
      }
    }
    File(Platform.environment['QA_OUT']!).writeAsStringSync(out.toString());
    db.close();
  }, timeout: const Timeout(Duration(minutes: 30)));
}
