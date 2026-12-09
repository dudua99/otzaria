## הבעיה
בשינוי שם של שולחן עבודה (חלון "שולחנות עבודה" ← עיפרון), השדה נפתח עם הסמן בסוף השם הקיים. כדי לתת שם חדש צריך קודם למחוק את הישן ידנית.
החלטה (Y-PLONI): השם צריך להיות מסומן, כמו בכל מקום בתוכנה, כך שהקלדה מחליפה אותו מיד.

## הסיבה
ב-`_WorkspaceNameField._startEditing` הסימון נקבע כסמן בסוף השם (`TextSelection.fromPosition(TextPosition(offset: name.length))`). כך זה היה מהמימוש המקורי, ונשאר כשהשדה הועבר ל-`_WorkspaceNameField` ב-60b2e2e4d7. הפוקוס האוטומטי (`autofocus`) כבר קיים.

## התיקון
בכניסה לעריכה השם כולו מסומן (`TextSelection(baseOffset: 0, extentOffset: name.length)`), באותה צורה שבה זה נעשה בשדות אחרים (למשל דיאלוג כתובת המייל בדיווח). הפוקוס נשאר אוטומטי, כך שאפשר להקליד מיד בלי לחיצה נוספת. שורה אחת הוחלפה; אין הגדרה חדשה.

Closes #6993

## צילומים מהאפליקציה
בנייה אמיתית ל-Linux על Xvfb, ספרייה v41, חלון 1366x768, ממשק בעברית. למעלה לפני (dev), למטה אחרי:

![לפני ואחרי](https://github.com/dudua99/otzaria/blob/qa-shots/6993-real/rename_before_after_crop.png?raw=true)

| לפני | אחרי |
|---|---|
| ![](https://github.com/dudua99/otzaria/blob/qa-shots/6993-real/before_rename_started.png?raw=true) | ![](https://github.com/dudua99/otzaria/blob/qa-shots/6993-real/after_rename_started.png?raw=true) |

## בדיקות
- בדיקה חדשה ב-`test/workspaces/workspace_switcher_dialog_test.dart`: אחרי לחיצה על העיפרון השדה בפוקוס והשם כולו מסומן. נכשלת על dev (הסימון: סמן בסוף, offset 11), עוברת עם התיקון.
- `flutter test -j 1` על `test/workspaces` וכל הבדיקות שמייבאות את `workspace_switcher_dialog.dart`: בענף 337 עברו, 0 נכשלו; על dev ‏336 עברו, 0 נכשלו (ההפרש = הבדיקה החדשה).
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם; `dart tool/ui_lint_cli.dart` — אין הפרות חדשות.

<!-- SUITE -->
