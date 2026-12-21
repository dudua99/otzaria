READY
ענף: fix/readonly-dialog-arrow-scroll-7878 @ 597ee4b10, מעל upstream/dev a1ec75174, ‏2 קומיטים: בדיקה נכשלת, ואחריה התיקון.
כותרת PR: תיקון issue #7878 — חיצים, PageUp/PageDown ו-Home/End גוללים דיאלוג לקריאה בלבד
שורש: ביומן השינויים ובחלון העדכון המיקוד על הכפתורים או על הנתיב. החיצים הולכים לניווט מיקוד, ו-ScrollAction לא מוצא את הגוף. זו לא נסיגה.
תיקון: מקום משותף אחד, DialogBodyKeyboardScroll (keyboard_dialog_navigation.dart), דרך AppDialogFrame/AppDialog.scrollBodyWithKeys. מופעל רק בשני הדיאלוגים.
בדיקות: 3 בדיקות חדשות. 2 נכשלות על dev ועוברות בענף. הבדיקות הקשורות: ענף 2972/0 נכשלו/2 דולגו, בסיס 2970/2 נכשלו (החדשות)/2 דולגו.
analyze, format ו-ui_lint נקיים. pubspec.lock לא נגעו בו.
קונפליקטים: 32 PRs פתוחים. #3036 נוגע ב-system_settings_tab.dart ו-#7623 ב-app_dialogs.dart. ‏merge-tree נקי מול שניהם.
שינוי התנהגות אחד לידיעה: ביומן השינויים Enter סוגר עכשיו את היומן (קודם לא עשה כלום, כי לא היה רכיב ממוקד). זה לפי החוזה הקיים של DialogKeyboardNavigator. Escape וחיצים לצדדים ללא שינוי.
Refs #7878 (לא Fixes): הכלל הכללי "חיצים גוללים בכל חלון" נשאר להחלטת המתחזקים, וכתוב כך ב-BODY.
אין הגדרה חדשה. אין שינוי חזותי, ולכן אין צילומים.
בדיקה ידנית מומלצת ב-Windows: הגדרות ← מערכת ← "יומן שינויים" ← חץ למטה, PageDown ו-End.
