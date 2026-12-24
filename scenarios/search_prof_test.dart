// btn-search: opens the search dialog several times; an outside script reads
// the VM CPU samples (tool: /tmp/w/cpuprof.mjs) while the last reset waits.
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';

import '../support/action_probe.dart';
import 'search_test.dart' as s;

var _n = 0;

void main() => runActionProbe([
  ProbeAction(
    'search open prof',
    setup: (c) async {
      if (_n++ == 0) {
        probeLog('PROF waiting 20 s for the profiler');
        await Future<void>.delayed(const Duration(seconds: 20));
        probeLog('PROF start');
      }
      await s.startForDiag(c);
    },
    act: (c) => c.tap(s.nav('חיפוש')),
    expect: (c) => find.byType(EnhancedSearchField),
    reset: (c) async {
      await Future<void>.delayed(const Duration(seconds: 2));
      await s.closeDialogsForDiag(c);
      if (_n == 6) {
        probeLog('PROF end');
        await Future<void>.delayed(const Duration(seconds: 40));
      }
    },
  ),
]);
