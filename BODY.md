## rebase של PR #8144 ו-PR #7417 על dev

ה-CI של dev צריך את `.github/actions/seforim-engine-from-source`. הענפים של שני ה-PR נוצרו לפניו (בסיס 4ba95a19d, 23.12), ולכן הם נכשלים.

| PR | ראש ישן | עותק על dev ‏7c7efc06c | קונפליקט ב-rebase | diff של ה-PR |
|---|---|---|---|---|
| #8144 | 8ac5fcf7a | wip/rebase-8144 @ 3f217aee9 | אין | זהה. בקומיט 2 השתנה רק ההקשר (`_preserveReaderItems = false;` של dev ב-`didUpdateWidget`) |
| #7417 | 4111d70c5 | wip/rebase-7417 @ 16ed11c82 | אין | זהה |

## בדיקות
- `flutter analyze` (כל הפרויקט): בשני הענפים וב-dev אין ממצאים.
- `dart format`: אין שינויים. ui_lint: אין הפרות חדשות.
- הבדיקות הקשורות (`flutter test -j 1`):
  - 8144: ‏1911 עוברות. שני כשלים, ושניהם קבצי עזר בלי main.
  - 7417: ‏2780 עוברות, 1 מדולגת. 5 כשלים: ארבעה קבצי עזר, ועוד בדיקת הרשאות שנכשלת כשרצים כ-root.
  - dev: אותם כשלים בדיוק (‏4461 עוברות, 1 מדולגת, 7 כשלים).
- קונפליקטים שאין מול dev:
  - #7417 × #8599 (`lib/tabs/reading_screen.dart`). הפתרון נמצא ב-`resolve-8599-x-7417.diff` שב-prbody/union32-fix.
  - #8144 × #8391 / #8606 (`splited_view_screen.dart`). אותו קונפליקט היה כבר לפני ה-rebase.
<!-- SUITE -->
