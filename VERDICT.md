NOT READY
KEEP: גם ב-Flutter 3.50.4 ההסרה של ההריסה הנדחית ב-Linux קורסת: 2 מ-2 הרצות, במחזור 2 (סגירה עם הפריים הראשון), SIGSEGV ב-g_mutex_lock מתוך libflutter_linux_gtk.so בתוך gtk_container_propagate_draw, כמו ב-3.50.1.

- הענף: wip/fix-lindestroy2 @ 716e0821d = wip/fix-lindestroy אחרי rebase נקי על upstream/dev 8bd2d6a12 (3 קומיטים: בדיקות, הסרה, בדיקת ה-probe המקומית). לא לפתוח PR.
- ההרצה: flutter build linux --profile -t test_driver/lindestroy_probe.dart, ואז tool/lindestroy_probe_wip/run_probe.sh <repo> <log> 0 50 (PDF בלבד, בלי תוסף). Xvfb ‎:99 + openbox, Mesa llvmpipe 25.2.8, Ubuntu 24.04.
- לא נבדקה שוב כרטיסיית התוסף (לפי ההוראה אינה חלק מהבדיקה).
