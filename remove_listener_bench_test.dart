// ignore_for_file: avoid_print
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('removeListener cost on one notifier, N/2N/4N/8N', () {
    for (final n in [2750, 5500, 11000, 22000]) {
      for (final order in ['same', 'reverse']) {
        final notifier = ValueNotifier<int>(0);
        // כמו _updateTicker של כל State: closure נפרד לכל מאזין.
        final listeners = [for (var i = 0; i < n; i++) () => i];
        for (final l in listeners) {
          notifier.addListener(l);
        }
        final sw = Stopwatch()..start();
        for (final l in order == 'same' ? listeners : listeners.reversed) {
          notifier.removeListener(l);
        }
        sw.stop();
        print('REMOVE\tN=$n\torder=$order\tms=${sw.elapsedMilliseconds}');
      }
    }
  });
}
