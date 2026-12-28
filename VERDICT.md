READY
QA בלתי תלוי (00-B) לענף fix/plugin-open-book-empty-text-8390 @ 304fbf910 (ללא קומיטי QA; ראש הענף לא השתנה).
כותרת PR: תיקון issue #8390 — תוסף מקבל טקסט ריק משורה שלא נטענה בספר פתוח. Fixes #8390.
כשל ב-dev: הבדיקה החדשה הועתקה ל-worktree של upstream/dev 68c5cad04: Expected 'שורה ב', Actual ''. בענף 3/3 עוברות.
המסלול הנכון: הרצתי את הבדיקה כשהספר הוסר מהספרייה (books = []), ועדיין 3/3 עוברות, כלומר הטקסט מגיע מהכרטיסייה הפתוחה דרך הקריאה החדשה ולא מנפילה למסלול המסד.
סיבת שורש נבדקה: _loadPluginTextSection לקח את state.content[sectionIndex] בלי לבדוק את isContentLineLoaded; שורה לא טעונה נשמרת כ-'' (טעינה בטווחים, שחרור מאז 55fbd0aa5).
קוד: endLine של getBookContentRange כולל (כמו בקריאות של TextBookBloc עצמו), לכן startLine=endLine=sectionIndex מחזיר שורה אחת. ה-spans של שמות הקודש ב-state הם של כל הספר, לכן injectDivineNameMarkers נכון גם לשורה שלא נטענה. state.book נשמר, כך שמהדורה חלופית נקראת נכון.
שאר נקודות הקריאה של state.content בגשר (בחירה) מתייחסות לשורות שמוצגות על המסך ולכן טעונות; getBookContent קורא את הספר כולו מהמסד ולא נפגע.
עלות: רק קריאת תוסף לשורה לא טעונה עושה קריאה אחת מהמסד; אין שינוי למשתמשים אחרים.
בדיקות: test/plugins/bridge, flutter test -j 1: בענף 1131 עברו/1 דולג/1 נכשל; ב-dev (עם הקובץ החדש) 1130/1/2. הכישלון המשותף הוא "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים", שנכשל גם ב-dev כי הקונטיינר רץ כ-root.
שאר test/plugins (בלי bridge): 4115 עברו/16 דולגו/0 נכשלו, גם בענף וגם ב-dev.
dart analyze ו-dart format על שני הקבצים נקיים; tool/ui_lint_cli.dart יוצא ב-0, baseline לא השתנה.
התנגשויות: merge-tree מול upstream/dev נקי. מול 12 PRים שנוגעים ב-plugin_bridge_adapter.dart (מבין ה-PRים מ-7800 והלאה שעוד לא בתוך dev): אין התנגשות חדשה. 7919, 8072 ו-8213 מתנגשים כבר עם dev עצמו.
פתוח: קוד התוסף com.user.otzaria-notebooks לא זמין, ולכן לא אומת שהוא קורא ל-getSectionTextMap או ל-findTextOccurrences (כפי שהמחבר כתב). זו הקריאה היחידה שמצאתי שמחזירה ריק רק כשהספר פתוח, ולכן Fixes סביר.
אין שינוי חזותי, ולא צריך בדיקה חזותית מקומית.
