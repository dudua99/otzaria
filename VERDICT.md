READY
פיצול split29b: שלושה קבצים ארוכים פוצלו ל-17 קבצים חדשים, בהעברה בלבד. ענף refactor/split-b-2912 @ 14d1b4fe3.
- ממשיך את עבודת 99-U1 (wip/fix-split29b 87fffd2c2, נעצרה בגבול הזמן). הקומיט fixup! אוחד לקומיט שלו (autosquash). העץ זהה ל-87fffd2c2 (diff ריק). בענף יש 18 קומיטים על dev 26b643ca2, קומיט אחד לכל קובץ חדש.
- גודל הקבצים: library_update_repository.dart מ-2568 ל-822 שורות. semantic_search_repository.dart מ-2442 ל-1283. empty_library_bloc.dart מ-2716 ל-1329. הפירוט ב-TABLE.tsv.
- הוכחה 1, ‏split_check.py 26b643ca2 HEAD:
  - MISSING imports/comments/brackets: 0. השמות: 29 לפני, 29 אחרי.
  - MISSING code 79 ו-ADDED code 126. בדקתי במכונה את כל השורות, אחרי שהסרתי את הקידומת ‏EmptyLibraryBloc./LibraryUpdateRepository./SemanticSearchRepository., רווחים, פסיק סוגר וסוגריים מסולסלים. כל שורה שחסרה נמצאת בקוד החדש, וכל שורה שנוספה נמצאת בקוד הישן. 0 לא מוסברות.
  - ההסבר: בתוך extension צריך לכתוב את שם המחלקה לפני קריאה ל-static. אחרי זה השורה נשברת בפורמט. ב-4 משפטי if נוספו סוגריים מסולסלים כי השורה הארוכה כבר לא נכנסת ב-80 תווים (lint ‏curly_braces): ‏_isBrokenDelta rethrow, ‏_isCancellation rethrow, ‏_recoverLegacyTalmudReplacement return, ‏importsDb await. אין שינוי לוגיקה.
- הוכחה 2: 13 השמות הציבוריים שעברו (4 הקבצים הקטנים של library_update). ספירת ההפניות ב-lib, ‏test, ‏integration_test ו-tool, בלי שורות import, זהה ב-dev ובענף לכל שם. הקובץ הישן מייצא אותם מחדש (export), ואף קורא לא שונה. כל שאר ההעברות הן מתודות פרטיות שעברו לקבצי part עם extension, כמו semantic_keyed_update.dart שכבר קיים. אין בדיקה או כלי שקוראים את הקבצים כטקסט.
- הוכחה 3: dart analyze נקי בכל אחד מ-18 הקומיטים (3 התיקיות והבדיקות שלהן). ‏flutter analyze על כל הפרויקט נקי (99-U1, על אותו עץ). dart format ו-ui_lint: 0 חדשות.
- הוכחה 4: כל הבדיקות, ב-61 shards לפי תיקייה (flutter test -j 2), בענף מול dev 26b643ca2 על אותה מכונה: בענף 41,298 עברו, 427 דולגו ו-28 נכשלו. ב-dev 41,299, ‏427 ו-27. 27 הכישלונות זהים בשמם בשני הצדדים: הרשאות או chmod כש-root, וסקריפטי release שתלויים בסביבה. הכישלון הנוסף בענף הוא בדיקת זמן, text_encoding_performance_test "פענוח מלא אחד בלבד" (12,047 מול סף 10,925 מיקרו-שניות, תחת עומס של שתי ריצות במקביל). היא עוברת 3 מתוך 3 כשמריצים אותה לבד, והקובץ שלה לא שייך לפיצול.
- הוכחה 5: 99-U1 הריץ על העץ הזהה build של Linux תחת Xvfb עם ספרייה v44. האפליקציה עלתה, והגדרות ← ספרייה והגדרות ← חיפוש נפתחו, עם 0 FLUTTER ERROR.
- הוכחה 6: אין import חדש של חבילה. הקבצים החדשים מייבאים רק מה שהקובץ המקורי כבר ייבא.
- התנגשויות: merge-tree נקי מול dev bcaafd11b. אין התנגשות חדשה עם אף אחד מ-66 ה-PRs הפתוחים (29.12, 19:20Z), ואף אחד מהם לא נוגע ב-3 הקבצים.
- נמצא בדרך, לא תוקן: אין.
- עוד אפשר לפצל (לפי היעד של 300-800 שורות): empty_library_bloc.dart, ‏1329 שורות (עזרי הקבצים הסטטיים). semantic_search_repository.dart, ‏1283 (ה-API הציבורי והעזרים). את 4 הקבצים הקטנים (30-70 שורות) אפשר לאחד לחוזה אחד.
