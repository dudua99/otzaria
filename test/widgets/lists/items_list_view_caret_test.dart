import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/lists/items_list_view.dart';

class _Book {
  final String title;
  const _Book(this.title);
}

class _Item {
  final String ref;
  const _Item(this.ref);
  _Book get book => _Book(ref);
}

void main() {
  final items = [for (var i = 0; i < 300; i++) _Item('שבת דף $i')];

  Future<int Function()> pump(WidgetTester tester) async {
    var keyReads = 0;
    await tester.binding.setSurfaceSize(const Size(800, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ItemsListView(
            items: items,
            onItemTap: (_, _, _) {},
            onDelete: (_, _) {},
            onClearAll: (_) {},
            hintText: 'חיפוש...',
            emptyText: 'ריק',
            notFoundText: 'לא נמצא',
            clearAllText: 'נקה',
            searchKeyBuilder: (item) {
              keyReads++;
              return (item as _Item).ref;
            },
          ),
        ),
      ),
    );
    await tester.pump();
    return () => keyReads;
  }

  TextEditingController controller(WidgetTester tester) =>
      tester.widget<TextField>(find.byType(TextField)).controller!;

  testWidgets('הזזת הסמן בשדה החיפוש אינה מדרגת מחדש את הרשימה', (
    tester,
  ) async {
    final keyReads = await pump(tester);
    await tester.enterText(find.byType(TextField), 'שבת');
    await tester.pump();
    final afterTyping = keyReads();
    expect(afterTyping, greaterThanOrEqualTo(items.length));

    final c = controller(tester);
    c.selection = const TextSelection.collapsed(offset: 1);
    await tester.pump();
    c.selection = const TextSelection(baseOffset: 0, extentOffset: 3);
    await tester.pump();

    expect(keyReads(), afterTyping);
  });

  testWidgets('הזזת הסמן עדיין מנקה את השורה הממוקדת', (tester) async {
    await pump(tester);
    await tester.enterText(find.byType(TextField), 'שבת');
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    final focused = find.byWidgetPredicate(
      (w) => w is ValueListenableBuilder<int>,
    );
    expect(focused, findsWidgets);
    final notifier = (tester.widget(
      focused.first,
    ) as ValueListenableBuilder<int>).valueListenable;
    expect(notifier.value, isNot(-1));

    controller(tester).selection = const TextSelection.collapsed(offset: 1);
    await tester.pump();
    expect(notifier.value, -1);
  });
}
