NOT READY
KEEP: ההריסה הנדחית ב-Linux עדיין נחוצה ב-Flutter 3.50.1. בלעדיה האפליקציה קורסת בסגירה הראשונה של חלון נוסף מיד עם הפריים הראשון (4 מ-4 הרצות). ב-dev אותו תרחיש עבר 50 מ-50 פעמים, פעמיים.

- flutter 71876e6231d (#193268, התיקון של flutter#192873) אכן נמצא ב-3.50.1 (ae9b586f34a), ובכל זאת לא מספיק. הקריסה בלי הדחייה: SIGSEGV ב-g_mutex_lock מתוך libflutter_linux_gtk.so, בתוך ציור של GTK (gtk_container_propagate_draw), כלומר ציור שמגיע ל-FlView שכבר נהרס.
- לכן לא הסרנו כלום. הענף המוכן (הסרת 77 שורות, כולל ViewWindowNative.hide) שמור ב-wip/fix-lindestroy: 41c191683 (בדיקות), 5cd4619a7 (קוד), 4a88b0f6e (הבדיקה המקומית, לא ל-PR). הוא מבוסס על upstream/dev b4e720777. מותר להשתמש בו רק אחרי ש-Flutter יתקן את הקריסה, ואחרי שהבדיקה תעבור 50 מ-50.
- ‏#8578 (Flutter 3.50.4) לא נוגע ב-multiview_flag.dart. אחרי המיזוג שלו צריך להריץ את הבדיקה שוב.
- ממצא נוסף, קיים כבר ב-dev (לא קשור להסרה): חלון נוסף עם כרטיסיית תוסף (WebView של WPE) קורס בסגירה. זה קרה פעמיים מתוך 2 הרצות, במחזור 3 ובמחזור 21: אחרי כמה "Unable to find texture" מגיע abort ב-"g_mutex_clear() called on uninitialised or locked mutex" מתוך dispose ב-libflutter_linux_gtk.so. כדאי לפתוח לזה פריט חדש: מירוץ בהריסת הווידג'טים, עם טקסטורה חיצונית.
- הסביבה: Ubuntu 24.04, Xvfb עם Mesa llvmpipe (OpenGL, Impeller), בניית profile. כל חלון מדפיס "unable to make OpenGL context current". המעבד הגרפי האמיתי עשוי להתנהג אחרת, אבל ההבדל בין dev לענף עקבי באותה סביבה.
- LINUX-LOCAL-CHECK (לא חובה): במכונת Linux אמיתית, wip/fix-lindestroy @ 4a88b0f6e: flutter build linux --profile -t test_driver/lindestroy_probe.dart, ואז touch build/linux/x64/profile/bundle/portable.marker, ואז tool/lindestroy_probe_wip/run_probe.sh <repo> <log> 0 50. הקריסה בענף צפויה במחזור 1.
- בדיקות יחידה (27 קבצים שקשורים לחלונות): dev 513 עברו. הענף 510 עברו, 0 נכשלו (3 בדיקות הדחייה הוסרו). merge-tree מול 64 PRs פתוחים: אין התנגשות חדשה.
