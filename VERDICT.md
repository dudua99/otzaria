NOT READY
NEEDS REPORT: לא משוחזר על upstream/dev ba5afee60 (וגם הקוד בתג 0.9.98.3+809 זהה בנקודות האלה). צריך מהמדווח/מהדיווח: (1) צילום מסך של מה ש"נשאר" אחרי ההשבתה — כפתור בסרגל הניווט, כרטיסייה מוצמדת בפאנל הכרטיסיות, כפתור "+" של דף חדש, פריט בסרגל הכלים/תפריט ההקשר; (2) האם הפעיל מחדש את התוכנה אחרי ההשבתה; (3) מניפסט התוסף book-home 0.1.3 (otzaria.org חסום מהענן) — אילו תרומות יש לו.

מה נבדק בפועל (בדיקה דרך PluginSystemBloc האמיתי + מסד SQLite אמיתי, קובץ test/plugins/bloc/plugin_system_bloc_disable_everywhere_test.dart, ענף wip/fix-7883 @ 78dff2114):
- תוסף עם דף כלי, מוצמד לסרגל הניווט, בעל "דף חדש" (navigation.write + new-tab), ותרומות startup (toolbarItems + contextMenuItems עם הרשאות).
- לפני השבתה: מופיע בסרגל (pluginsPinnedToNavRail), במשגר הכלים (buildToolCatalog), בכפתור הדף החדש, בסרגל הכלים ובתפריט ההקשר.
- אחרי DisablePluginRequested: נעלם מכל החמישה. אחרי "הפעלה מחדש" (סגירת המסד + בלוק חדש + LoadPlugins): enabled=false ונעדר מכל החמישה. הבדיקה עוברת על dev (1/1).
- קוד: pluginsPinnedToNavRail מסנן enabled מאז 2df41a0be (מאי 2026); readNewTabPageOwner ב-SQL דורש p.enabled = 1; startup contributions, declarative host, text reader, background host — כולם מסננים enabled.
- נשאר במכוון: כרטיסייה פתוחה/מוצמדת של התוסף נשארת אחרי השבתה ומציגה "התוסף ... מושבת" עם כפתור "סגור כרטיסייה" (tool_tab_screen.dart, ToolUnavailableReason.pluginDisabled) — עיצוב קיים. אם זה מה שהמדווח מתאר ("כשהוא מוצמד הוא עדיין נראה בצד"), זו החלטת מתחזקים: MAINTAINER DECISION: האם השבתת תוסף צריכה לסגור את הכרטיסיות (כולל מוצמדות) שלו במקום להציג הודעת "מושבת".

אין ענף תיקון ואין PR. הבדיקה בענף wip יכולה להיכנס כבדיקה קבועה אם יתגלה תיקון.
