import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz;
void main() {
  test('tz', () {
    final sw = Stopwatch()..start();
    tz.initializeTimeZones();
    // ignore: avoid_print
    print('TZ ${sw.elapsedMicroseconds / 1000} ms');
  });
}
