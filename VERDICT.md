READY
flaky0101: בדיקה אחת תוקנה. ענף tests/flaky-0101 @ 7f9252b2d על upstream/dev 1eb40eb62, שני commits, בבדיקות בלבד.
כותרת PR: בדיקות: העדכון בבדיקת "an update while the first build runs" מגיע אחרי שהבנייה באמת רצה. ‏Refs #5216.
‼ מקור הנתונים שביקשו לא נגיש: ה-runs של Otzaria/otzaria וההערות של הבוט ב-#5216 חסומים (API ו-web ‏403, ו-add_repo נדחה כי יש כבר repo בשם otzaria). notes/in/5216.md עוצר ב-13.12.
במקומו: 29 ריצות Flutter Tests בפורק מ-25.12 (2 כשלים = הבעיה הידועה של daf_selection_actions_test, אין ניסיון שני), ו-891 תוצאות prbody מאז 25.12.
מה נמצא שם:
1. library_index_life_test "an update while the first build runs is built too": תוקן כאן. הבדיקה לא חיכתה שהבנייה תפתח את המנוע, ו-library.update החזיק את המסד לפני הפתיחה. הוכחה: כתיבה של שנייה: ב-dev נכשלת 4/4, עם ההמתנה עוברת 3/3. בעומס: ב-dev ‏1/24 נכשלו, בענף 0/32.
2. library_release_network_message וקבצי הנעילה ב-/tmp: כבר בענף wip/tests-0101 (tests0101, READY+QA). לא נגעתי.
3. plugin_disable_other_window_test: כבר תוקן ב-close7883f.
מרוץ אמיתי באפליקציה, לא תוקן: ריצת אינדוקס שמגיעה לפתיחת המנוע בזמן עדכון ספרייה נגמרת ב-IndexingError "seforim.db is held for an external write" ולא בביטול. עדכון ספרייה לא משהה אינדוקס.
commit שני: שורת cover במקום pairs ב-daf_selection_actions_test (dev לא מתקמפל). להשמיט אם #8584/#8690 ימוזגו.
בדיקות: הקובץ -j 1: ענף ‎+44 -2, dev ‎+44 -2, אותם שני כשלים של root. analyze ו-format נקיים.
merge-tree נקי מול dev, ‏perf/round-0101, ‏refactor/round-0101, ‏refactor/split-round-0101. את רשימת ה-PRs הפתוחים ב-upstream לא יכולתי לקרוא.
אין שינוי חזותי.
כדי להשלים את המשימה כמו שביקשו, צריך סשן שיש לו גישה ל-Otzaria/otzaria (runs עם run_attempt 2 והערות #5216 מ-25.12), או dump שלהם ל-notes.
