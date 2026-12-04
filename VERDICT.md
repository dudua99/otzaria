READY
QA בלתי תלוי ל-#6658 (קורא טקסט של תוסף: reader.reportTextReaderLocation גונב את המקלדת מה-WebView).
ענף: fix/plugin-reader-focus-6658, ראש d99e78a5ae7534c11c5869333db33fc3b4c136c2 (על upstream/dev a61eb1476). לא נדרשו קומיטים נוספים.
כותרת PR: תיקון issue #6658 — דיווח מיקום מקורא טקסט של תוסף לא גונב את המקלדת מה-WebView
Closes #6658. ה-issue פתוח, אין תגובות, ואין PR פתוח אחר שמטפל בו.
הוכחת כישלון על הבסיס: הבדיקה החדשה הועתקה ל-upstream/dev ונכשלה (נשלח ViewFocusEvent focused). בענף היא עוברת.
הבדיקה עוברת דרך הקוד האמיתי: היא עושה בדיוק מה שהמטפל ב-plugin_bridge_adapter.dart:3425 עושה (reportExternalLine + currentTitle). SaveTabs רק שומר ולא פולט state.
שורש: אומת. 9576bfe12 הטמיע את קורא התוסף בתוך TextBookViewerBloc בלי להחריג אותו מה-requestFocus שאחרי כל build (c5fa71e90).
התיקון: שורת דילוג אחת (usesPlugin), במקום הנכון, לפני הבקשה. זה תואם את paneShowsPlugin שכבר קיים ב-reading_screen. אין אפשרות קצרה יותר.
רגרסיות: הקורא הרגיל לא השתנה. צורת הדף וספר מוגן לא מושפעים, כי usesPlugin מחזיר עבורם false. קיצורי האפליקציה במצב תוסף עוברים דרך PluginHostShortcuts ולא דרך ה-Focus של המסך. PluginWebViewFocusRestorer לא תלוי ב-node הזה.
בדיקות: 572 קבצים (test/text_book/view, test/plugins, test/tabs וכל מי שמייבא את הקבצים). ענף 8238/18 דולגו/1 נכשלה, ועוד הבדיקה החדשה עוברת. בסיס 8238/18/1. הכישלון זהה בשניהם (plugin_bridge_adapter_test, הרשאות קבצים, ריצה כ-root).
analyze ו-format נקיים. פלט ui_lint זהה לבסיס.
קונפליקטים: merge-tree נקי מול upstream/dev. 85 PRs פתוחים: אין קונפליקט חדש באף אחד מהם.
הגדרה חדשה: אין.
BODY: עודכנו מספרי הבדיקות. גם תוקן הניסוח על PluginTabPage: המקלדת עוברת ל-WebView בקליק, ו-requestKeyboardFocus משמש רק לשחזור כשהחלון חוזר לחזית.
שינוי ויזואלי: אין, ולכן אין צילומים.
בדיקה ידנית מומלצת ב-Windows עם תוסף קורא ברירת מחדל: (1) Ctrl+חץ כמה פעמים ברצף, בלי קליק. (2) פתיחת ספר בקורא התוסף והקלדה מיד, כדי לוודא שהמקלדת לא נשארת במקום אחר.
סביבה: upstream דורש עכשיו Flutter 3.50.1 (לא 3.47.9 כמו ב-FIX/QA.md), והבדיקות רצו עליו. ב-Linux צריך גם libgtk-3-dev בשביל super_native_extensions.
