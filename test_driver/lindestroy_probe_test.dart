import 'dart:convert';
import 'dart:io';

import 'package:flutter_driver/flutter_driver.dart';
import 'package:test/test.dart';

void main() {
  late FlutterDriver driver;
  Future<Map<String, Object?>> send(Map<String, Object?> m) async {
    final r = jsonDecode(await driver.requestData(jsonEncode(m),
        timeout: const Duration(minutes: 4))) as Map<String, Object?>;
    if (r.containsKey('error')) fail('${m['type']}: ${r['error']}');
    return r;
  }

  setUpAll(() async => driver = await FlutterDriver.connect());
  tearDownAll(() async => driver.close());

  test('50 open/close cycles', () async {
    final ready = await send({'type': 'ready'});
    stdout.writeln('READY $ready');
    expect(ready['multiview'], isTrue);
    final n = int.parse(Platform.environment['CYCLES'] ?? '50');
    for (var i = 0; i < n; i++) {
      final r = await send({
        'type': 'cycle',
        'i': i,
        'plugin': Platform.environment['PROBE_PLUGIN'] != '0',
      });
      stdout.writeln('CYCLE ${jsonEncode(r)}');
    }
    stdout.writeln('ALL-CYCLES-DONE $n');
  }, timeout: const Timeout(Duration(minutes: 60)));
}
