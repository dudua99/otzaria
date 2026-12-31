READY
ענף refactor/split34 @ 9cc309d042 (בסיס dev ‏7c7efc06c), שני commits של העברה בלבד, אחד לכל קובץ חדש. הקוד הועבר בלי שינוי חוץ מהשינויים שבסעיף "שינויי שם".
- attached_libraries_panel.dart ‏823 → 557, וקובץ חדש attached_library_tile.dart ‏277 (30629072eb)
- google_calendar_repository.dart ‏867 → 732, וקובץ חדש google_calendar_events_merger.dart ‏137 (9cc309d042)
לא פוצלו (TABLE.tsv): developer_diagnostics (_round1 משותף), error_reports_panel (rep8645 עובד עליו), plugin_webview_host (mixin אחד). שאר הקבצים מעל 800 שורות בלי PR פתוח הם נושא אחד, קרוב ל-800. אחרי split29–33 כמעט לא נשאר מה לפצל בלי לגעת ב-PR פתוח או ב-baseline.json.
שינויי שם (פרטיים → ציבוריים, נשארים בתיקייה): _AttachedLibraryTile → AttachedLibraryTile (+super.key, כפי ש-use_key_in_widget_constructors דורש); _GoogleEventsMerger → GoogleEventsMerger; _GoogleEventMapper → GoogleEventMapper.
הוכחות:
1. split_check.py: 9 שורות MISSING ו-10 ADDED. כולן שינויי השם שלמעלה, ועוד super.key. ‏top-level names: ‏12 → 12.
2. ספירת הפניות ב-lib+test: ‏3→3, ‏4→4, ‏2→2. ב-app_info_dialog.dart יש מחלקה פרטית אחרת בשם _AttachedLibraryTile; היא לא שונתה ואין התנגשות.
3. flutter analyze על כל הפרויקט נקי; dart format נקי; ui_lint בלי הפרות חדשות. baseline.json, docs ו-workflows לא השתנו.
4. flutter test מלא, ‏-j 2: ריצת הענף נתקעה אחרי ש-OOM הרג worker (2,271 מתוך 3,101 קבצים), ולכן 830 הקבצים שנשארו רצו שוב בנפרד. עד סוף זמן הריצה הושוו 2,300 קבצים שרצו בשני הצדדים: 20 כשלונות בענף ו-20 ב-dev, אותן בדיקות בדיוק. כולן בדיקות הרשאה שנכשלות כשהבדיקות רצות כ-root (כמו ב-split33). ‏89 קבצי הבדיקות הקשורים (attached_libraries, ‏tools/calendar) עוברים בשניהם. ‏‼ כ-800 קבצים לא הגיעו לריצה בשני הצדדים: ה-QA צריך להשלים את הוכחה 4.
5. Xvfb: בנייה אמיתית ל-Linux (flutter test -d linux, בדיקה זמנית שלא נדחפה). האפליקציה עלתה, הגדרות → ספרייה הציג את AttachedLibrariesPanel, לשונית "כלים" נפתחה, ובזמן הריצה לא היה אף FLUTTER ERROR. אחרי סוף הבדיקה הופיעה השגיאה של IndexingBloc ("Cannot add new events after calling close"), שגם split33 ראה ב-dev.
6. אין import חדש במסלול של main.dart (הקבצים החדשים מיובאים רק מהקבצים שמהם יצאו).
קונפליקטים: merge-tree מול dev נקי; מול 85 ה-PRs הפתוחים אין קונפליקט חדש, ואף אחד מהם לא נוגע בקבצים האלה.
