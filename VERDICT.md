WINDOWS-LOCAL-RECHECK
QA בלתי תלוי (worker 00-C) של prbody/7323f-fix. מצד הקוד והבדיקות התיקון תקין; נשאר רק להריץ ב-Windows את וריאנטים a ו-d מ-notes/7323f.md (10/10 כל אחד, GetFocus עובר ל-FLUTTERVIEW אחרי Ctrl+Tab).

ענף: fix/page-shape-tab-focus-7323 @ f6efe3f6aae3cbc7ba8f0ee7ab7bedd602c76285 (3 קומיטים מעל upstream/dev b038fc184).
כותרת PR: תיקון issue #7323 — טאב בצורת הדף מקבל פוקוס כשהוא מופעל
Closes #7323 (ה-issue פתוח; אין PR פתוח אחר שמזכיר אותו).

מה בדקתי:
- שורש הבעיה: ה-return בצורת הדף ב-post-frame callback של text_book_screen (0c476e1ec) לא ביקש פוקוס בכלל. ה-requester של SimpleTextViewer נרשם מאוחר יותר (5d323aa12, issue #472) בדיוק כדי שהמנגנון המרכזי ימקד אותו. אבל reading_screen מדלג כש-_viewBlurred (7de8d5af6). התיקון מיישר את צורת הדף לתצוגה הרגילה, באותם שומרים: דיאלוג, שדה קלט, חלונית לא פעילה, קורא תוסף. זה תיקון שורש ולא עטיפה.
- רגרסיות: טאב רקע (KeepAlive, issue #472) מוגן בשומר activePane. ה-requester עצמו בודק _isTabInForeground. אין fallback ל-Focus החיצוני, ולכן פאנל החיפוש לא נחטף.
- נקודה קטנה שלא שיניתי: אם ה-Focus החיצוני עצמו מחזיק בפוקוס בצורת הדף, עדיין יש unfocus+return בלי בקשה באותו frame. ההתנהגות זהה ל-dev, וה-build הבא מבקש.

קומיט שהוספתי (f6efe3f6a): חיזוק הבדיקה. עכשיו נבדק שהפוקוס בתוך החלונית של הטאב השני (ActivePaneMarker), ובצורת הדף שהוא ב-PageShapeContentFocus. קודם נבדק רק "לא FocusScopeNode".

הוכחת כישלון על dev: גרסת צורת הדף נכשלת על b038fc184 (Root Focus Scope [PRIMARY FOCUS]). גרסת הביקורת (תצוגה רגילה) עוברת.
בדיקות (229 קבצים קשורים, flutter test -j 1, Flutter 3.50.1):
- ענף: 3939 עברו, 4 דולגו, 0 נכשלו.
- dev: 3938 עברו, 4 דולגו, 1 נכשלה (רק הבדיקה החדשה).
analyze ו-format (כל הקבצים שנגעתי בהם) נקיים. ui_lint זהה ל-dev.
קונפליקטים: merge-tree נקי מול upstream/dev 5275ee458. אין קונפליקט חדש מול אף אחד מ-87 ה-PR הפתוחים.
לא נוספה הגדרה חדשה. אין שינוי ויזואלי, ולכן אין צורך בצילומים.
להחלטת המתחזקים: התצפית המשנית (חזרה לטאב התוסף בלחיצה על הכותרת) נשארת כמעקב נפרד, כמו ב-BODY.
