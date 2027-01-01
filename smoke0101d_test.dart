// Local-only smoke harness for smoke0101d (never committed to the app).
// Real app (Linux, Xvfb, library v45), dev d568bacbf (#8679 shortcuts).
// Four app starts on the same data root (PHASE=A..D):
//  A  seed shortcuts in the storage of the version before #8679
//  B  they show and work; record, taken (cancel / move here), clear in the UI
//  C  restart: all of B kept and working; reset all in the UI
//  D  restart: defaults kept; English UI: record, taken, reset one
// Run: flutter test integration_test/smoke0101d_test.dart -d linux
//   --dart-define=OUT=<dir> --dart-define=PHASE=<A|B|C|D>

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/navigation/title_bar_flyout/title_bar_flyout_controller.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/settings/shortcuts/shortcut_row_tile.dart';
import 'package:otzaria/settings/tabs/shortcuts_settings_tab.dart';
import 'package:otzaria/settings/widgets/expandable_settings_tile.dart';
import 'package:otzaria/shortcuts/catalog/shortcut_catalog.dart';
import 'package:otzaria/shortcuts/shortcut_preferences.dart';
import 'package:otzaria/shortcuts/view/shortcut_recorder.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/controls/app_icon_button.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT');
const _phase = String.fromEnvironment('PHASE');

const _history = 'key-shortcut-open-history';
const _bookmarks = 'key-shortcut-open-bookmarks';
const _library = 'key-shortcut-open-library-browser';
const _findRef = 'key-shortcut-open-find-ref';
const _reading = 'key-shortcut-open-reading-screen';
const _settingsKey = 'key-shortcut-open-settings';
const _workspace = 'key-shortcut-switch-workspace';
const _curSearch = 'key-shortcut-search-current-window';
const _legacySearch = 'key-shortcut-search-in-book';

final _ctrl = LogicalKeyboardKey.controlLeft;
final _alt = LogicalKeyboardKey.altLeft;
final _shift = LogicalKeyboardKey.shiftLeft;

