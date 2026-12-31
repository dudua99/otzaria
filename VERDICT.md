READY
QA בלתי תלוי של dialog8480b (יחידת perf29, ההמשך של #8480/#8418). לא מצאתי מקרה שבו המצב של המשתמש נעשה גרוע יותר, ולא הוספתי קומיטים.
ענף: perf/dialog-8480b @ 17db455d9 (ללא שינוי). merge-tree מול dev ‏aa70ad07f: נקי.
כותרת ה-PR: מהירות: דיאלוג או תפריט אינם בונים מחדש את כל מסך הקריאה (#8418). זה חלק מה-PR המאוחד של המהירות (הרכז).
נכשל ב-dev: בדיקת הספירה נכשלת ב-dev ‏aa70ad07f ועוברת בענף.
המדידה של המחבר שוחזרה בנפרד (ה-harness מ-fc98739b6, מקומית בלבד): בדיאלוג, rs ירד מ-748 ל-76, ו-fg/bg/out זהים (193/66/196). בתפריט, rs ירד מ-332 ל-28. הודעה קופצת 82 → 82 וטולטיפ 0 → 0, ללא שינוי. אותם מספרים בטקסט ובצורת הדף.
בדיקות: test/tabs, ‏test/navigation/side_panels וכל קובץ שמייבא את reading_screen.dart או את content_covered.dart (82 קבצים, ‏-j 1). בענף 1159/0, וב-dev ‏1158/1 (רק הבדיקה החדשה).
סקירה: לוגיקת המיקוד אחרי דיאלוג זהה, רק עברה ל-_onRouteStatusChanged. היא רצה מ-RouteStatusScope.didChangeDependencies בבנייה הראשונה ובכל שינוי של isCurrent. אין בה setState, והמיקוד נדחה ל-post-frame כמו קודם. context.read רץ מחוץ ל-build של ReadingScreen.
_cachedTabView משמש רק בתוך המסך (שורה 706), ולכן העוגן העליון מכסה כל ספר. אין שימוש ב-Overlay או בתצוגה מחוץ לעץ.
isContentCovered(_routeContext) ו-restoreSelectionAfterPageShow שואלים את אותו Route מ-context שכבר תלוי בו, ולא נוסף אף תלות חדשה. השם RouteStatusAnchor לא מופיע יותר ב-lib, ‏test, ‏integration_test, ‏tool ו-docs.
analyze ו-format על 3 הקבצים: נקי. ui_lint: 0 חדשות.
קונפליקטים: חדש רק מול #7417 שלנו, ב-reading_screen.dart. הפתרון כתוב ב-VERDICT של המחבר: להשאיר את שורות _tabPeek ולמחוק את routeIsCurrent.
Y-PLONI: אין snapshot ואין מצב שנשמר. בכל חלון יש ReadingScreen ו-RouteStatusScope משלו. המחיר יורד: פחות בנייה בכל דיאלוג ובכל תפריט.
בדיקה חזותית: לא נדרשת, אין שינוי במראה. כדאי לבדוק במקומי שהמיקוד חוזר לספר אחרי שסוגרים דיאלוג (Ctrl+F בספר, אחר כך Esc).
