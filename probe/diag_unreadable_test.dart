import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/seforim/app_sql_connection.dart';
import 'package:otzaria_search/seforim_db.dart';

import '../support/search_engine_test_init.dart';

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  print('engine ready: ${await tryInitSearchEngine()}');
  test('diag', () {
    final db = SeforimSqlDb('/root/eng99lib/library/seforim.db', openAppSeforimConnection);
    db.lenientBookLines = true;
    final order = db.catalogBookOrder();
    print('books ${order.length} first ${order.take(5).toList()}');
    var n = 0;
    for (final b in order.take(3)) {
      try { print('readLine direct first: ${db.readLine(db.bookLines(b).first.id)}'); } catch (e) { print('err $e'); }
      for (final l in db.bookLines(b)) { n++; if (n < 2) print('line ${l.id}: ${l.text.substring(0, l.text.length.clamp(0, 50))}'); }
      print('book $b read, unreadable ${db.unreadableLineIds.length}');
      if (db.unreadableLineIds.isNotEmpty) {
        final id = db.unreadableLineIds.first;
        final r = db.readLine(id);
        print('line $id -> $r ${(r as dynamic).error}');
        break;
      }
    }
    db.close();
  });
}
