// Local-only check for #7084 (never committed): type Hebrew through the real
// GTK input path into the app's search fields and log what Flutter receives.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';

const _dir = '/tmp/ime7084';

void _note(String s) {
  // ignore: avoid_print
  print('[IME] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _sleep(int ms) => Future<void>.delayed(Duration(milliseconds: ms));

String _units(String s) =>
    s.codeUnits.map((c) => c.toRadixString(16).padLeft(4, '0')).join(' ');

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('ime 7084', timeout: Timeout.none, (tester) async {
    try {
      Directory(_dir).createSync(recursive: true);
      app.main(const <String>[]);
      while (find.byType(App).evaluate().isEmpty) {
        await _sleep(50);
      }
      await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
      await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
      _note('LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} localeName=${Platform.localeName}');
      await _sleep(12000);
      final skip = find.text('דלג — אגלה לבד');
      if (skip.evaluate().isNotEmpty) {
        await tester.tap(skip.first);
        await _sleep(1500);
      }
      final ctx = tester.element(find.byType(App));
      for (final screen in [Screen.find, Screen.search, Screen.library]) {
        ctx.read<NavigationBloc>().add(NavigateToScreen(screen));
        await _sleep(2500);
        final all = find.byType(EditableText);
        _note('screen=$screen editable=${all.evaluate().length} textfield=${find.byType(TextField).evaluate().length} hit=${find.byType(TextField).hitTestable().evaluate().length}');
        if (all.evaluate().isEmpty) continue;
        final field = all.first;
        await tester.tap(field, warnIfMissed: false);
        await _sleep(300);
        tester.widget<EditableText>(field).focusNode.requestFocus();
        await _sleep(800);
        final et = tester.widget<EditableText>(field);
        et.controller.clear();
        File('$_dir/ready_${screen.name}').writeAsStringSync('1');
        for (var i = 0; i < 200 && !File('$_dir/typed_${screen.name}').existsSync(); i++) {
          await _sleep(100);
        }
        await _sleep(1500);
        final text = et.controller.text;
        _note('screen=$screen focused=${et.focusNode.hasFocus} text="$text" units=[${_units(text)}]');
      }
      _note('finished');
    } catch (e, st) {
      _note('EXCEPTION $e\n$st');
    }
    exit(0);
  });
}
