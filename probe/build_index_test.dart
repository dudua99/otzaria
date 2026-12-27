import 'package:flutter_test/flutter_test.dart';

import '../support/search_engine_test_init.dart';
import 'real_library.dart';

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await tryInitSearchEngine();
  test('build the v44 index', () async {
    final lib = await openRealLibrary();
    print('books in catalog: ${lib.getAllBooks().length}');
    await buildIndex();
  }, timeout: const Timeout(Duration(hours: 4)));
}
