READY
ניקוי dead32 (המשך של dead31): שני עותקים כפולים אוחדו, ושלושה פרמטרים שכל הקוראים מעבירים באותו ערך הוסרו. אין שינוי בהתנהגות. commit לכל פריט.
ענף: refactor/dead-3112b @ d85ebecaa, על upstream/dev df9820af5. שישה commits, ‏9 קבצים, ‏61 שורות נמחקו ו-32 נוספו. אין PR.
כותרת PR: "ניקוי: פונקציות כפולות ופרמטרים שתמיד מקבלים אותו ערך"
הפריטים וההוכחות נמצאים ב-TABLE.tsv. בקצרה: ‏windowsPublicationPath נשארה ומחליפה את _windowsLogPath ואת _windowsPath. ‏isOfficialSeforimBook כתובה עכשיו פעם אחת. הוסרו הפרמטרים barrierDismissible, ‏safeMode ו-isUserBook.
הוכחה: הגופים זהים תו בתו (MAX_PATH=260 ב-win32 6.4.0). לכל פרמטר בדקתי את כל הקוראים, וכולם פרטיים לקובץ. אין tear-off ואין קריאה מבדיקות.
flutter analyze על כל הפרויקט נקי, וגם dart analyze אחרי כל commit. ‏dart format נקי. ‏ui_lint: 0 חדשות, ‏baseline לא השתנה.
בדיקות קשורות (96 קבצים), ‏-j 1: בענף 2,685/28/6, וב-dev ‏df9820af5 אותו דבר בדיוק, עם אותם 6 שמות. הכשלים: תיקייה מוגנת מכתיבה, כי המכונה רצה כ-root.
קונפליקטים: מול 74 ה-PRs הפתוחים (כולל #8625 ו-#8627 החדשים) אותה קבוצת קונפליקטים כמו ב-dev, ואין חדש. מול refactor/dead-3112 (dead31), ‏split31-a עד split31-d ו-perf/results-3112: נקי. לא נגעתי באף קובץ ש-PR פתוח משנה.
נבדקו ונשארו (מפורט ב-TABLE.tsv): _stripGershayim כפולה (אין מקום משותף קל), ‏maxLength ו-window (אף קורא לא מעביר אותם, אבל הפיכתם לקבוע לא מוחקת שורה), ועותקים בקבצים של PR פתוח.
אין הגדרה חדשה, ‏pubspec.lock לא השתנה, ואין שינוי חזותי.
הערה ל-split31a: ה-PR שלנו #8625 משנה את seforim_repository.dart ומתנגש עם refactor/split31-a. ראו את prbody/split31a-qa: ‏WAIT 8625.
