## פיצול קבצים ארוכים (split29f)

רק העברת קוד. אין שינוי בלוגיקה. כל קומיט מעביר קובץ אחד, ואפשר להשאיר כל אחד מהם בחוץ.

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| `lib/find_ref/repository/find_ref_db_isolate.dart` | 1685 | 775 | `alt_toc_flat_match.dart` | 275 | `matchAltTocFlatIndex` ו-`AltTocQualifiedReferences`, ההתאמה של שאילתה לתוכן העניינים השטוח (פונקציות טהורות) |
| | | | `find_ref_db_worker.dart` | 645 | צד ה-worker: ‏`_workerMain`, התור והטיפול בבקשות. קובץ part, כי הפרוטוקול בין שני הצדדים פרטי |
| `lib/semantic_search/engine/keyed_semantic_backend.dart` | 1347 | 969 | `keyed_semantic_host.dart` | 389 | `KeyedSemanticHost` ו-`AppKeyedSemanticHost` |
| `lib/tools/dictionary/repository/dictionary_lookup_repository.dart` | 1244 | 845 | `dictionary_entries.dart` | 403 | מחלקות הערכים של המילונים, ופענוח הפירושים של המילון הארמי |
| `lib/tools/shamor_zachor/screens/book_detail_screen.dart` | 1438 | 1358 | `widgets/section_title_link.dart` | 86 | הווידג'ט של כותרת הלכה שפותחת את הספר |

- שינוי שם אחד: `_SectionTitleLink` נקרא עכשיו `SectionTitleLink`, ונוסף לו `super.key` כנדרש מווידג'ט ציבורי. ‏DESIGN_SYSTEM.md עודכן בהתאם.
- נתיבי הייבוא הישנים ממשיכים לעבוד: כל קובץ מקורי מייצא את מה שיצא ממנו. לא שיניתי אף קורא.
- לא פוצלו:
  - `shamor_zachor_progress_provider.dart` ו-`shamor_zachor_data_provider.dart`: כל אחד מהם הוא ChangeNotifier אחד עם מצב פרטי משותף. בדיקות יורשות מהם ודורסות מתודות, ולכן העברת מתודות ל-extension הייתה משנה את ההתנהגות שלהן.
  - ה-State של מסך הספר בשמור וזכור.

## בדיקות

- `split_check`: אף שורת קוד לא חסרה. ההבדלים היחידים הם שינוי השם ושורות show של import שעברו לקובץ החדש.
- ההפניות לכל שם שהועבר, ב-lib וב-test, זהות במספרן לפני ואחרי.
- `flutter analyze` על כל הפרויקט נקי. `dart format` נקי. `ui_lint --check` לא מצא הפרות חדשות.
- הסוללה המלאה, ב-5 shards לכל צד, על אותם 3,015 קבצים:
  - dev: עברו 39,590, דולגו 191.
  - הענף: עברו 39,590, דולגו 191.
  - בכל צד נכשלה בדיקה אחת רגישה לתזמון, אחרת בכל צד, וכל אחת מהן עוברת בצד השני.
- האפליקציה עצמה (Linux, ‏Xvfb, ספרייה v41) עלתה בלי FLUTTER ERROR. עבדו בה האיתור, שני המילונים, שמור וזכור ומסך הספר, ובו 13 כותרות הלכה שפותחות את הספר.

<!-- SUITE -->
