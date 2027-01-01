# lindestroy: הסרת ההריסה הנדחית של חלונות נוספים ב-Linux (בדיקה)

**התוצאה: לא מסירים.** ב-Flutter 3.50.1 הריסה מיידית של חלון נוסף ב-Linux עדיין קורסת. הקוד ב-`lib/core/windowing/multiview/multiview_flag.dart` (`_defersDestroy`, `_destroyAfterFrames`) נשאר כמו שהוא.

## מה נבדק
- TABLE.tsv של prbody/todo0101-fix הציע להסיר את הדחייה, כי flutter#192873 תוקן ב-flutter 71876e6231d (#193268).
- בדקנו שהקומיט הזה נמצא בגרסה שלנו: `git merge-base --is-ancestor 71876e623 ae9b586f34a` (3.50.1). הוא נמצא.
- ‏#8578 (מעבר ל-3.50.4) לא נוגע ב-`multiview_flag.dart`.
- הכנו ענף שמסיר את הדחייה: 10 קבצים, ‎+10/−77. יוצאים `_defersDestroy`, `onRetire`, `isRetiring`, `_destroyAfterFrames`, וגם `ViewWindowNative.hide()` ששלושת המימושים שלו קיימים רק בשביל הדחייה. הענף: `wip/fix-lindestroy` @ 5cd4619a7.
- בדיקה אמיתית, לא בדיקת ווידג'טים: `flutter drive --profile -d linux` על האפליקציה המלאה, במצב נייד, עם Xvfb ו-llvmpipe. המטרה (`test_driver/lindestroy_probe.dart`, רק ב-wip) פותחת 50 פעמים חלון נוסף דרך `WindowOpener.current.openWindow` וסוגרת אותו ב-`entry.controller.close()`. בחלון יש כרטיסיית PDF אמיתית (pdfrx, ‏40 עמודים), ובהרצות התוסף גם כרטיסיית תוסף מותקן (WebView של WPE עם אנימציית canvas). יש שלושה סוגי סגירה שמתחלפים: אחרי שה-PDF מוכן ועוד 1.5 שניות, מיד עם הפריים הראשון, ובאמצע הציור (30 עד 230 מ"ש).

## תוצאות
| בנייה | תוכן החלון | מחזורים שעברו | סוף |
|---|---|---|---|
| ענף (בלי דחייה) | PDF + תוסף | 1 | קריסה במחזור 1 (סגירה עם הפריים הראשון) |
| ענף (בלי דחייה) | PDF בלבד | 1 | קריסה במחזור 1 |
| ענף (בלי דחייה) | PDF בלבד | 1 | קריסה במחזור 1 |
| ענף (בלי דחייה) | PDF בלבד | 1 | קריסה במחזור 1 |
| dev ‏b4e720777 | PDF בלבד | 50 | 50/50, בלי קריסה |
| dev ‏b4e720777 | PDF בלבד | 50 | 50/50, בלי קריסה |
| dev ‏b4e720777 | PDF + תוסף | 3 | קריסה (g_mutex_clear) |
| dev ‏b4e720777 | PDF + תוסף | 21 | קריסה (g_mutex_clear) |

הקריסה בענף, מקובץ core:
```
Program terminated with signal SIGSEGV, Segmentation fault.
#0  g_mutex_lock () libglib-2.0.so.0
#1  ??? libflutter_linux_gtk.so
#2  ??? libflutter_linux_gtk.so
#3  ??? libgtk-3.so.0
#4  gtk_container_propagate_draw () libgtk-3.so.0
...
#19 gtk_main_do_event () libgtk-3.so.0
```
זה ציור של GTK שמגיע לאובייקט של ה-FlView אחרי שנהרס, באותו מצב ש-flutter#192873 תיאר. התיקון במנוע לא מכסה את המסלול הזה.

הקריסה ב-dev עם תוסף קיימת כבר היום ואינה תלויה בהסרה:
```
Unable to find texture 94087996251024   (x10)
g_mutex_clear() called on uninitialised or locked mutex
Program terminated with signal SIGABRT
#5  g_mutex_clear () libglib-2.0.so.0
#6  ??? libflutter_linux_gtk.so
#7  g_object_run_dispose () libgobject-2.0.so.0
```
ההצעה: פריט חדש. חלון נוסף עם תוסף ב-Linux קורס בסגירה גם עם הדחייה. שלושה פריימים לא מספיקים כשטקסטורה חיצונית ממשיכה לייצר פריימים.

## בדיקות יחידה (על הענף שלא נשלח)
- 27 קבצים: כל `test/core/windowing/multiview/` וכל מי שמייבא את הקבצים שנגעו בהם, בהרצה `tool/flutter_test_in_ram.sh -j 1`.
- dev: ‏513 עברו. הענף: 510 עברו, 0 נכשלו. ההפרש הוא 3 בדיקות הדחייה שהוסרו.
- `dart analyze` ו-`dart format` נקיים. merge-tree מול 64 PRs פתוחים: אין התנגשות חדשה. ‏#8707 נוגע ב-`view_window_native.dart` וב-`view_window_opener.dart`, אבל המיזוג נקי.

## הסביבה
Ubuntu 24.04, ‏Flutter 3.50.1, בניית profile, ‏WPE runtime 2.48.7, ‏Xvfb ‎:99 עם openbox, ‏Mesa llvmpipe 25.2.8 (OpenGL 4.5, Impeller). אי אפשר להריץ עם `FLUTTER_LINUX_RENDERER=software`, כי Impeller עוצר: "DlText cannot be drawn to a Skia canvas". בכל חלון נוסף מופיע "Failed to setup compositor shaders, unable to make OpenGL context current", גם ב-dev.

זו בדיקה פנימית, בלי PR (flutter#192873).
<!-- SUITE -->
