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

  test('speed86', () async {
    stdout.writeln('READY ${jsonEncode(await send({'type': 'ready'}))}');
    final steps = (Platform.environment['STEPS'] ??
            'idle,openB,openC,moveMainToB,moveBToMain,moveMainToB,moveBToMain,moveMainToB,moveBToMain,closeC,idle')
        .split(',');
    for (final s in steps) {
      stdout.writeln('STEP ${jsonEncode(await send({'type': 'step', 'what': s}))}');
    }
    stdout.writeln('ALL-DONE');
  }, timeout: const Timeout(Duration(minutes: 30)));
}
