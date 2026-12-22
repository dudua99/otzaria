NOT READY
ALREADY FIXED: 62b011083c PR #7992 (palmoni5, מוזג 22.12 01:04Z; ה-issue #7981 סגור)
- הקוד: windows/runner/taskbar_concealer.cpp (12cac3618d, ועוד ad17c816dc, 179f19aae6) — מאזין ל-WinEvent של החלונות שלנו ובכל מסך מסמן ב-ITaskbarList2::MarkFullscreenWindow רק את החלון העליון ורק כשהוא מכסה את המסך; כל השאר FALSE. זו בדיוק הסיבה: מאז ריבוי החלונות כל החלונות על אותו thread, וה-shell ייחס לחלון הרגיל את המסך המלא של השכן.
- אימות בקוד בלבד (Linux): window_manager (181407ed) לא קורא ל-MarkFullscreenWindow בכלל; המנוע (HostWindow::SetFullscreen) מסמן רק בכניסה/יציאה — ה-concealer מכסה את שניהם.
- אין ענף ואין שינוי מצדנו. אין צורך בפעולה; אפשר לסמן DONE בתור.
- בדיקה מקומית אופציונלית ב-Windows (בגרסה שכוללת 62b011083c): שני חלונות, F11 באחד, השני מעליו → שורת המשימות נראית; לחיצה על החלון המלא → היא נעלמת.
