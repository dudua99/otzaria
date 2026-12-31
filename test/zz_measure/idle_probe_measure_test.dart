// מדידה: פער ה-event loop כשאין עבודה (בסיס ל-cgroup של 25% CPU).
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('idle probe', () async {
    final gaps = <int>[];
    final sw = Stopwatch()..start();
    final total = Stopwatch()..start();
    var spin = 0;
    while (total.elapsedMilliseconds < 10000) {
      await Future<void>.delayed(Duration.zero);
      for (var i = 0; i < 20000; i++) {
        spin ^= i;
      }
      gaps.add(sw.elapsedMicroseconds);
      sw.reset();
    }
    gaps.sort();
    // ignore: avoid_print
    print('MEASURE idle(busy 20k loop per tick) maxGap=${(gaps.last / 1000).toStringAsFixed(1)}ms '
        'p99=${(gaps[(gaps.length * 0.99).floor()] / 1000).toStringAsFixed(1)}ms ticks=${gaps.length} $spin');
  });
}
