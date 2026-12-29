import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';

// #4394 / #7669 (Y-PLONI): רווח קשיח מקורי אחרי "סעיף" — שאינו מתג הסעיף של
// הטור — נשאר רווח קשיח בהעתקה. רק רווחים שהתצוגה יצרה חוזרים לרווח רגיל.

void main() {
  for (final text in [
    'כמבואר בסעיף\u00A0ג לעיל',
    'ועיין סעיף\u00A0קטן ד',
    'כמו שכתבתי [סעיף\u00A0ב]\u00A0לעיל',
  ]) {
    test('העתקה בלי מקור לבחירה שומרת את הרווח הקשיח: $text', () async {
      final copied = await buildSelectedTextCopy(
        plainText: text,
        selectedIndex: 0,
        sourceContent: [text],
        textBookState: null,
        settingsState: SettingsState.initial(),
      );
      expect(copied!.plainText, text);
    });
  }
}
