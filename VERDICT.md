READY
WINDOWS-LOCAL-CHECK: (נשאר מהמחבר) Windows עם לוח מגע, שתי כרטיסיות טקסט, הראשונה בצורת הדף; החלקה איטית בשתי אצבעות לרוחב ~חצי חלון: הדף צמוד לאצבעות ועובר כרטיסייה; החלקה קצרה חוזרת; תזוזה אנכית לא מעבירה כרטיסייה.
ענף: fix/trackpad-tab-swipe-spring-7385 @ 404cc64af (164835fe1 בדיקה, 616d37b5b תיקון, 404cc64af תוספת QA).
כותרת PR: תיקון issue #7385 — החלקת כרטיסיות בלוח מגע: הדף לא נמשך חזרה בין דגימות
Fixes #7385 (נכון: סיבת השורש מוכחת ותוקנה).
סיבת השורש אומתה: jumpTo → goBallistic(0) → PageScrollPhysics קפיץ בין דגימות. התיקון (position.drag + update) נכון, והשחרור מכוסה בכל נתיבי היציאה (settle finally, _onTabsChanged, dispose; ו-onDragCanceled כשהעמדה נהרסת או כש-animateToPage/jumpToPage מחליפים את הפעילות).
מצאתי ותיקנתי רגרסיה קטנה ב-macOS: drag.update קיבל sourceTimeStamp, ולכן BouncingScrollPhysics (ברירת המחדל ב-macOS, מתחת ל-NeverScrollable) הפעילה dragStartDistanceMotionThreshold ובלעה את תחילת התנועה. בבדיקה: 200px אצבעות → 181px דף בענף, 200px ב-dev. התיקון 404cc64af: בלי sourceTimeStamp (שורה אחת) + בדיקת macOS שנכשלת ב-616d37b5b ועוברת. ב-Windows/Linux (Clamping, סף null) אין שינוי.
כשל על הבסיס: הבדיקה של המחבר נכשלת על dev (0.4298 במקום 0.5648, +22 -1).
בדיקות: test/tabs -j 1: ענף@616d37b5b 976/976; ענף ממוזג עם dev f25feaa3b 999/999; dev f25feaa3b 997/997 (ההפרש = 2 בדיקות חדשות). 5 קבצי מייבאים נוספים: 98/98 בענף ממוזג וב-dev.
analyze lib/tabs test/tabs נקי; dart format נקי; ui_lint 0 חדשות.
התנגשויות: merge-tree מול dev f25feaa3b (dev התקדם 106 קומיטים) נקי. אף אחד מ-62 ה-PR refs מ-#7850 עד #8020 לא נוגע ב-tab_swipe_detector.
לא חזרתי על המדידה באפליקציית Linux האמיתית. המדידה של המחבר (0/8 → 8/8) נשארת בתוקף ל-Linux/Windows, כי 404cc64af לא משנה כלום כשהסף null.
אין הגדרה חדשה. אין שינוי חזותי, ולכן אין צורך בצילומים.
