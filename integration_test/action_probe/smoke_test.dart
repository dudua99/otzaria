// Smallest scenario: proves the probe runs (open a book through the bloc is
// setup; the measured action is closing all tabs).
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';

import '../support/action_probe.dart';

void main() => runActionProbe([
  ProbeAction(
    'close tabs',
    setup: (c) async => c.openBook('בראשית'),
    act: (c) async => c.tabs.add(CloseAllTabs()),
    expect: (c) => find.text('בראשית').hitTestable(),
  ),
]);
