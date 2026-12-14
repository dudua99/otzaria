import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/plugins/declarative/services/declarative_host_action_executor.dart';

/// הודעה קופצת מסתיימת בלי נקודה (#7148, החלטת Y-PLONI 14.12).
void main() {
  tearDown(UiSnack.hide);

  Future<void> pumpHost(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigatorKey,
        home: const Scaffold(body: SizedBox()),
      ),
    );
  }

  Future<void> showAndSettle(WidgetTester tester, VoidCallback show) async {
    show();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  group('UiSnack.withoutFinalPeriod', () {
    test('מוריד נקודה אחת בסוף משפט עברי ואנגלי', () {
      expect(
        UiSnack.withoutFinalPeriod('הטקסט המעוצב הועתק.'),
        'הטקסט המעוצב הועתק',
      );
      expect(UiSnack.withoutFinalPeriod('Text copied.'), 'Text copied');
    });

    test('הודעה מרובת משפטים — רק הנקודה האחרונה יורדת', () {
      expect(
        UiSnack.withoutFinalPeriod('לא ניתן לשמור. נסו שוב.'),
        'לא ניתן לשמור. נסו שוב',
      );
      expect(
        UiSnack.withoutFinalPeriod('שורה ראשונה.\nשורה שנייה.'),
        'שורה ראשונה.\nשורה שנייה',
      );
    });

    test('אינו נוגע בשלוש נקודות, בסימני שאלה וקריאה ובנקודתיים', () {
      for (final message in [
        'בודק עדכונים...',
        'בודק עדכונים…',
        'האם להמשיך?',
        'שים לב!',
        'הקבצים הבאים:',
        'הטקסט המעוצב הועתק',
      ]) {
        expect(UiSnack.withoutFinalPeriod(message), message, reason: message);
      }
    });

    test('קישור, נתיב או מספר גרסה בסוף — הנקודה נשארת', () {
      for (final message in [
        'קישור חיצוני: https://example.com/page.',
        'הקובץ יוצא אל /home/user/export.',
        r'הקובץ יוצא אל C:\Users\a\export.',
        'עודכן לגרסה 1.2.3.',
      ]) {
        expect(UiSnack.withoutFinalPeriod(message), message, reason: message);
      }
    });

    test('נקודה בתוך מירכאות או סוגריים שייכת לציטוט ונשארת', () {
      for (final message in ['נאמר "שלום."', '(הסבר מלא.)']) {
        expect(UiSnack.withoutFinalPeriod(message), message, reason: message);
      }
    });

    test('נקודה אחרי מירכאה או סוגר — נקודת המשפט, ויורדת', () {
      expect(
        UiSnack.withoutFinalPeriod('נוסף לספר "בראשית".'),
        'נוסף לספר "בראשית"',
      );
      expect(
        UiSnack.withoutFinalPeriod('חיפוש חכם (ניסיוני).'),
        'חיפוש חכם (ניסיוני)',
      );
    });

    test('רווח בסוף ואחריו נקודה; הודעה ריקה אינה משתנה', () {
      expect(UiSnack.withoutFinalPeriod('הועתק.  \n'), 'הועתק');
      expect(UiSnack.withoutFinalPeriod(''), '');
      expect(UiSnack.withoutFinalPeriod('   '), '   ');
      expect(UiSnack.withoutFinalPeriod('.'), '.');
    });
  });

  testWidgets('כל נתיבי UiSnack מציגים את ההודעה בלי נקודה בסוף', (
    tester,
  ) async {
    await pumpHost(tester);
    final paths = <String, void Function(String)>{
      'show': UiSnack.show,
      'showError': UiSnack.showError,
      'showSuccess': UiSnack.showSuccess,
      'showWarning': UiSnack.showWarning,
      'showQuick': UiSnack.showQuick,
      'showChecking': UiSnack.showChecking,
      'showWithAction': (m) => UiSnack.showWithAction(
        message: m,
        actionLabel: 'בטל',
        onAction: () {},
      ),
    };
    for (final MapEntry(key: name, value: show) in paths.entries) {
      await showAndSettle(tester, () => show('הודעת $name.'));
      expect(find.text('הודעת $name'), findsOneWidget, reason: name);
      expect(find.text('הודעת $name.'), findsNothing, reason: name);
      UiSnack.hide();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('הודעת תוסף (UiSnackPresenter) מקבלת אותו כלל', (tester) async {
    await pumpHost(tester);
    await showAndSettle(
      tester,
      () => const UiSnackPresenter().show(
        'הפעולה הושלמה.',
        'success',
        pluginName: 'תוסף',
      ),
    );
    expect(find.text('הפעולה הושלמה · מאת תוסף'), findsOneWidget);
    UiSnack.hide();
    await tester.pumpAndSettle();
  });
}
