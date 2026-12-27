import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';

void main() {
  test('laaz links', () {
    final db = Platform.environment['REAL_DB']!;
    for (var i = 0; i < 4; i++) {
      final sw = Stopwatch()..start();
      final rows = DatabaseLibraryProvider.loadBookLinksRowsForTesting(
        dbPath: db, title: 'אוצר לעזי רש"י', categoryId: 1160, fileType: 'txt');
      // ignore: avoid_print
      print('LL rows=${rows.length} ms=${sw.elapsedMilliseconds}');
    }
  });
}
