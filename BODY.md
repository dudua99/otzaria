## מה השתנה

שלושה קבצי בדיקה בתיקייה `test/core/windowing/` (מתוך 30 הקבצים שבתיקייה; נקראו במלואם 30 קבצים). חמישה קומיטים, כל אחד קובץ אחד וסוג שינוי אחד:

- `pdf_tab_transfer_test.dart` — הוסרה בדיקה אחת (כפילות) וחוזקה בדיקה אחת.
- `payload_roundtrip_test.dart` — חוזקו ארבע בדיקות שבדקו רק את סוג הכרטיסיה שחזרה.
- `mac_edit_menu_test.dart` — הוסרו שתי בדיקות (כפילות של בדיקות באותה תיקייה).

לא שונה שום קובץ מחוץ ל-`test/`. שאר הבדיקות בתיקייה נשארו כמות שהן.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | ca1018901 | `pdf_tab_transfer_test.dart:22` "כרטיסיית PDF ניתנת להעברה בין חלונות" | `RunnerWindowChannel.canTransfer` — 5 קריאות ב-`lib/` (הראשית: `cross_window_tab_drag.dart:143`) | קוראת ל-`canTransfer` על `PdfBookTab` פשוט וטוענת רק `isTrue`; אותה קריאה בדיוק, עם מצב משתמש נוסף, נמצאת בבדיקה שמתחתיה באותו קובץ | `pdf_tab_transfer_test.dart:30` "כרטיסיית PDF עם מצב משתמש שורדת…"; `payload_roundtrip_test.dart:50` "ספר PDF" (עובר באותו מסלול ובודק את העמוד) | הוסרה — כפילות. הוכחה: שינוי `canTransfer` כך שיחזיר false לכל `PdfBookTab` — הבדיקה שנשארה נכשלת |
| 2 | dca706d23 | `pdf_tab_transfer_test.dart:30` "כרטיסיית PDF עם מצב משתמש שורדת את מסלול המטען" | `RunnerWindowChannel.transferRoundTrip` / `PdfBookTab.fromJson` | השם מבטיח שהמפרשים הפעילים והזום שורדים, אבל נבדק רק ש-`canTransfer` מחזיר `true` | `payload_roundtrip_test.dart:50` בודק רק את מספר העמוד | חוזקה: נבדקים עמוד, `activeCommentators` ו-`savedZoom` אחרי הסבב. מוטציה: ב-`PdfBookTab.fromJson` לאפס `savedZoom` ולהשמיט `activeCommentators` — הישנה עוברת, החדשה נכשלת |
| 3 | d43ebfc5e | `payload_roundtrip_test.dart:36` "כרטיסיית כלי" | `ToolTab.fromJson` — נקרא בכל שחזור כרטיסיה | נבדק רק `isA<ToolTab>` — גם כרטיסיה ריקה שחזרה עוברת (הבאג שהקובץ בא למנוע: חלון נפתח בלי תוכן) | `tool_tab_test.dart` (תיקיית `tabs/models`) בודק `toolId` על JSON ישיר, לא דרך `jsonEncode` | חוזקה: נבדק `toolId`. מוטציה: `ToolTab.fromJson` קובע `toolId` קבוע — הישנה עוברת, החדשה נכשלת |
| 4 | d43ebfc5e | `payload_roundtrip_test.dart:79` "מפרשים על ספר PDF" | `PdfCommentatorsTab.fromJson` → `PdfBookTab.fromJson` | נבדק רק `isA<PdfCommentatorsTab>` | אין | חוזקה: נבדקים שם הספר ומספר העמוד של `sourceTab`. מוטציה: `PdfBookTab.fromJson` מתעלם מ-`pageNumber` — הישנה עוברת, החדשה נכשלת |
| 5 | d43ebfc5e | `payload_roundtrip_test.dart:85` "טאב מפוצל" | `CombinedTab.fromJson` | נבדק רק `isA<CombinedTab>` — חלונית שהוחלפה או איבדה תוכן לא תיתפס | `pdf_tab_transfer_test.dart:40` (רק `canTransfer`) | חוזקה: נבדק שהימנית היא הטקסט (אינדקס 12) והשמאלית ה-PDF (עמוד 7). מוטציה: `CombinedTab.fromJson` מחליף ימין ושמאל — הישנה עוברת, החדשה נכשלת |
| 6 | d43ebfc5e | `payload_roundtrip_test.dart:98` "ספר טקסט עם תצורת חיפוש מלאה" | `ReadingTabSearchState.fromJson` | הבדיקה נבנתה בשביל מפתחות מספריים שחוזרים מ-JSON כמחרוזות, אבל בודקת רק `isA<TextBookTab>` | `test/tabs/models/reading_snapshot_test.dart:55` בודקת שמירה ושחזור של תצורת החיפוש, אבל ישירות (`toJson`→`fromJson`) בלי `jsonEncode` — ולכן המפתחות המספריים נשארים מספריים ולא נבדק הפער שהקובץ הזה בא לכסות | חוזקה: נבדקים `searchText`, `alternativeWords` ו-`spacingValues`. מוטציה: פענוח המילים החלופיות והריווח מחזיר ריק — הישנה עוברת, החדשה נכשלת |
| 7 | 05b92420c | `mac_edit_menu_test.dart:42` "הפריטים לא מצהירים על מקש" | `buildMacEditMenu` — נקרא ב-`mac_menu_bar.dart:110` (תפריט מק) | בונה את התפריט בברירת המחדל ובודק שאין קיצור באף פריט — בדיוק מה שבודקת הבדיקה המקבילה, שבודקת גם את מספר הפריטים | `mac_edit_menu_shortcuts_test.dart:39` "כשהדגל כבוי (ברירת המחדל) אין מקש באף פריט" | הוסרה — כפילות. הוכחה: `kMacEditMenuShortcutsEnabled = true` — שתי הבדיקות בקובץ המקביל נכשלות |
| 8 | 05b92420c | `mac_edit_menu_test.dart:52` "באנגלית התפריט מתורגם לפי הקטלוג" | `buildMacEditMenu(language: english)` | `containsAll` של חמש תוויות ו-`isNotEmpty` — חלש יותר מהבדיקה המקבילה שמשווה בדיוק את כל ששת הפריטים ואת הכותרת | `mac_edit_menu_english_labels_test.dart:17` | הוסרה — כפילות. הוכחה: ביטול התרגום (`t` מחזיר עברית) — הבדיקה בקובץ המקביל נכשלת |

ספירה: 8 שורות — 3 הוסרו, 5 חוזקו, שאר הבדיקות בקבצים אלה נשארו.

## קוד מת (לא שונה ב-PR הזה)

אין.

## בדיקות

כל 30 קבצי `test/core/windowing/*_test.dart` (ללא תת-תיקיות):

| | עברו | דולגו | נכשלו |
|---|---|---|---|
| לפני (`dev`) | 270 | 2 | 0 |
| אחרי (הענף) | 267 | 2 | 0 |

ההפרש — שלוש הבדיקות שהוסרו, ותו לא.

כיסוי (`flutter test --coverage` על אותם קבצים, לפני ואחרי): אותן שורות מכוסות ב-1758 קבצי `lib/`; אף שורה לא איבדה כיסוי.

`dart analyze` ו-`dart format --set-exit-if-changed` על שלושת הקבצים — נקי. ההפרש מול `dev` כולל רק קבצים תחת `test/`; אין תגית issue בשורות שהוסרו.

<!-- SUITE -->
