READY
QA בלתי תלוי של prbody/7715r2-fix (סבב 2 של #7715, מחליף את #7748). לא נדרשו commits חדשים.
ענף: fix/close-emptied-window-7715-r2 @ bb425e9ea1f7d9fd36ae0959cf8be97e488b4a67 (ללא שינוי).
כותרת ה-PR: תיקון issue #7715 — סגירת חלון שהתרוקן מותנית בחלון וב-TabsBloc המקוריים. ‏Refs #7715 (issue פתוח; אין PR פתוח אחר עליו).
הוכחת כשל: קובץ הבדיקות החדש הועתק לראש הישן אחרי מיזוג dev (9fe0b8a69), רק חתימת ה-closeHandler המזויף הותאמה ל-() — 3 נכשלות בדיוק כמו בסקירה: closeRequests 1 במקום 0; destroyed true במקום false (פעמיים). בענף: 5/5 עוברות.
שתי הרגרסיות של Y-PLONI מכוסות: (1) AddTab ממתין ב-withCompanion → אין בקשת סגירה, הסשן נשמר, אין "אין משבצת"; (2) קליטה ב-sendTabToWindow בזמן המתנה לאישור → החלון לא נהרס. אין timeout, אין השהיה, התנאי נבדק אחרי כל await בזרימת הסגירה ועד endSession.
סקירת קוד: hasPendingOpens נשען על התורים _pendingOpenTabs/_pendingAddTabs שמתרוקנים ב-finally — אמין. סגירה רגילה (X/Alt+F4) בלי onlyIf — ללא שינוי התנהגות. bloc שהוחלף (עץ חדש) → isClosed → ביטול.
מגבלה ידועה (לא רגרסיה): אם פתיחה ממתינה נכשלת, החלון נשאר ריק ופתוח — כמו ב-dev, שבו חלון שהתרוקן אף פעם לא נסגר.
תיקון ניסוח ב-BODY: בין endSession ל-destroy יש await של rememberClosed; הקליטה חסומה שם ע"י isClosing (המשפט "בלי המתנה ביניהן" תוקן). מספר ה-PR הפתוחים עודכן ל-66.
בדיקות (flutter 3.50.1, -j 1, test/core/windowing test/navigation test/tabs): ענף 2193 עברו / 2 דולגו / 1 נכשלה; base upstream/dev 1ac6201a7: ‏2181 / 2 / 1. הכשל זהה בשניהם (navigation_repository_test "מסד שאינו קריא" — ריצה כ-root).
dart analyze על 11 הקבצים: No issues. ‏dart format --set-exit-if-changed: 0 changed. ‏ui_lint --check: 0 חדשות.
קונפליקטים: merge-tree מול upstream/dev נקי; מול 66 ה-PR הפתוחים (כולל #7417, #7074) — אין קונפליקט חדש לעומת dev.
אין הגדרה חדשה. אין שינוי חזותי בסבב הזה.
מומלץ: WINDOWS-LOCAL-RECHECK כפי שכתוב ב-VERDICT של המפיק (גרירת כרטיסייה יחידה מחלון משני לראשי / העבר לחלון קיים / חדש / שחרור על שולחן העבודה).
