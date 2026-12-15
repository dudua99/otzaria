NOT READY
NEEDS REPORT: דוח AppHang חדש מבנייה שכוללת את #5632 ואת #5779 (0.9.99 ואילך), עם אותה ערימה (PipelineOwner.flushSemantics / _RenderObjectSemantics). בדוח צריך לבדוק: accessibility.semanticsEnabled, המסך ומספר הלשוניות מיומן הנייטיב, מצב חלוניות הניווט והמפרשים, ואת כל דגימות בלוק התקיעה. בלי דוח כזה אין תת-עץ למדוד.
- RECHECK 15.12: ה-issue פתוח, ו-palmoni5 הוציא אותו מ-0.9.99. Y-PLONI כתב ב-11.12: "טופל חלקית (#5632, #5779) ... התקיעה עצמה לא שוחזרה, ולכן ה־issue נשאר פתוח".
- אימתתי ב-upstream/dev 1b20b6096 ששני התיקונים קיימים:
  - ExcludeSemantics על חלונית סגורה (adaptive_side_pane.dart:162).
  - semanticsEnabled בצילום ההקשר (session_context_snapshot.dart:131).
- בערימה אין קוד שלנו. לא נכתב קוד ולא נוצר ענף.
- אין הגדרה חדשה ואין שינוי חזותי.
