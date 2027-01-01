import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/settings/shortcuts/shortcut_search_results.dart';
import 'package:otzaria/settings/shortcuts/shortcut_row_tile.dart';

import '../helpers/memory_settings_cache.dart';
import '../helpers/shortcuts_tab_harness.dart';

class _Cache extends MemorySettingsCache {
  int reads = 0;
  @override
  bool containsKey(String key) {
    reads++;
    return super.containsKey(key);
  }
}

final _builds = <String, int>{};
void _reset() => _builds.clear();
int get _total => _builds.values.fold(0, (a, b) => a + b);
String _top() {
  final e = _builds.entries.toList()..sort((a, b) => b.value - a.value);
  return e.take(12).map((e) => '${e.key}=${e.value}').join(' ');
}

void main() {
  late _Cache cache;
  late SettingsBloc settings;
  setUp(() async {
    cache = _Cache();
    await Settings.init(cacheProvider: cache);
    settings = SettingsBloc(repository: SettingsRepository());
    debugOnRebuildDirtyWidget = (e, _) {
      final n = e.widget.runtimeType.toString();
      _builds[n] = (_builds[n] ?? 0) + 1;
    };
  });
  tearDown(() async {
    debugOnRebuildDirtyWidget = null;
    await settings.close();
  });

  testWidgets('probe: open, toggle, record', (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    _reset();
    cache.reads = 0;
    await tester.pumpWidget(buildShortcutsTab(settings));
    await tester.pumpAndSettle();
    debugPrint('PROBE open: builds=$_total reads=${cache.reads} | ${_top()}');

    await tester.ensureVisible(find.text('מסכים וחלונות'));
    await tester.pumpAndSettle();
    _reset();
    cache.reads = 0;
    await tester.tap(find.text('מסכים וחלונות'));
    await tester.pumpAndSettle();
    debugPrint('PROBE toggle: builds=$_total reads=${cache.reads} | ${_top()}');

    final id = tester
        .widgetList<ShortcutRowTile>(find.byType(ShortcutRowTile))
        .firstWhere((t) => t.row.fixed == null && t.row.combo.isNotEmpty)
        .row
        .id;
    _reset();
    cache.reads = 0;
    await openShortcutRecorder(tester, id);
    debugPrint('PROBE start-record($id): builds=$_total reads=${cache.reads} | ${_top()}');
    _reset();
    cache.reads = 0;
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    debugPrint('PROBE ctrl-down: builds=$_total reads=${cache.reads} | ${_top()}');
    _reset();
    cache.reads = 0;
    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await tester.pumpAndSettle();
    debugPrint('PROBE alt-down: builds=$_total reads=${cache.reads} | ${_top()}');
    _reset();
    cache.reads = 0;
    await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
    await tester.pumpAndSettle();
    debugPrint('PROBE J: builds=$_total reads=${cache.reads} | ${_top()}');
    _reset();
    cache.reads = 0;
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    debugPrint('PROBE release: builds=$_total reads=${cache.reads} | ${_top()}');
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();
    debugPrint('PROBE after: builds=$_total reads=${cache.reads} | ${_top()}');
  });

  testWidgets('probe: typing in search', (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    Widget app(String q) => MaterialApp(
      home: Scaffold(
        body: SettingsTextScope(
          language: SettingsLanguage.hebrew,
          child: BlocProvider<SettingsBloc>.value(
            value: settings,
            child: ShortcutSearchResults(
              query: q,
              settingsResults: const [],
              onResultTap: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpWidget(app(''));
    await tester.pumpAndSettle();
    var q = '';
    for (final ch in 'הדפסה'.split('')) {
      q += ch;
      _reset();
      cache.reads = 0;
      await tester.pumpWidget(app(q));
      await tester.pumpAndSettle();
      debugPrint('PROBE type "$q": builds=$_total reads=${cache.reads} | ${_top()}');
    }
  });
}
