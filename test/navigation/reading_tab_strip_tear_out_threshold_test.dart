import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/view/pane_drop_target.dart';

class _StubTab extends OpenedTab {
  _StubTab(super.title);

  @override
  OpenedTab clone() => this;

  @override
  Map<String, dynamic> toJson() => {'type': '_StubTab', 'title': title};
}

/// סף המשיכה החוצה בגרירת כרטיסיה (#7121, הערת Nathaniel-260): יציאה קטנה
/// מהרצועה או קצרה בזמן לא הופכת את הגרירה להוצאת כרטיסיה.
void main() {
  const stripKey = Key('strip');
  const paneKey = Key('pane');
  const tabWidth = 100.0;
  const stripHeight = 40.0;

  /// יציאה קטנה מהרצועה — קטנה מהמרחק שמתחיל משיכה החוצה.
  const smallExcursion = 12.0;

  /// השתהות קצרה מהזמן שמשיכה החוצה דורשת, ואחת ארוכה ממנו.
  const shortHold = Duration(milliseconds: 100);
  const longHold = Duration(milliseconds: 400);

  late List<OpenedTab> tabs;
  OpenedTab? movedTab;
  int? newIndex;
  OpenedTab? splitWith;

  setUp(() {
    tabs = [for (var i = 0; i < 4; i++) _StubTab('$i')];
    movedTab = null;
    newIndex = null;
    splitWith = null;
  });

  Widget host(TextDirection direction) => MaterialApp(
    home: Directionality(
      textDirection: direction,
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(
              key: stripKey,
              height: stripHeight,
              width: tabs.length * tabWidth,
              child: ReadingTabStrip(
                stripColor: const Color(0xFFF2EBE0),
                tabs: tabs,
                widths: [for (final _ in tabs) tabWidth],
                onReorder: (tab, index) {
                  movedTab = tab;
                  newIndex = index;
                },
                tabBuilder: (tab, index, width) => SizedBox(
                  width: width,
                  child: ColoredBox(
                    color: const Color(0xFFDDDDDD),
                    child: Center(child: Text(tab.title)),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PaneDropTarget(
                key: paneKey,
                tab: _StubTab('מוצג'),
                onDrop: (dragged, _) => splitWith = dragged,
                child: const ColoredBox(
                  color: Color(0xFFEEEEEE),
                  child: SizedBox.expand(),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  double centerX(WidgetTester tester, String title) =>
      tester.getCenter(find.text(title)).dx;

  final dropPreview = find.byWidgetPredicate(
    (widget) => widget.runtimeType.toString() == '_DropPreview',
  );

  /// התצוגה הצפה (מוק החלון) מוסיפה עותק שני של כותרת הכרטיסיה.
  void expectNoTearOut(String reason) {
    expect(find.text('0'), findsOneWidget, reason: reason);
    expect(dropPreview, findsNothing, reason: reason);
  }

  Future<TestGesture> grabFirstTab(WidgetTester tester) async {
    final gesture = await tester.startGesture(
      tester.getCenter(find.text('0')),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump(const Duration(milliseconds: 20));
    return gesture;
  }

  for (final direction in TextDirection.values) {
    testWidgets('יציאה קטנה מתחת לרצועה נשארת סידור מחדש (${direction.name})', (
      tester,
    ) async {
      await tester.pumpWidget(host(direction));
      final strip = tester.getRect(find.byKey(stripKey));
      final before = {for (final t in tabs) t.title: centerX(tester, t.title)};
      final gesture = await grabFirstTab(tester);

      // מעבר אמצע הכרטיסיה השלישית, ובמקביל מעט מתחת לרצועה.
      final x = before['2']! + (before['3']! - before['2']!) * 0.1;
      await gesture.moveTo(Offset(x, strip.center.dy));
      await tester.pump();
      await gesture.moveTo(Offset(x, strip.bottom + smallExcursion));
      await tester.pump();
      await tester.pump(longHold);

      expectNoTearOut('יציאה קטנה מהרצועה אינה משיכה החוצה');
      expect(
        centerX(tester, '0'),
        moreOrLessEquals(x),
        reason: 'הכרטיסיה ממשיכה לעקוב אחרי הסמן לאורך הרצועה',
      );
      expect(
        tester.getCenter(find.text('0')).dy,
        moreOrLessEquals(strip.center.dy),
        reason: 'הכרטיסיה נשארת בתוך הרצועה',
      );
      expect(centerX(tester, '2'), moreOrLessEquals(before['1']!));

      await gesture.up();
      await tester.pumpAndSettle();
      expect(movedTab, same(tabs[0]), reason: 'השחרור נוחת בסדר הרצועה');
      expect(newIndex, 2);
      expect(splitWith, isNull);
    });
  }

  testWidgets('יציאה רחוקה קצרה בזמן אינה מוציאה את הכרטיסיה', (tester) async {
    await tester.pumpWidget(host(TextDirection.rtl));
    // מרכז הכרטיסיה השנייה לפני שהשכנות זזות: "0" תנחת אחריה.
    final second = tester.getCenter(find.text('1'));
    final gesture = await grabFirstTab(tester);
    await gesture.moveTo(second);
    await tester.pump();

    final pane = tester.getRect(find.byKey(paneKey));
    await gesture.moveTo(pane.center);
    await tester.pump();
    await tester.pump(shortHold);
    await gesture.moveBy(const Offset(0, 5));
    await tester.pump();
    expectNoTearOut('לפני שעבר זמן המשיכה אין מוק ואין תצוגת פיצול');

    // חזרה לרצועה לפני תום הזמן מבטלת את המשיכה הממתינה.
    await gesture.moveTo(second);
    await tester.pump();
    await tester.pump(longHold);
    expectNoTearOut('חזרה לרצועה מבטלת את המשיכה');

    await gesture.moveTo(pane.center);
    await tester.pump();
    await tester.pump(shortHold);
    expectNoTearOut('יציאה חדשה מתחילה את מדידת הזמן מההתחלה');

    await gesture.moveTo(second);
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(movedTab, same(tabs[0]));
    expect(newIndex, 1);
    expect(splitWith, isNull);
  });

  testWidgets('יציאה רחוקה שנמשכת מעבר לזמן הסף היא משיכה החוצה', (
    tester,
  ) async {
    await tester.pumpWidget(host(TextDirection.rtl));
    final gesture = await grabFirstTab(tester);
    final pane = tester.getRect(find.byKey(paneKey));
    await gesture.moveTo(pane.center);
    await tester.pump();
    // הסמן עומד במקום: גם בלי תנועה נוספת הגרירה עוברת לאזור הקריאה.
    await tester.pump(longHold);
    await tester.pump();

    expect(
      find.text('0'),
      findsNWidgets(2),
      reason: 'אחרי זמן הסף מוצגת התצוגה הצפה',
    );
    expect(dropPreview, findsOneWidget, reason: 'ותצוגת הפיצול של אזור הקריאה');

    await gesture.up();
    await tester.pumpAndSettle();
    expect(splitWith, same(tabs[0]), reason: 'השחרור מפצל כמו קודם');
    expect(movedTab, isNull);
  });
}
