NOT READY
NO CODE CAUSE: המסלול שבחתימה עולה 2–3 מ"ש בלולאה הראשית גם ב-32 סשנים מלאים ותחת מגבלת זיכרון 1GB; התקיעה היא לחץ זיכרון חיצוני (דפדוף של קוד התוכנה), כמו שה-triage כתב. אין תיקון.
- הפריים העליון `_rejectEditDuringProcessQuit+0x0` הוא בדיקת null אחת. `+0x0` = העצירה בהוראה הראשונה של הפונקציה, לפני כל עבודה: מתאים ל-page fault קשה על דף קוד של app.so שהוצא מה-working set (105MB מול 1192MB private, 4GB RAM, עומס 79–90%).
- המסלול בגרסת הדיווח (0.9.98.3+809): _onUninstallPluginRequested -> _endCorrectionSessions -> purgeOwner. החלק הסינכרוני: בדיקת null, removeOwner (עד 32 סשנים, `_end` בלי await), לולאה על `_finalizing`. מחיקת הטיוטות (`_repository.purge`) רצה ב-isolate נפרד (PluginCorrectionDraftRepository.isolate).
- removeOwner / purgeOwner / _end / _settle / _stopTimers זהים בבייטים בין 0.9.98.3+809 ל-dev aa70ad07f (md5 של הגופים), וגם plugin_correction_draft_repository.dart ו-plugin_correction_draft_store.dart. ב-dev ההסרה כבר לא קוראת ל-_endCorrectionSessions (3dc874023, 29.12: purgeOwner עבר ל-PluginInstallerService.finishRemoval), האיפוס עדיין כן.
- מדידה (dev aa70ad07f, Linux, flutter 3.50.1): 32 סשנים x עד 500 שינויים x 2000 תווים (עד תקרת 1MB לסשן), RSS כ-550MB. backend של ייצור (isolate): purge – קטע סינכרוני 2.4–2.8 מ"ש, עצירת לולאה מרבית 3.9–4.2 מ"ש; remove – 2.2–2.5 / 4.3–7.1 מ"ש. אותם מספרים בתוך cgroup זיכרון של 1GB (failcnt 46661 = המגבלה נאכפה). backend ישיר (SQLite על ה-UI, לא קיים בייצור): purge 11 מ"ש, remove 187–198 מ"ש – גבול עליון בלבד.
- אי אפשר היה להריץ את הבדיקה על התג עצמו (דורש flutter ישן יותר: RegularWindowController), ולכן ההשוואה בבייטים של הקוד.
- תקיעות אחרות באותו דוח הן בפריימים טריוויאליים אחרים (22.12: Object.runtimeType שמחכה ל-safepoint) – אותו דפוס של דפדוף.
סקריפט המדידה: wip/fix-hang8547 @ f4cfa007d, test/perf_tmp/purge_stall_8547_test.dart (env SESSIONS EDITS LEN MODE=remove BACKEND=isolate CGROUP=<memcg>). לא לקומיט ב-dev.
המלצה: לסגור את #8547 כחיצוני (מחשב 4GB בלחץ זיכרון), או לאסוף לפי #8547 את צריכת הזיכרון הכללית של 0.9.98 (private 1.2GB) כפריט נפרד אם רוצים.
אין ענף תיקון, אין PR.
