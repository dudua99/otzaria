NOT READY
MAINTAINER DECISION: האם השבתת תוסף צריכה לסגור (גם להסיר הצמדה של) הכרטיסיות שלו, במקום להשאיר כרטיסייה "התוסף ... מושבת" שחוזרת בכל הפעלה. + NEEDS REPORT (אימות): ב-diagnostics של הדיווח a2788f0f — (1) האם בכרטיסיות השמורות יש ToolTab עם toolId=book-home (ו-isPinned); (2) האם מותקן תוסף נוסף מופעל בשם "דף הבית" (מזהה אחר) שמוצמד לסרגל.

מה נבדק (21.12, upstream/dev a1ec75174):
- התוסף האמיתי: github.com/shishkoM/otzaria-book-home. גרסה 0.1.3 של המדווח אינה זמינה מכאן (otzaria.org חסום; ההיסטוריה בגיטהאב מתחילה ב-0.1.5). מניפסט 0.1.5: toolTab (defaultPinned, allowMultipleInstances) + startup.toolbarItems — תפריט "הוסף לכרטיס בדף הבית" בסרגל הקורא (legacy, לא דקלרטיבי), הרשאות navigation.write, reader.toolbar, app.startup_contributions ועוד.
- בדיקה עם המניפסט האמיתי דרך PluginSystemBloc האמיתי + SQLite אמיתי (wip/fix-7883r @ 944020a24, test/plugins/bloc/book_home_disable_real_manifest_test.dart): לפני השבתה — בסרגל הניווט, במשגר הכלים, בדף החדש ובסרגל הקורא (פריט 1). אחרי DisablePluginRequested ואחרי "הפעלה מחדש" (מסד נסגר, בלוק חדש, LoadPlugins): enabled=false ונעדר מכל הארבעה. עובר על dev — לא משוחזר.
- toolTab.defaultPinned משפיע רק על השדה `pinned` בהתקנה, ואין לו קורא בקוד (לא מצמיד לסרגל ולא לכרטיסיות).
- מה שכן נשאר אחרי השבתה וגם אחרי הפעלה מחדש: כרטיסייה של התוסף שהייתה פתוחה/מוצמדת. ToolTab.fromJson (lib/tabs/models/tool_tab.dart:190) משחזר אותה בלי לבדוק אם התוסף פעיל, והיא מציגה "התוסף "דף הבית" מושבת" (tool_tab_screen.dart:291) — אבל הכפתור שלה בפאנל הכרטיסיות (שבתצוגה אנכית נמצא בצד) נשאר עם הסמל והשם. זה תואם "כפתור בצד הדף" + "עדיין שם אחרי הפעלה מחדש". book-home הוא דף בית, ולכן סביר שכרטיסייה שלו מוצמדת.
- חלופה שלא נשללה: תוסף אחר בשם "דף הבית" (ראו #2037) שנשאר מוצמד לסרגל — רק ה-diagnostics יכריע.

אפשרות תיקון (שורה-שתיים, אם המתחזקים יחליטו): ב-togglePluginEnabled (lib/plugins/view/plugin_actions.dart:108) ובמסלול ההשבתה הקבוצתית (tools_management_panel.dart:899), בעת השבתה — RemoveTabs על כל ה-ToolTab עם toolId == pluginId (כמו tab_context_menu.dart:194). או: לא לשחזר ב-TabsBloc כרטיסיות של תוסף מושבת. אין הגדרה חדשה בשתיהן.
אין ענף תיקון ואין PR. ענף הבדיקה: wip/fix-7883r @ 944020a24 (בסיס upstream/dev a1ec75174).
