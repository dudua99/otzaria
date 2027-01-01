import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/find_ref/repository/alt_toc_flat_entry.dart';
import 'package:otzaria/utils/text/find_ref_text_matching.dart';

/// #8617 הפך את "פרשת X" בשאילתה למפתח אחד שנבנה מהמילה שאחרי "פרשת"
/// בכותרת. כותרת של פרשות מחוברות ("פרשת תזריע מצורע") יוצרת מפתח רק
/// לראשונה, ולכן "פרשת מצורע" כבר אינו מוצא אותה (לפני #8617 נמצא).
void main() {
  test('פרשה שנייה בכותרת מחוברת נמצאת ב"פרשת X"', () {
    final heading = withParashaKeys(['פרשת', 'תזריע', 'מצורע']);
    expect(
      altTocFlatMatches(heading, altTocParashaQueryTokens(['פרשת', 'תזריע'])),
      isTrue,
    );
    expect(
      altTocFlatMatches(heading, altTocParashaQueryTokens(['פרשת', 'מצורע'])),
      isTrue,
    );
  });

  test('"פרשת" בכותרת האב והשם בכותרת הבן', () {
    // הנתיב המלא של שורת AltToc: "פרשת" בכותרת אחת, "בשלח" בבת שלה
    final path = [
      ...withParashaKeys(['פרשת']),
      ...withParashaKeys(['בשלח']),
    ];
    expect(
      altTocFlatMatches(path, altTocParashaQueryTokens(['פרשת', 'בשלח'])),
      isTrue,
    );
  });
}
