# crashgc: ‏#5982 (+#6420 ומקרה 13.12) ו-#6269 — מי כותב לזיכרון שה-GC של Dart סורק

**תוצאה: אין סיבה מוכחת, אין תיקון.** לא נמצא קוד נייטיב (שלנו או של תלות) שכותב לזיכרון ה-heap של Dart או כותב לזיכרון נייטיב אחרי שחרורו. נמצא הבדל אחד אמיתי בין 0.9.98.x ל-dev (סעיף 2), ושני נתונים שיכריעו (סעיף 5).

## 1. מה צריך לחפש בכלל
שלושת ה-dumps (‏#5982, ‏#6420, מקרה 13.12) הם worker של סימון מקבילי (`ConcurrentMarkTask` ← `DrainMarkingStackWithPauseChecks` ← `VisitPointers`) על ערך רע: מצביע לעמוד heap משוחרר, ערך לא קנוני שנשלף **ממחסנית הסימון**, ו-‎-1. בשום thread אין פריים של app.so או FFI.
- כדי שקוד נייטיב יפגע בעמודי ה-heap של Dart הוא צריך מצביע לתוכם: `TypedData.address` בקריאת leaf, `Dart_TypedDataAcquireData`, או handle של ה-C API.
- **אבל** בלוקי מחסנית הסימון, ה-store buffer וטבלאות ה-handles של ה-VM מוקצים ב-C heap (malloc). לכן גם **כתיבה אחרי free בזיכרון נייטיב רגיל** יכולה לשים זבל במחסנית הסימון (בדיוק הצורה של #6420). חיפשתי את שני הסוגים.

## 2. 0.9.98.3+809 מול dev (bcaafd11b), רכיבים נייטיב (pubspec.lock)
| רכיב | 0.9.98.3 | dev | הערה |
|---|---|---|---|
| מנוע חיפוש | otzaria_search_engine 7.0.1 (Rust tantivy 0.26.2 + **flutter_rust_bridge 2.13.0**) | otzaria_search 0.3.5 (SeforimSearchEngine a4748615c) | ב-0.9.98 ה-Rust שולח ל-Dart מ-threads של tokio דרך `StreamSink` ‏(`Dart_PostCObject`); זה הרכיב היחיד שהחזיק את ה-C API של Dart מחוץ ל-VM. ב-dev: FFI רגיל, `NativeFinalizer`, אפס שימוש ב-`Dart_*` (חיפוש בכל החבילה). ה-threads של tantivy/tokio שב-dump של #5982 הם של הרכיב הזה. |
| super_native_extensions / irondash_message_channel | 0.9.1 / 0.7.0 | 0.10.0-dev.2 / 0.8.0-dev.0 | Rust עם Dart DL API ‏(FinalizableHandle, PostCObject). פעיל רק בלוח/גרירה. קיים בשתיהן. |
| sqlite3 | 3.7.1 | 3.9.4 | |
| pdfrx / pdfrx_engine / pdfium_dart | 2.11.0 / 0.9.0 / 0.4.1 | 3.8.1 / 0.10.9 / 0.4.5 | |
| opentype_shaper | 0.3.1 | 0.3.4 | |
| flutter_inappwebview_windows | @4b3ed7333 | @7db7001ed | |
| מנוע Flutter | 3.47.7 רשמי (Dart 3.13.5) | palmoni5/flutter 3.50.1 native.2 (Dart 3.14.0) | |

## 3. טבלת מועמדים
| מועמד | קוד | נשלל? | למה |
|---|---|---|---|
| קריאות leaf עם `TypedData.address` (מצביע לתוך ה-heap) | כל החבילות ב-package_config (277) + lib/ | **נשלל** | אין אף אחת. ה-leaf היחידים: sqlite3 (רק `Pointer` של malloc), opentype_shaper `_shape` (רק `Pointer`), win32 `memcmp`; sentry מזכיר `Uint8List.address` רק בהערה. |
| `Dart_TypedDataAcquireData` / `Dart_NewExternalTypedData` / handles בקוד C/C++ של plugins | כל התיקיות windows/linux/src של החבילות | **נשלל** | אין אף מופע (חוץ מ-jni/objective_c שלא נטענים ב-Windows). |
| flutter_rust_bridge 2.13.0 (מנוע החיפוש הישן) | otzaria_search_engine 7.0.1, ‏`StreamSink` ב-frb_generated.rs | **לא נשלל ל-0.9.98** | משתמש ב-C API של Dart מ-threads זרים; ה-CHANGELOG של FRB מתעד בעבר double free ב-`Dart_PostCObject` ‏(#2653, תוקן לפני 2.13) ו-segfault ב-DartOpaque ‏(#2259). אין ראיה שזה המקור. **לא קיים ב-dev.** |
| irondash / super_native_extensions | Rust, `FinalizableHandle` | **לא נשלל** | אותו סוג סיכון, אבל רק כשיש פעולת לוח/גרירה. קיים גם ב-dev. |
| דגלי ביטול בזיכרון נייטיב שנכתבים אחרי free | `ZstdCancelFlag` (zstd_patch_decoder.dart:28), `LibraryIndexJob._control` (library_index_job.dart:509), `PdfExportCancellationToken` (pdf_export_cancellation.dart), `ExternalLinkRepository._control` (external_link_repository.dart:615) | **נשלל** | בכל אחד הכתיבה מוגנת: `_activeImportCancel = null` לפני `dispose()` (empty_library_bloc.dart:503, 664), `unsubscribe()` סינכרוני לפני `dispose()` (attached_update_delta_applier.dart:83), `if (!_ended)` (library_index_job.dart:521), lease counting (pdf_export_cancellation.dart:27), `_control = null` לפני free. ה-isolate העובד רק קורא. |
| חוצצים שהנייטיב כותב אליהם | צילום חלון (app_report_native_capture.dart:61, ‏capacity מועבר), zstd (line_content_codec.dart:162-191, zstd_patch_decoder.dart:264), pdfium WriteBlock (pdf_sheet_composer.dart:420, מעתיק לפני החזרה; `NativeCallable` נסגר ב-finally אחרי ש-`FPDF_SaveAsCopy` חזר) | **נשלל** | malloc/arena, העתקה ל-Dart לפני free, הגודל מועבר לנייטיב. |
| SQLite שעובר בין isolates (`leak().address`) | sqlite3_api_io.dart:15, 37 | **נשלל לכתיבה ל-heap** | החיבור בלי callbacks של Dart (מתועד בקוד); שימוש אחרי סגירה היה פוגע ב-heap של SQLite, לא נמצא מסלול כזה. |
| pdfium (pdfrx) | file_access/file_write ב-win32 | **נשלל לכתיבה ל-heap של Dart** | כל החוצצים malloc; Dart מעתיק. |
| באג ב-VM ‏(Dart 3.13.5) | dart-lang/sdk, `git log 3.13.5..3.14.0 -- runtime/vm/heap` | **חלקי** | רק 5 שינויים ב-heap, אף אחד לא בסימון או ב-write barrier (TLAB, היוריסטיקת OOM, `--marker_tasks=0`, MSAN, arm64e). תיקון אחד רלוונטי ל-GC מחוץ לתיקייה: 2b627d3379b "Fix uninitialized TypedDataView.data in object graph copier" (dart-lang/sdk#64417) — נמצא ב-3.14.0 (dev), לא ב-3.13.5/3.13.7. ה-marker של 3.13.5 לא קורא את `data_` (רק ה-scavenger/compactor), לכן קשר ל-#5982 לא סביר. ב-3.13.x stable אין תיקון VM אחרי 3.13.1. |
| היפוך ביט / חומרה | | **לא נשלל** | שלוש כתובות שונות בשלושה מחשבים; ב-#5982 היפוך ביט 19 מסביר את המצביע. |

## 4. ‏#6269 (arm64, `ContainerLayer::PrerollChildren`)
זה לא heap של Dart: זה עץ השכבות של המנוע (C++, raster thread) במנוע הרשמי deb2874. בלי minidump אין מה לבדוק; dev רץ על native.2 גם ב-arm64. לא נבדק מעבר לזה.

## 5. מה יכריע (בלי לנחש)
1. **ספירה לפי גרסה** (אצל המתאם, מהדוחות): האם הגיע דוח מהמשפחה הזו (`MarkingVisitor::VisitPointers` / `DrainMarkingStack` ב-worker של `ConcurrentMarkTask`) מבנייה עם native.2 / ‏0.9.99 ומעלה? אם לא, אחרי מספיק זמן ריצה זה מצביע על הרכיב שהוסר (מנוע החיפוש הישן עם FRB) או על Dart 3.13.5; אם כן, הם נשללים.
2. **ב-minidump הבא:** הכתובת של בלוק ה-MarkingStack שממנו נשלף הערך הרע (רגיסטר/משתנה מקומי ב-`DrainMarkingStackWithPauseChecks`), והאם היא ב-C heap של התהליך (‏HeapAlloc) או באזור שה-VM שמר. ב-C heap + תוכן שאינו נראה כמו מצביעים = כתיבה אחרי free של קוד נייטיב; באזור ה-VM = VM / חומרה.
3. אם (1) מצביע על super_native_extensions (דוחות על dev, עם פעולות לוח לפני הקריסה ב-errors.txt), אז בדיקת page heap ‏(gflags /p /enable otzaria.exe /full) על job של Windows עם הדבקה/גרירה חוזרות.

לא בוצע: שחזור (אין תרחיש), job של Windows (אין מה להריץ בלי מועמד), תיקון.
