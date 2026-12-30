READY
ענף fix/regex-main-isolate-8514 @ 8d9ef12f5 (3 קומיטים על upstream/dev bcaafd11b: בדיקה שנכשלת, תיקון, העברת הבדיקה לקובץ משלה).
כותרת ה-PR: תיקון issue #8514 — רענון אירועי תוסף בלוח: טעינה אחת בכל רגע
הסיבה: כל פרסום calendar.event של תוסף מפעיל רענון מלא שמפענח את כל הרשומות ב-isolate הראשי, בלי לאחד בקשות. N פרסומים = N×N פענוחים; DateTime.tryParse (RegExp) הוא כ-45% מהעלות.
הקישור לדוח: ה-commit של הבנייה 4c3b02908cee נמצא, ובנייה מחדש של ה-AOT ממנו נותנת התאמה יחידה לשני מרווחי כתובות חזרה: PluginCalendarAdapter._load → _fromPluginPayload → DateTime.tryParse → DateTime.parse → RegExp.firstMatch. ראיה חזקה ולא הוכחה (אין סמלי CI), ולכן ב-BODY כתוב Refs #8514. פקודת אימות ב-DECODE.md.
בדיקות: הבדיקה החדשה נכשלת ב-dev (90,000 פענוחים ל-300 בקשות) ועוברת בענף (≤600). 92 קבצים קשורים (+ החדש בענף), -j 1: ענף 2154/12 דילוג/1 נכשל, dev 2153/12/1. הכשל זהה בשניהם (הרצה כ-root).
analyze/format/ui_lint: נקי, ה-baseline לא השתנה.
קונפליקטים: חדש רק מול #8346 (פיצול קבצים, yom-chadash), ב-test/tools/calendar/bloc/calendar_cubit_test.dart. פתרון: לקחת את הגרסה של #8346 ולהחיל את 8 השורות של "final deleting = cubit.deleteEvent(..." על calendar_cubit_state_cases.dart:351 (הבדיקה "טעינה ורענון שהתחילו לפני מחיקה..."). מול שאר 82 ה-PR הפתוחים אין קונפליקט חדש.
אין שינוי חזותי.
קבצים נוספים כאן: DECODE.md (שיטת הפענוח), LEDGER.tsv (867 ביטויים, מדידות), FLAGGED.tsv (ניתוח ידני של השורות שסומנו).
