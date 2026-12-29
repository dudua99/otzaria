NOT READY
NEEDS REPORT: בדוח c447a439 לבדוק ברשימת המודולים את ה-sha256 (או גרסת הקובץ) של flutter_windows.dll: native.2 ל-x64 = 2f5aaa1b74ecab16eb09bb182e112df7e77049c79d8e5cc1dd4e75df830efcbb, native.1 = a4a7a9951d573336697555cdcca13c2a561d9d9b62b60de6872f7ba95f388e7c, אחר = מנוע רגיל. וגם: איזה צומת קיבל את האירוע (תפקיד, אורך value/label), אם הדוח שומר משהו כזה.

| issue | סיבה מוכחת | תוקן ב-dev? | תיקון | מה פתוח |
|---|---|---|---|---|
| #8498 | מסלול NotifyAccessibilityEvent(kValueChanged) -> UpdateComputedHypertext -> GetInnerText -> Utf8ToUtf16 במנוע. בקוד זה מוכח; למה הוא לקח 11 ש' לא מוכח (אין נתוני הצומת) | לא. native.2 (6d5933cd6) לא נוגע במסלול הזה | אין בצד האפליקציה. במנוע: שינוי קטן ב-fml/string_conversion.cc (ראו BODY) רק עם הרכז | איזה מנוע היה אצל המדווח; איזה צומת ובאיזה גודל |

עיקר (פירוט ב-BODY.md):
- (ב) לא מכוסה. תיקוני #8100 (patches 080–110 ב-native.2, וגם 020 מ-native.1) מקטינים המרות רק ב-MaxTextOffset (מטמון אורכים + אורך UTF-16 בלי המרה) ובהתראות מחיקה ב-AXTree::Unserialize. GetInnerText / GetString16Attribute / fml::Utf8ToUtf16 זהים לגמרי במנוע הרגיל.
- הטריאז' כתב "התיקון ב-dev ולא בגרסת המדווח". זה לא מוכח: dev עדיין בגרסה 0.9.98+99803 (pubspec לא השתנה מאז 6be9c0acd, 2.11), והבנייה -dirty. בנייה של dev מאחרי 23.12 מדווחת בדיוק כך. לכן צריך את ה-hash של ה-dll.
- PR #8480: לא נמדד בתרחיש הזה, ואין לי ראיה שהוא קשור. עדכון הספרייה ברקע (PatchApplier) לא פותח דיאלוג; דיאלוג "שינויים בספרייה" נפתח רק בסוף. #8480 משנה רק בנייה מחדש בפתיחה/סגירה של Route.
