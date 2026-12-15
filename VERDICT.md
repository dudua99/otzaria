READY
QA בלתי תלוי ל-ta11-2 (לפי סעיף 4 של testaudit). לא נדרשו קומיטים: הענף test/audit-core-windowing-ta11-2 נשאר ב-05b92420c (4 קומיטים מעל upstream/dev 04dd3bb51, קובץ אחד וסוג אחד בכל קומיט).
כותרת PR: בדיקות core/windowing: הסרת כפולות וחיזוק בדיקות חלשות
הסרות (3 מתוך 3 נבדקו במוטציה, בענף, בלי הבדיקה שהוסרה):
- canTransfer מחזיר false ל-PdfBookTab ← pdf_tab_transfer_test "כרטיסיית PDF עם מצב משתמש…" נכשלת (Expected true).
- shortcut: true תמיד ב-buildMacEditMenu ← mac_edit_menu_shortcuts_test "כשהדגל כבוי… אין מקש" נכשלת.
- t() מחזיר עברית ב-buildMacEditMenu ← mac_edit_menu_english_labels_test נכשלת. הצד העברי מכוסה ב"מבנה התפריט".
חיזוקים (5 מתוך 5 שוחזרו: הישנה עוברת, החדשה נכשלת): fromJson בלי activeCommentators/savedZoom; toolId קבוע ב-ToolTab.fromJson; pageNumber=1 ב-PdfBookTab.fromJson (הבדיקה הישנה "מפרשים על ספר PDF" עוברת); החלפת ימין/שמאל ב-decodeCombinedTab; alternativeWords/spacingValues ריקים ב-ReadingTabSearchState.fromJson.
עמודות "מי משתמש היום" נבדקו ב-git grep: canTransfer נקרא 5 פעמים ב-lib (cross_window_tab_drag.dart:143), buildMacEditMenu ב-mac_menu_bar.dart:110. הבדיקות המקבילות קיימות בשורות שצוינו.
ספירות (Flutter 3.50.1, tool/flutter_test_in_ram.sh -j 1), 30 הקבצים ברמה העליונה של test/core/windowing: בסיס 270/2 דולגו/0 נכשלו, ענף 267/2/0. כל התיקייה כולל תתי-תיקיות: בסיס 459, ענף 456, 0 נכשלו.
עם upstream/dev העדכני (1b20b6096) + קבצי הענף: test/core/windowing 456/2/0, test/tabs/models 281/0/0.
כיסוי: lcov זהה בבסיס ובענף, 1758 קבצים, 4214 שורות מכוסות, אף שורה לא אבדה.
dart analyze ו-dart format --set-exit-if-changed על 3 הקבצים: נקיים. רק קבצים תחת test/. אין תגיות issue בשורות שהוסרו. אף קובץ לא ברשימת קבצי ה-PRs הפתוחים.
merge-tree מול upstream/dev העדכני: נקי.
הערה קטנה (לא חוסמת): הבדיקות המחוזקות לא קוראות ל-dispose על הכרטיסיה המשוחזרת, כמו שאר הבדיקות בקובץ payload_roundtrip.
אין החלטות פתוחות. אין צורך בבדיקה חזותית (בדיקות בלבד).
