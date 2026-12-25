import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';

import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('probe 8204', (tester) async {
    await tester.runAsync(() async {
      await Settings.init(cacheProvider: MemoryCacheProvider());
      await Settings.setValue<String>(SettingsRepository.keyLibraryPath, '/home/user/lib44');
      await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
      await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '/home/user/lib44/seforim.db');
      await SqliteDataProvider.instance.initialize();
      for (final (title, cat) in const [('ספר הישר', 665)]) {
        final book = TextBook(title: title, categoryId: cat);
        final text = await book.text;
        final lines = text.split('\n');
        var ok = 0, bad = 0, nul = 0;
        final firstBad = <String>[];
        for (var i = 0; i < lines.length; i++) {
          final s = await ErrorReportHelper.resolveReportSource(book: book, lineIndex: i, content: lines);
          if (s == null) {
            nul++;
            if (firstBad.length < 3) firstBad.add('$i: ${lines[i].length > 80 ? lines[i].substring(0, 80) : lines[i]}');
          } else {
            ok++;
          }
        }
        // ignore: avoid_print
        print('PROBE $title lines=${lines.length} ok=$ok null=$nul bad=$bad first=$firstBad');
      }
    });
  });
}
