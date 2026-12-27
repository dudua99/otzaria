import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/services/plugin_protocol_registration_service.dart';

// Local probe (never committed). Run with HOME=<empty temp dir>.
// Steady state = every launch after the first one.
void main() {
  test('linux protocol registration per launch', () async {
    final service = PluginProtocolRegistrationService();
    final first = _snap();
    await service.ensureRegistered();
    _print('first', first, 1);
    const n = 10;
    final s = _snap();
    for (var i = 0; i < n; i++) {
      await service.ensureRegistered();
    }
    _print('steady', s, n);
  });
}

typedef _S = (Stopwatch, List<int>);
_S _snap() => (Stopwatch()..start(), _ticks());

List<int> _ticks() {
  final stat = File('/proc/self/stat').readAsStringSync();
  final f = stat.substring(stat.lastIndexOf(')') + 2).split(' ');
  // utime stime cutime cstime
  return [for (final i in [11, 12, 13, 14]) int.parse(f[i])];
}

void _print(String label, _S s, int n) {
  final t = _ticks();
  final own = (t[0] + t[1] - s.$2[0] - s.$2[1]) * 10 / n;
  final kids = (t[2] + t[3] - s.$2[2] - s.$2[3]) * 10 / n;
  print('RESULT $label wall_ms=${(s.$1.elapsedMicroseconds / n / 1000).toStringAsFixed(1)} '
      'app_cpu_ms=${own.toStringAsFixed(1)} child_cpu_ms=${kids.toStringAsFixed(1)}');
}
