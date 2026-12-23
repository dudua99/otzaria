// Local-only harness for #8036 (never committed): focus after opening a book
// from the library while the library search field has the focus.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

void _note(String s) {
  // ignore: avoid_print
  print('[F8036] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

String _focus() {
  final p = FocusManager.instance.primaryFocus;
  final ctx = p?.context;
  final editable = ctx?.findAncestorWidgetOfExactType<EditableText>() != null ||
      ctx?.widget is EditableText;
  return '${p?.debugLabel ?? p.runtimeType} textField=$editable';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('arrow right after opening from the library (#8036)',
      timeout: Timeout.none, (tester) async {
    app.main(const <String>[]);
    await _pumpFor(tester, const Duration(seconds: 3));
    while (find.byType(App).evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    tabs.add(CloseAllTabs());
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 4));
    ctx.read<FocusRepository>().requestLibrarySearchFocus(selectAll: true);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('library focus: ${_focus()}');
    await tester.enterText(
      find.byWidgetPredicate(
        (w) => w is EditableText && w.focusNode.hasFocus,
      ),
      'עירובין',
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('after typing focus: ${_focus()}');
    final hits = find.text('עירובין').hitTestable();
    _note('hits=${hits.evaluate().length}');
    await tester.tap(hits.last);
    await _pumpFor(tester, const Duration(seconds: 1));
    await tester.tap(hits.last, warnIfMissed: false);
    await _pumpFor(tester, const Duration(seconds: 10));
    final screen = ctx.read<NavigationBloc>().state.currentScreen;
    final tab = tabs.state.currentTab;
    _note('opened screen=$screen tab=${tab?.title} type=${tab.runtimeType}');
    _note('focus after open: ${_focus()}');
    if (tab is TextBookTab) {
      final before = tab.bloc.state;
      _note('selected before=${before is TextBookLoaded ? before.selectedIndex : before.runtimeType} index=${tab.index}');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await _pumpFor(tester, const Duration(seconds: 2));
      final after = tab.bloc.state;
      _note('selected after ←=${after is TextBookLoaded ? after.selectedIndex : after.runtimeType} '
          'next=${tab.navNextSegmentNotifier.value} index=${tab.index} focus=${_focus()}');
    }
    _note('finished');
  });
}
