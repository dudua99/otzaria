SCOUT DONE
אין ענף ואין שינוי קוד. נמדד על upstream/dev bcaafd11b: בניית profile ללינוקס, Xvfb 1400x900, ספרייה v44, 15 לשוניות ששוחזרו, ועדכון אינדקס אוטומטי כבוי.
מנוחה גלויה, 10 דקות: ‎1.44 שניות CPU (‎0.24% מליבה). מתוכן ‎1.17 שניות הן ציור בתוכנה של 2–3 פריימים, ושניים מהם בדיקת העדכון. בלי הציור: ‎0.045%.
ממוזער, 5 דקות: ‎0.09 שניות (‎0.03%) ואפס פריימים.
ב-btn-idle (24.12) היו ‎2.76 שניות. ה-watcher של המנוע הישן (2 התעוררויות בשנייה) הוסר ב-#8213.
מוני Zone (בנייה מקומית): הטיימר היחיד של Dart שחוזר במנוחה הוא SessionContextSnapshot, כל 3 שניות. השאר: report_queue_flush כל 5 דקות (3 תורים), בדיקת עדכון אחרי 2 ו-5 דקות, וטיימרים חד-פעמיים.
מועמדים שנדחו, עם מספרים, ב-BODY.md וב-TABLE.tsv: SessionContextSnapshot (פחות מ-‎0.01%, אזור דוחות הקריסה), sentry-http (thread פנימי של ה-SDK), ו-tantivy-warm-gc (page warmer של SeforimSearchEngine, מחוץ לאפליקציה).
שחזור: wip/fix-perf29-idle, measure/run_idle.sh <bundle> <out.json> launch:60,idle:600,hidden:300, אחרי build.sh. המונים מתקבלים מ-measure/apply.sh. אסור לבצע commit של קובץ המונים.
