// מדידה זמנית (winreader30, לא ל-PR): מכין את נתוני הבדיקה (ספרייה סינתטית
// והגדרות) ב-C:\wr30fx, כדי להריץ אחר כך את האפליקציה האמיתית במצב נייד.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/perf_fixture.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('winreader30 prepare fixture', (tester) async {
    final fixture = PerfFixture(Directory(r'C:\wr30fx'));
    await fixture.prepare(preparationOnly: true);
    // ignore: avoid_print
    print('WR30 fixture ready ${fixture.appDataPath}');
  });
}
