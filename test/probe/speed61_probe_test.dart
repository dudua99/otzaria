import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

void main() {
  for (final withActions in [false, true]) {
    for (final hint in [false, true]) {
    testWidgets('probe actions=$withActions compactHint=$hint', (tester) async {
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 300,
                  child: OtzariaSearchField(
                    controller: controller,
                    focusNode: focusNode,
                    hintText: 'חפש כאן בספרייה כולה...',
                    compactHintText: hint ? 'חפש' : null,
                    onClear: () {},
                    trailingActions: withActions
                        ? [
                            OtzariaSearchAction.settings(onPressed: () {}),
                            OtzariaSearchAction.icon(
                              iconData: Icons.filter_alt,
                              onPressed: () {},
                              tooltip: 'סינון',
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byType(EditableText));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'ש');
      await tester.pumpAndSettle();
      final counts = <String, int>{};
      var total = 0;
      debugOnRebuildDirtyWidget = (e, builtOnce) {
        total++;
        final n = e.widget.runtimeType.toString();
        counts[n] = (counts[n] ?? 0) + 1;
      };
      for (final t in ['של', 'שלו', 'שלום']) {
        await tester.enterText(find.byType(EditableText), t);
        await tester.pump();
      }
      debugOnRebuildDirtyWidget = null;
      final top = counts.entries.toList()..sort((a, b) => b.value - a.value);
      // ignore: avoid_print
      print('SPEED61 actions=$withActions hint=$hint total=$total per-letter=${total / 3} '
          'field=${counts['OtzariaSearchField'] ?? 0} textField=${counts['TextField'] ?? 0} '
          'top=${top.take(12).map((e) => '${e.key}:${e.value}').join(' ')}');
    });
    }
  }
}
