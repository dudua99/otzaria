NOT READY
כבר תוקן ב-upstream/dev — כפולה של #5146.
הבקשה: כשכמה כרטיסיות של "שבת" פתוחות, מספר הדף יוצג בכותרת הכרטיסיה ולא רק בריחוף.
קומיט 3616c60dc (15.11.2026, Closes #5146): LiveTabTitleBuilder מקבל showLocationInTitle,
והפס העליון (custom_title_bar.dart:691,734 — tabsWithTwinTitle) והעמודה הצדדית מציגים את המיקום
בכותרת לכל כרטיסיה ששם הספר שלה חוזר בכרטיסיה אחרת. קיימות בדיקות ב-test/navigation/custom_title_bar_test.dart
וב-reading_tabs_side_panel_test.dart. שיפור נוסף: 0df5bb19e (17.11).
המדווח על 0.9.98+99803; התגית המשוחררת האחרונה 0.9.98.3+809 (2.11.2026) אינה מכילה את 3616c60dc
(git merge-base --is-ancestor → לא), לכן אצלו זה עדיין לא קיים.
גם palmoni5 הגיב ב-issue: "כמדומה שסודר לגרסה הבאה". אפשר לסגור את #6413 ככפולה של #5146.
לא נוצר ענף עבודה ולא נדחף קוד.
