import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/workspaces/workspace.dart';

import '../helpers/memory_settings_cache.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('workspace decode cost probe', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    final workspaces = [
      for (var w = 0; w < 5; w++)
        Workspace(name: 'שולחן $w', tabs: [
          for (var t = 0; t < 15; t++)
            TextBookTab(
              book: TextBook(title: 'ספר $w-$t', id: 100 * w + t),
              index: t * 31,
              commentators: [for (var c = 0; c < 6; c++) 'מפרש $c'],
            ),
        ]),
    ];
    final raw = workspaces.map((w) => w.toJson()).toList();
    final times = <int>[];
    for (var r = 0; r < 12; r++) {
      final sw = Stopwatch()..start();
      final decoded = raw.map((m) => Workspace.fromJson(Map<String, dynamic>.from(m))).toList();
      final back = decoded.map((w) => w.toJson()).toList();
      sw.stop();
      times.add(sw.elapsedMicroseconds);
      expect(back.length, 5);
    }
    times.sort();
    // ignore: avoid_print
    print('workspaces 5x15: decode+encode us median ${times[6]} min ${times.first} max ${times.last}');
  });
}
