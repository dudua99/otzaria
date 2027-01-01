# lindestroy2: ההריסה הנדחית של חלון נוסף ב-Linux עדיין נחוצה ב-Flutter 3.50.4

**התוצאה: לא מסירים.** הקוד ב-`lib/core/windowing/multiview/multiview_flag.dart` נשאר.

## מה נבדק
- `wip/fix-lindestroy` (הסרת הדחייה, 77 שורות) עבר rebase נקי על upstream/dev ‏8bd2d6a12 (Flutter 3.50.4). נשמר ב-`wip/fix-lindestroy2` @ 716e0821d.
- Flutter 3.50.4 (engine 6aa67838bb), בניית profile, `flutter drive` על האפליקציה המלאה, 50 מחזורי פתיחה וסגירה של חלון נוסף עם כרטיסיית PDF אמיתית (בלי תוסף).

## תוצאות
| הרצה | מחזורים שעברו | סוף |
|---|---|---|
| 1 | 1 | קריסה במחזור 2 (סגירה עם הפריים הראשון) |
| 2 | 1 | קריסה במחזור 2 (סגירה עם הפריים הראשון) |

```
Program terminated with signal SIGSEGV, Segmentation fault.
#0  g_mutex_lock () libglib-2.0.so.0
#1  ??? libflutter_linux_gtk.so
#2  ??? libflutter_linux_gtk.so
#3  ??? libgtk-3.so.0
#4  gtk_container_propagate_draw () libgtk-3.so.0
```
אותה קריסה כמו ב-3.50.1 (prbody/lindestroy-fix).

## הסביבה
Ubuntu 24.04, Xvfb ‎:99 עם openbox, Mesa llvmpipe 25.2.8 (OpenGL 4.5, Impeller), WPE runtime 2.48.7.

זו בדיקה פנימית, בלי PR.
<!-- SUITE -->
