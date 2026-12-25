import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

/// השדה מצייר את הסמן והבחירה בעצמו: הזזת סמן או בחירה אינן בונות מחדש
/// את [OtzariaSearchField], ושינוי טקסט עדיין כן (כפתור הניקוי מופיע).
void main() {
  testWidgets('הזזת סמן ובחירה אינן בונות מחדש את שדה החיפוש', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: OtzariaSearchField(
              controller: controller,
              hintText: 'חיפוש',
              onClear: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    var builds = 0;
    debugOnRebuildDirtyWidget = (element, _) {
      if (element.widget is OtzariaSearchField) builds++;
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);

    controller.text = 'בראשית';
    await tester.pump();
    expect(builds, 1);
    expect(find.byTooltip(RegExp('נקה')), findsWidgets);

    builds = 0;
    controller.selection = const TextSelection.collapsed(offset: 2);
    await tester.pump();
    controller.selection = const TextSelection(baseOffset: 0, extentOffset: 6);
    await tester.pump();
    expect(builds, 0);

    controller.clear();
    await tester.pump();
    expect(builds, 1);
  });
}
