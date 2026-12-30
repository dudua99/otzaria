import 'dart:convert';

import 'package:flutter_driver/flutter_driver.dart';
import 'package:test/test.dart';

void main() {
  late FlutterDriver driver;
  setUpAll(() async => driver = await FlutterDriver.connect());
  tearDownAll(() async => driver.close());
  test('second window follows the contrast theme', () async {
    final r = await driver.requestData(
      jsonEncode({'type': 'run'}),
      timeout: const Duration(minutes: 4),
    );
    // ignore: avoid_print
    print('RESULT $r');
    expect((jsonDecode(r) as Map).containsKey('error'), isFalse);
  }, timeout: const Timeout(Duration(minutes: 6)));
}
