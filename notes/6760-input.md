# #6760 Plugin SDK: הוספת אפשרות חזרה לקורא התוסף בלשונית בודדת (usePlugin / reader: 'plugin')
filed: 2026-12-06 by Lev-Good | labels:  | milestone: 0.9.99
(collected locally 6.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only; screenshots: do NOT open images)

שלום לצוות אוצריא,

בפיתוח תוסף קורא טקסט מבוסס DEFAULT_TEXT_READER ("סימניה ללימוד"), ראיתי שב-PluginTextReaderRegistry קיימת מתודה useNative(tab) (דרך reader.openBook עם reader: 'native') שמאפשרת להעביר לשונית ספר בודדת חזרה לקורא המובנה, אך אין דרך מקבילה להעביר לשונית בודדת חזרה לקורא התוסף בלי לקרוא מחדש ל-reader.setDefaultTextReader({ enabled: true }) שמשפיע על כל הלשוניות.

הצעה: להוסיף תמיכה ב-reader: 'plugin' (או 'default') ב-reader.openBook ומתודה תואמת usePlugin(tab) שמסירה את הלשונית מ-_nativeTabs, כך שמשתמש יוכל לעבור הלוך ושוב בין הקורא הרגיל לקורא התוסף בתוך אותה לשונית ספר בודדת.