void _note(String s) {
  // ignore: avoid_print
  print('[SMOKE] $s');
  File('$_out/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

void _res(String id, bool? ok, String what) {
  final v = ok == null ? 'INFO' : (ok ? 'PASS' : 'FAIL');
  _note('RESULT\t$_phase\t$id\t$v\t$what');
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

int _flutterErrors = 0;

bool _hasHebrew(String s) => RegExp('[\u05d0-\u05ea]').hasMatch(s);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('smoke0101d $_phase', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _flutterErrors++;
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    final jsonAtStart = Settings.getValue<String>(ShortcutPreferences.storageKey);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    final errFile = File(ErrorLogFile.resolvePath());
    final errStart = errFile.existsSync() ? errFile.lengthSync() : 0;
    _note('### phase $_phase lib=$libPath errors=${errFile.path} size0=$errStart');
    _note('  storage key ${ShortcutPreferences.storageKey} at start: ${jsonAtStart ?? '<absent>'}');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    await windowManager.setSize(const Size(1400, 900));
    await _pumpFor(tester, const Duration(seconds: 1));
    final sb = ctx.read<SettingsBloc>();
    final nav = ctx.read<NavigationBloc>();
    _note('  language=${sb.state.settingsLanguageCode} rail ${[
      for (final l in ['ספרייה', 'איתור', 'חיפוש', 'הגדרות', 'Library', 'Settings']) '$l=${find.text(l).evaluate().length}',
    ]}');

    bool english() => sb.state.settingsLanguageCode == 'en';
    String t(String he) =>
        english() ? (kSettingsCatalogs['en']?[he] ?? he) : he;

    Future<void> guard(String id, Future<void> Function() body) async {
      final e0 = _flutterErrors;
      try {
        await body();
      } catch (e, st) {
        _res(id, false, 'EXCEPTION $e ${st.toString().split('\n').take(3).join(' | ')}');
      }
      if (_flutterErrors != e0) {
        _res(id, false, '${_flutterErrors - e0} FLUTTER ERROR during this check');
      }
    }

    Map<String, String> state() => sb.state.shortcuts;
    String stored() => Settings.getValue<String>(ShortcutPreferences.storageKey) ?? '<absent>';

    Future<void> press(LogicalKeyboardKey key, [List<LogicalKeyboardKey> mods = const []]) async {
      for (final m in mods) {
        await tester.sendKeyDownEvent(m);
      }
      await tester.sendKeyEvent(key);
      for (final m in mods.reversed) {
        await tester.sendKeyUpEvent(m);
      }
      await _pumpFor(tester, const Duration(milliseconds: 700));
    }

    Future<void> calm() async {
      TitleBarFlyoutController.current.close();
      SidePanelsController.current.close();
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }

    // What a key press really does in the app, from the reading screen.
    Future<String> effectOf(LogicalKeyboardKey key, List<LogicalKeyboardKey> mods, {Screen from = Screen.reading}) async {
      await calm();
      nav.add(NavigateToScreen(from));
      await _pumpFor(tester, const Duration(milliseconds: 800));
      await calm();
      final screen0 = nav.state.currentScreen;
      await press(key, mods);
      final fly = TitleBarFlyoutController.current.flyout;
      final panel = SidePanelsController.current.panel;
      final screen = nav.state.currentScreen;
      final parts = <String>[
        if (fly != null) 'flyout:${fly.name}',
        if (panel != null) 'panel:${panel.name}',
        if (screen != screen0) 'screen:${screen.name}',
      ];
      await calm();
      return parts.isEmpty ? 'nothing' : parts.join(',');
    }

    Future<void> expectEffect(String id, String label, LogicalKeyboardKey key, List<LogicalKeyboardKey> mods, String want, {Screen from = Screen.reading}) async {
      final got = await effectOf(key, mods, from: from);
      _res(id, got == want, '$label from ${from.name} -> $got (want $want)');
    }

    // ---------- the shortcuts tab ----------
    Finder rowOf(String id) => find.byWidgetPredicate((w) => w is ShortcutRowTile && w.row.id == id);

    Future<void> openTab() async {
      await calm();
      nav.add(const NavigateToScreen(Screen.settings));
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = find.text(t('קיצורי מקשים'));
      _note('  settings: tab texts=${tab.evaluate().length}');
      await tester.tap(tab.first);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('  settings: ShortcutsSettingsTab=${find.byType(ShortcutsSettingsTab).evaluate().length}');
    }

    Future<void> toggleSection(String heTitle) async {
      final header = find.ancestor(of: find.text(t(heTitle)), matching: find.byType(ExpandableSettingsTile));
      await tester.ensureVisible(header.first);
      await _pumpFor(tester, const Duration(milliseconds: 600));
      await tester.tap(header.first);
      await _pumpFor(tester, const Duration(seconds: 1));
    }

    Future<void> showRow(String id) async {
      if (rowOf(id).evaluate().isEmpty) {
        await toggleSection(ShortcutCatalog.topicOf(id)!.title);
      }
      await tester.ensureVisible(rowOf(id));
      await _pumpFor(tester, const Duration(milliseconds: 600));
    }

    String? shown(String id) => rowOf(id).evaluate().isEmpty
        ? '<row not built>'
        : tester.widget<ShortcutRowTile>(rowOf(id)).row.combo;

    Future<void> record(String id) async {
      await showRow(id);
      await tester.tap(find.descendant(of: rowOf(id), matching: find.byType(ListTile)).first);
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('  recorder open for $id: ${find.byType(ShortcutRecorder).evaluate().length}');
    }

    List<String> recorderTexts() {
      final out = <String>[];
      for (final e in find.descendant(of: find.byType(ShortcutRecorder), matching: find.byType(Text)).evaluate()) {
        final w = e.widget as Text;
        final s = w.data ?? w.textSpan?.toPlainText() ?? '';
        if (s.trim().isNotEmpty) out.add(s);
      }
      for (final e in find.descendant(of: find.byType(ShortcutRecorder), matching: find.byType(RichText)).evaluate()) {
        final s = (e.widget as RichText).text.toPlainText();
        if (s.trim().isNotEmpty && !out.contains(s)) out.add(s);
      }
      return out;
    }

    // UiSnack is an overlay toast, not a SnackBar: every text in the tree
    // that reads like a toast.
    List<String> snackTexts() {
      final re = RegExp('נשמר|עבר ל|בוטל|אופסו|כמו בברירת המחדל|הוחזר|Saved|moved to|undone|were reset|at their defaults|restored|Restored');
      final out = <String>{};
      for (final e in find.byType(Text).evaluate()) {
        final s = (e.widget as Text).data ?? (e.widget as Text).textSpan?.toPlainText() ?? '';
        if (re.hasMatch(s)) out.add(s);
      }
      for (final e in find.byType(RichText).evaluate()) {
        final s = (e.widget as RichText).text.toPlainText();
        if (re.hasMatch(s)) out.add(s);
      }
      return out.toList();
    }

    Future<void> drainSnack() async {
      await _pumpFor(tester, const Duration(seconds: 9));
    }

    if (_phase == 'A') {
      await guard('A seed pre-#8679 storage', () async {
        // exactly what SettingsRepository.updateShortcut wrote before #8679:
        // the key itself and the central 'shortcuts' map.
        await Settings.setValue<String>(_history, 'ctrl+alt+y');
        await Settings.setValue<String>(_bookmarks, '');
        await Settings.setValue<String>(_legacySearch, 'ctrl+alt+s');
        await Settings.setValue<Map<dynamic, dynamic>>('shortcuts', <String, String>{
          _history: 'ctrl+alt+y',
          _bookmarks: '',
          _library: 'ctrl+alt+u',
        });
        await Settings.setValue<String?>(ShortcutPreferences.storageKey, null);
        await Settings.flush();
        _note('  seeded: $_history=${Settings.getValue<String>(_history)} $_bookmarks="${Settings.getValue<String>(_bookmarks)}" $_legacySearch=${Settings.getValue<String>(_legacySearch)} shortcuts=${Settings.getValue<Map>('shortcuts')} v1=${stored()}');
        _res('A seed', Settings.getValue<String>(ShortcutPreferences.storageKey) == null, 'old storage written, new key absent');
      });
    }

    if (_phase == 'B') {
      await guard('B legacy values read', () async {
        final s = state();
        final line = 'history=${s[_history]} bookmarks="${s[_bookmarks]}" library=${s[_library]} curSearch=${s[_curSearch]}';
        _res('B legacy values read', s[_history] == 'ctrl+alt+y' && s[_bookmarks] == '' && s[_library] == 'ctrl+alt+u' && s[_curSearch] == 'ctrl+alt+s', line);
      });
      await guard('B legacy shortcuts work', () async {
        await expectEffect('B legacy history', 'ctrl+alt+y', LogicalKeyboardKey.keyY, [_ctrl, _alt], 'flyout:history');
        await expectEffect('B legacy history old default', 'ctrl+h', LogicalKeyboardKey.keyH, [_ctrl], 'nothing');
        await expectEffect('B legacy library (central map only)', 'ctrl+alt+u', LogicalKeyboardKey.keyU, [_ctrl, _alt], 'panel:library');
        await expectEffect('B legacy library old default', 'ctrl+l', LogicalKeyboardKey.keyL, [_ctrl], 'nothing');
        await expectEffect('B legacy cleared bookmarks', 'ctrl+shift+b', LogicalKeyboardKey.keyB, [_ctrl, _shift], 'nothing');
      });
      await guard('B tab shows legacy', () async {
        await openTab();
        final got = <String, String?>{};
        for (final id in [_history, _library, _bookmarks, _curSearch]) {
          await showRow(id);
          got[id] = shown(id);
        }
        _res('B tab shows legacy', got[_history] == 'ctrl+alt+y' && got[_library] == 'ctrl+alt+u' && got[_bookmarks] == '' && got[_curSearch] == 'ctrl+alt+s', '$got');
      });
      await guard('B record', () async {
        await record(_reading);
        await press(LogicalKeyboardKey.keyJ, [_ctrl, _alt]);
        final snack = snackTexts();
        _note('  after record: recorder=${find.byType(ShortcutRecorder).evaluate().length} shown=${shown(_reading)} snack=$snack');
        _res('B record', shown(_reading) == 'ctrl+alt+j' && state()[_reading] == 'ctrl+alt+j' && find.byType(ShortcutRecorder).evaluate().isEmpty && snack.any((s) => s.contains('נשמר')), 'ctrl+alt+j recorded for reading screen');
        final s = state();
        _res('B record keeps legacy', s[_history] == 'ctrl+alt+y' && s[_bookmarks] == '' && s[_library] == 'ctrl+alt+u' && s[_curSearch] == 'ctrl+alt+s', 'first save after the upgrade keeps the old ones: history=${s[_history]} bookmarks="${s[_bookmarks]}" library=${s[_library]} curSearch=${s[_curSearch]}');
        _note('  v1 after first save: ${stored()}');
        await drainSnack();
      });
      await guard('B taken: cancel', () async {
        await record(_settingsKey);
        await press(LogicalKeyboardKey.keyK, [_ctrl]);
        final texts = recorderTexts();
        _note('  taken ctrl+k: recorder texts=$texts');
        final asks = texts.any((s) => s.contains('כבר מפעיל את')) && find.text('העבר לכאן').evaluate().isNotEmpty;
        await press(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 500));
        final s = state();
        _res('B taken: asks', asks, 'ctrl+k on "open settings" says it already runs switch-workspace and offers "העבר לכאן"');
        _res('B taken: Esc keeps both', s[_settingsKey] == 'ctrl+comma' && s[_workspace] == 'ctrl+k', 'settings=${s[_settingsKey]} workspace=${s[_workspace]} recorder=${find.byType(ShortcutRecorder).evaluate().length}');
        await press(LogicalKeyboardKey.escape);
      });
      await guard('B taken: move here', () async {
        await record(_settingsKey);
        await press(LogicalKeyboardKey.keyK, [_ctrl]);
        await tester.tap(find.text('העבר לכאן').first);
        await _pumpFor(tester, const Duration(seconds: 1));
        final s = state();
        _note('  move here: snack=${snackTexts()}');
        _res('B taken: move here', s[_settingsKey] == 'ctrl+k' && s[_workspace] == '' && shown(_workspace) != 'ctrl+k', 'settings=${s[_settingsKey]} workspace="${s[_workspace]}" workspaceRow=${shown(_workspace)}');
        await drainSnack();
      });
      await guard('B clear', () async {
        await record(_findRef);
        final none = find.descendant(of: find.byType(ShortcutRecorder), matching: find.text('ללא קיצור'));
        _note('  clear: "ללא קיצור" buttons=${none.evaluate().length}');
        await tester.tap(none.first);
        await _pumpFor(tester, const Duration(seconds: 1));
        _res('B clear', state()[_findRef] == '' && shown(_findRef) == '', 'find-ref="${state()[_findRef]}" row="${shown(_findRef)}"');
        await drainSnack();
      });
      await guard('B new values work', () async {
        await expectEffect('B rec reading', 'ctrl+alt+j', LogicalKeyboardKey.keyJ, [_ctrl, _alt], 'screen:reading', from: Screen.search);
        await expectEffect('B rec reading old', 'ctrl+r', LogicalKeyboardKey.keyR, [_ctrl], 'nothing', from: Screen.search);
        await expectEffect('B moved settings', 'ctrl+k', LogicalKeyboardKey.keyK, [_ctrl], 'screen:settings');
        await expectEffect('B moved settings old', 'ctrl+comma', LogicalKeyboardKey.comma, [_ctrl], 'nothing');
        await expectEffect('B cleared find-ref', 'ctrl+o', LogicalKeyboardKey.keyO, [_ctrl], 'nothing');
        await expectEffect('B legacy history still', 'ctrl+alt+y', LogicalKeyboardKey.keyY, [_ctrl, _alt], 'flyout:history');
      });
    }

    if (_phase == 'C') {
      await guard('C kept after restart', () async {
        final s = state();
        final want = {_history: 'ctrl+alt+y', _bookmarks: '', _library: 'ctrl+alt+u', _curSearch: 'ctrl+alt+s', _reading: 'ctrl+alt+j', _settingsKey: 'ctrl+k', _workspace: '', _findRef: ''};
        final bad = {for (final e in want.entries) if (s[e.key] != e.value) e.key: s[e.key]};
        _res('C kept after restart', bad.isEmpty, bad.isEmpty ? 'all 8 values as set in A/B' : 'differs: $bad');
      });
      await guard('C work after restart', () async {
        await expectEffect('C history', 'ctrl+alt+y', LogicalKeyboardKey.keyY, [_ctrl, _alt], 'flyout:history');
        await expectEffect('C library', 'ctrl+alt+u', LogicalKeyboardKey.keyU, [_ctrl, _alt], 'panel:library');
        await expectEffect('C reading', 'ctrl+alt+j', LogicalKeyboardKey.keyJ, [_ctrl, _alt], 'screen:reading', from: Screen.search);
        await expectEffect('C settings', 'ctrl+k', LogicalKeyboardKey.keyK, [_ctrl], 'screen:settings');
        await expectEffect('C find-ref cleared', 'ctrl+o', LogicalKeyboardKey.keyO, [_ctrl], 'nothing');
        await expectEffect('C bookmarks cleared', 'ctrl+shift+b', LogicalKeyboardKey.keyB, [_ctrl, _shift], 'nothing');
      });
      await guard('C reset all', () async {
        await openTab();
        await toggleSection('קיצורים ששינית');
        final btn = find.text('איפוס כל הקיצורים');
        await tester.ensureVisible(btn.first);
        await _pumpFor(tester, const Duration(milliseconds: 600));
        await tester.tap(btn.first);
        await _pumpFor(tester, const Duration(seconds: 1));
        final dialogTexts = [
          for (final e in find.descendant(of: find.byType(Dialog), matching: find.byType(Text)).evaluate())
            ((e.widget as Text).data ?? ''),
        ];
        _note('  reset dialog: $dialogTexts');
        await tester.tap(find.descendant(of: find.byType(Dialog), matching: find.text('איפוס')).first);
        await _pumpFor(tester, const Duration(seconds: 2));
        _note('  after reset: snack=${snackTexts()} v1=${stored()}');
        final s = state();
        final want = {_history: 'ctrl+h', _bookmarks: 'ctrl+shift+b', _library: 'ctrl+l', _curSearch: 'ctrl+f', _reading: 'ctrl+r', _settingsKey: 'ctrl+comma', _workspace: 'ctrl+k', _findRef: 'ctrl+o'};
        final bad = {for (final e in want.entries) if (s[e.key] != e.value) e.key: s[e.key]};
        _res('C reset all', bad.isEmpty, bad.isEmpty ? 'all 8 back to default' : 'differs: $bad');
        _note('  legacy keys after reset: $_history=${Settings.getValue<String>(_history)} $_legacySearch=${Settings.getValue<String>(_legacySearch)} shortcuts=${Settings.getValue<Map>('shortcuts')}');
        await drainSnack();
      });
      await guard('C defaults work', () async {
        await expectEffect('C d history', 'ctrl+h', LogicalKeyboardKey.keyH, [_ctrl], 'flyout:history');
        await expectEffect('C d bookmarks', 'ctrl+shift+b', LogicalKeyboardKey.keyB, [_ctrl, _shift], 'flyout:bookmarks');
        await expectEffect('C d workspace', 'ctrl+k', LogicalKeyboardKey.keyK, [_ctrl], 'flyout:workspaces');
        await expectEffect('C d library', 'ctrl+l', LogicalKeyboardKey.keyL, [_ctrl], 'panel:library');
        await expectEffect('C d find-ref', 'ctrl+o', LogicalKeyboardKey.keyO, [_ctrl], 'panel:findRef');
        await expectEffect('C d reading', 'ctrl+r', LogicalKeyboardKey.keyR, [_ctrl], 'screen:reading', from: Screen.search);
        await expectEffect('C d settings', 'ctrl+comma', LogicalKeyboardKey.comma, [_ctrl], 'screen:settings');
        await expectEffect('C d old history', 'ctrl+alt+y', LogicalKeyboardKey.keyY, [_ctrl, _alt], 'nothing');
      });
    }

    if (_phase == 'E') {
      await guard('E kept after restart', () async {
        _res('E English record kept', state()[_history] == 'ctrl+alt+q', 'history=${state()[_history]} after restart');
        await expectEffect('E history ctrl+alt+q', 'ctrl+alt+q', LogicalKeyboardKey.keyQ, [_ctrl, _alt], 'flyout:history');
      });
      await guard('E English reset one', () async {
        sb.add(const UpdateSettingsLanguageCode('en'));
        await _pumpFor(tester, const Duration(seconds: 2));
        await openTab();
        await showRow(_history);
        final buttons = find.descendant(of: rowOf(_history), matching: find.byType(AppIconButton));
        final tips = [for (final e in buttons.evaluate()) (e.widget as AppIconButton).tooltip];
        _note('  row tooltips=$tips');
        final btn = find.descendant(of: rowOf(_history), matching: find.byWidgetPredicate((w) => w is AppIconButton && w.tooltip.contains('default')));
        await tester.tap(btn.first);
        await _pumpFor(tester, const Duration(seconds: 1));
        _note('  reset one toast=${snackTexts()}');
        _res('E English reset one', state()[_history] == 'ctrl+h' && tips.any((m) => m.contains('default') && !_hasHebrew(m)), 'history=${state()[_history]} tooltip=${tips.where((m) => m.contains('default')).toList()}');
        await drainSnack();
        await expectEffect('E en history default works', 'ctrl+h', LogicalKeyboardKey.keyH, [_ctrl], 'flyout:history');
        await expectEffect('E en old ctrl+alt+q', 'ctrl+alt+q', LogicalKeyboardKey.keyQ, [_ctrl, _alt], 'nothing');
        _note('  v1=${stored()}');
      });
      sb.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('  language back to ${sb.state.settingsLanguageCode}');
    }

    if (_phase == 'D') {
      await guard('D defaults kept after restart', () async {
        final s = state();
        final want = {_history: 'ctrl+h', _bookmarks: 'ctrl+shift+b', _library: 'ctrl+l', _curSearch: 'ctrl+f', _reading: 'ctrl+r', _settingsKey: 'ctrl+comma', _workspace: 'ctrl+k', _findRef: 'ctrl+o'};
        final bad = {for (final e in want.entries) if (s[e.key] != e.value) e.key: s[e.key]};
        _res('D defaults kept after restart', bad.isEmpty, bad.isEmpty ? 'reset survives a restart, old values did not come back' : 'differs: $bad');
        await expectEffect('D history', 'ctrl+h', LogicalKeyboardKey.keyH, [_ctrl], 'flyout:history');
        await expectEffect('D library', 'ctrl+l', LogicalKeyboardKey.keyL, [_ctrl], 'panel:library');
      });
      await guard('D Hebrew record + undo', () async {
        await openTab();
        await record(_history);
        await press(LogicalKeyboardKey.keyW, [_ctrl, _alt]);
        final saved = snackTexts();
        _note('  he saved toast=$saved');
        final ok1 = state()[_history] == 'ctrl+alt+w' && saved.any((s) => s.contains('נשמר'));
        final undo = find.text('בטל');
        _note('  undo buttons=${undo.evaluate().length}');
        await tester.tap(undo.last);
        await _pumpFor(tester, const Duration(seconds: 1));
        final undone = snackTexts();
        _note('  he undo toast=$undone');
        _res('D Hebrew record toast', ok1, 'history=ctrl+alt+w, toast $saved');
        _res('D Hebrew undo', state()[_history] == 'ctrl+h' && undone.any((s) => s.contains('בוטל')) && !ShortcutPreferences.read().containsKey(_history), 'history=${state()[_history]} toast=$undone storedHistory=${ShortcutPreferences.read()[_history]}');
        await drainSnack();
        await expectEffect('D after undo history', 'ctrl+h', LogicalKeyboardKey.keyH, [_ctrl], 'flyout:history');
        await expectEffect('D after undo ctrl+alt+w', 'ctrl+alt+w', LogicalKeyboardKey.keyW, [_ctrl, _alt], 'nothing');
      });
      await guard('D English tab', () async {
        sb.add(const UpdateSettingsLanguageCode('en'));
        await _pumpFor(tester, const Duration(seconds: 2));
        _note('  language now ${sb.state.settingsLanguageCode}');
        await openTab();
        await showRow(_history);
        final heb = <String>{};
        for (final e in find.descendant(of: find.byType(ShortcutsSettingsTab), matching: find.byType(Text)).evaluate()) {
          final s = (e.widget as Text).data ?? (e.widget as Text).textSpan?.toPlainText() ?? '';
          if (_hasHebrew(s)) heb.add(s);
        }
        for (final e in find.descendant(of: find.byType(ShortcutsSettingsTab), matching: find.byType(RichText)).evaluate()) {
          final s = (e.widget as RichText).text.toPlainText();
          if (_hasHebrew(s)) heb.add(s);
        }
        _res('D English tab', heb.isEmpty, heb.isEmpty ? 'no Hebrew text in the open shortcuts tab (topic of history open)' : 'Hebrew texts: ${heb.take(12).toList()}');
      });
      await guard('D English record', () async {
        await record(_history);
        final idle = recorderTexts();
        _note('  en recorder idle texts=$idle');
        await press(LogicalKeyboardKey.keyK, [_ctrl]);
        final taken = recorderTexts();
        _note('  en taken texts=$taken');
        _res('D English taken', taken.any((s) => s.contains('already runs')) && find.text(t('העבר לכאן')).evaluate().isNotEmpty && !taken.any(_hasHebrew), 'ctrl+k: ${taken.where((s) => s.contains('already')).toList()}');
        await press(LogicalKeyboardKey.escape);
        _res('D English Esc', state()[_history] == 'ctrl+h' && state()[_workspace] == 'ctrl+k', 'history=${state()[_history]} workspace=${state()[_workspace]}');
        await press(LogicalKeyboardKey.escape);
        await record(_history);
        await press(LogicalKeyboardKey.keyQ, [_ctrl, _alt]);
        final snack = snackTexts();
        _note('  en saved snack=$snack');
        _res('D English record', state()[_history] == 'ctrl+alt+q' && snack.isNotEmpty && !snack.any(_hasHebrew), 'history=${state()[_history]} snack=$snack');
        await drainSnack();
        await expectEffect('D en history works', 'ctrl+alt+q', LogicalKeyboardKey.keyQ, [_ctrl, _alt], 'flyout:history');
        await openTab();
        await showRow(_history);
        final buttons = find.descendant(of: rowOf(_history), matching: find.byType(AppIconButton));
        final tips = [for (final e in buttons.evaluate()) (e.widget as AppIconButton).tooltip];
        _note('  row tooltips=$tips');
        final btn = find.descendant(of: rowOf(_history), matching: find.byWidgetPredicate((w) => w is AppIconButton && w.tooltip.contains('default')));
        await tester.tap(btn.first);
        await _pumpFor(tester, const Duration(seconds: 1));
        _note('  reset one snack=${snackTexts()}');
        _res('D English reset one', state()[_history] == 'ctrl+h' && tips.any((m) => m.contains('default') && !_hasHebrew(m)), 'history=${state()[_history]} tooltip=${tips.where((m) => m.contains('default')).toList()}');
        await drainSnack();
        await expectEffect('D en history default works', 'ctrl+h', LogicalKeyboardKey.keyH, [_ctrl], 'flyout:history');
      });
      sb.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('  language back to ${sb.state.settingsLanguageCode}');
    }

    nav.add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 3));
    await Settings.flush();
    final errEnd = errFile.existsSync() ? errFile.lengthSync() : 0;
    var added = '';
    if (errEnd > errStart) {
      final raf = errFile.openSync();
      raf.setPositionSync(errStart);
      added = const Utf8Decoder(allowMalformed: true).convert(raf.readSync(errEnd - errStart));
      raf.closeSync();
    }
    _note('errors.txt size $errStart -> $errEnd flutterErrors=$_flutterErrors');
    for (final l in added.split('\n').where((l) => l.trim().isNotEmpty).take(40)) {
      _note('  ERRLINE ${l.length > 300 ? l.substring(0, 300) : l}');
    }
    final entries = added.split('=== ').where((e) => e.trim().isNotEmpty).toList();
    final other = entries.where((e) => !(e.startsWith('Library Update Error (checkForUpdate)') && e.contains('releases: 403'))).toList();
    _note('errors.txt entries=${entries.length} otherThanProxy403=${other.length}');
    _res('errors.txt', other.isEmpty && _flutterErrors == 0, 'no new errors.txt entry except the library update check that the proxy blocks (403); flutterErrors=$_flutterErrors');
    File('$_out/finished_$_phase.txt').writeAsStringSync('ok');
  });
}
