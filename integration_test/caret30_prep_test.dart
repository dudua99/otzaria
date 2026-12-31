// מדידה זמנית (wincaret30, לא ל-PR): מכין נתוני בדיקה ב-C:\wr30fx.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/perf_fixture.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('caret30 prepare fixture', (tester) async {
    final fixture = PerfFixture(Directory(r'C:\wr30fx'));
    await fixture.prepare(preparationOnly: true);
    // ignore: avoid_print
    print('C30 fixture ready ${fixture.appDataPath}');
  });
}
