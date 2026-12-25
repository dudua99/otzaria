// הוספה בסוף main() של עותק של test/shortcuts/reader_arrow_routing_test.dart (upstream/dev 6e64afe72)
  for (final view in _View.values) {
    for (final where in ['reader', 'button', 'field', 'root', 'unfocus']) {
      _test('PROBE ctrl+k ${view.name} focus=$where', (tester) async {
        final harness = await _mount(tester, view, const {
          'key-shortcut-switch-workspace': '',
          'key-shortcut-open-settings': 'ctrl+k',
        });
        if (where == 'button') {
          final b = find.byType(OutlinedButton);
          Focus.of(tester.element(find.text('כפתור'))).requestFocus();
          await tester.pumpAndSettle();
          b.evaluate();
        } else if (where == 'field') {
          await tester.tap(find.byType(TextField));
          await tester.pumpAndSettle();
        } else if (where == 'root') {
          FocusManager.instance.rootScope.requestFocus();
          await tester.pumpAndSettle();
        } else if (where == 'unfocus') {
          FocusManager.instance.primaryFocus?.unfocus();
          await tester.pumpAndSettle();
        }
        debugPrint('PROBE focus=${FocusManager.instance.primaryFocus}');
        await tester.sendKeyDownEvent(_shortcutModifier);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
        await tester.sendKeyUpEvent(_shortcutModifier);
        await tester.pumpAndSettle();
        debugPrint('PROBE events=${harness.navigation.events}');
        expect(harness.navigation.events, isNotEmpty);
      });
    }
  }
}
