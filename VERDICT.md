NOT READY
MAINTAINER DECISION: איזו דרך לסגירת כרטיסיות של תוסף מושבת/מוסר (#7883) אחרי סגירת PR #8616 — פירוט האפשרויות ב-BODY.md. לא נכתב קוד.

סיבה: לפי notes/dec31.md (re7883b) — "אם פתרון בטוח צריך החלטה או גדל מעבר ל-PR קטן: לעצור ולכתוב אפשרויות". הענף fix/close-disabled-plugin-tabs-7883-v5 @ 158079f44 כבר מוסיף כ-1,600 שורות ב-lib (35 קבצים) ו-4,200 שורות בדיקות. כל אחד משלושת הממצאים דורש מנגנון נוסף, כלומר PR גדול עוד יותר.
הממצאים אומתו בקוד של 158079f44:
1. openPluginTabsNote קורא ל-PluginUnsavedChangesRegistry.instance.markShownForClosing לפני showWarningDialog. ה-singleton משותף לכל החלונות, הרישום אינו קשור לפעולה, לתוסף או לכרטיסייה מסוימים, וביטול אינו מוחק אותו.
2. ToolTabScreen בונה _buildUnavailable ברגע שהתוסף אינו פעיל, וכך ה-WebView נהרס. גם רענון אחרי הסרה סוגר את הכרטיסייה דרך closeUninstalledPluginTabs (open_tool_tab.dart), בלי שהבדיקה רצה לפני החלפת התוכן.
3. היומן (PluginTabClosures) עם seq, סימני מים של שולחנות (pluginClosureSeq, Expando _snapshotSeqs) ו-withPluginClosureSeq: הסדר תלוי בזמן ההמתנה לתור הכתיבה. לא מצאתי בענף מקום אחד שמבטיח שכרטיסייה שנפתחה אחרי הפעלה מחדש לא תיגזם בכל הסדרים.
מגבלה: את התגובה שסגרה את #8616 לא היה אפשר לקרוא כאן, כי github.com של Otzaria חסום בסשן הזה. עבדתי לפי הסיכום שלה ב-notes/dec31.md.
ענף: לא נוצר (אין שינוי קוד). בדיקות: אין.
המלצה: אפשרות א' (PR קטן, Refs #7883). פירוט ב-BODY.md.
