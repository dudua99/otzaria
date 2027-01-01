import 'dart:async';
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

import 'package:otzaria/shortcuts/shortcut_helper.dart';
import 'package:otzaria/shortcuts/shortcut_undo_history.dart';
import 'package:otzaria/shortcuts/shortcut_validator.dart';
import 'package:otzaria/shortcuts/dynamic/dynamic_shortcut_registry.dart';
import 'package:otzaria/shortcuts/view/shortcut_recorder.dart';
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
    ShortcutUndoHistory.clear();
    ShortcutHelper.isMacForTesting = false;
    cache = _Cache();
    await Settings.init(cacheProvider: cache);
    DynamicShortcutRegistry.instance.replaceAll(const []);
    ShortcutValidator.registerPluginShortcutKeys(const {});
    ShortcutValidator.registerPluginShortcuts(const {});
    debugOnRebuildDirtyWidget = (e, _) {
      final n = e.widget.runtimeType.toString();
      _builds[n] = (_builds[n] ?? 0) + 1;
    };
  });
  tearDown(() async {
    debugOnRebuildDirtyWidget = null;
    unawaited(settings.close());
  });

  testWidgets('probe: open, toggle, record', (tester) async {
    settings = SettingsBloc(repository: SettingsRepository());
    tester.view.physicalSize = const Size(900, 700);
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

    const id = 'key-shortcut-open-history';
    _reset();
    cache.reads = 0;
    await openShortcutRecorder(tester, id);
    debugPrint('PROBE start-record($id): builds=$_total reads=${cache.reads} | ${_top()}');
    _reset();
    cache.reads = 0;
    await pressShortcut(
      tester,
      LogicalKeyboardKey.keyJ,
      modifiers: [LogicalKeyboardKey.controlLeft],
    );
    debugPrint('PROBE release: builds=$_total reads=${cache.reads} | ${_top()}');
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();
    debugPrint('PROBE rec texts: ${find.descendant(of: find.byType(ShortcutRecorder), matching: find.byType(Text)).evaluate().map((e) => (e.widget as Text).data).toList()}');
    debugPrint('PROBE value: ${settings.state.shortcuts[id]} recorder=${find.byType(ShortcutRowTile).evaluate().length} texts=${find.textContaining("F11").evaluate().map((e) => (e.widget as Text).data).toList()}');
    debugPrint('PROBE after: builds=$_total reads=${cache.reads} | ${_top()}');
  });

  testWidgets('probe: typing in search', (tester) async {
    settings = SettingsBloc(repository: SettingsRepository());
    tester.view.physicalSize = const Size(900, 700);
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
    for (final ch in 'הדפסה'.split('') + ['X', 'X', 'X']) {
      q = ch == 'X' ? (q == 'הדפסה' ? 'הדפס' : 'הדפסה') : q + ch;
      _reset();
      cache.reads = 0;
      final sw = Stopwatch()..start();
      await tester.pumpWidget(app(q));
      final ms = sw.elapsedMicroseconds;
      await tester.pumpAndSettle();
      debugPrint('PROBE type "$q": frame=${ms}us builds=$_total reads=${cache.reads} | ${_top()}');
    }
  });
}

