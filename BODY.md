# todo0101 — עקיפות שמחכות לתיקון ב-Flutter או בחבילות (סקאוט, בלי קוד)

נבדק על upstream/dev `ce32edec4` (Flutter 3.50.1, לפי ה-workflows). `git grep` על
`TODO`, `flutter#`, `flutter/flutter`, `להסיר כש`, `dependency_overrides` ופורקים ב-pubspec.yaml.
לא הוסר שום דבר. הטבלה המלאה (37 שורות): `TABLE.tsv`.

## איך נבדק (דפי issues ו-api.github.com חסומים כאן)
- Flutter: שכפול treeless של flutter/flutter (master עד 2026-12-31). לכל מספר: `git log --all --grep=<N>`,
  ואם יש קומיט מתקן — `merge-base --is-ancestor` מול התגים 3.50.1, 3.50.4, 3.52.0-0.2.pre.
  "אין קומיט שמזכיר" = לא תוקן ב-flutter/flutter (או נסגר בלי קומיט).
- חבילות: שכפול treeless של כל upstream, הבאת `refs/pull/<N>/head` ובדיקה אם הראש בענף הראשי,
  וחיפוש `(#N)` / `Merge pull request #N`. גרסאות ותאריכים מ-pub.dev API, ותגי שחרור ב-upstream.
  לכל פורק: כמה קומיטים שלנו אינם ב-upstream (`rev-list --count upstream..pin`).
  מצב PR לא ממוזג (פתוח או נסגר) לא נראה מכאן.

## אפשר להסיר (כל אחד שורה נפרדת, עם בדיקה)
1. **pdfrx override** (pubspec.yaml:229–235): espresso3389/pdfrx#939 מוזג (9d5dbaf, 2026-12-25) ושוחרר
   ב-pdfrx 3.9.0 (היום 3.10.0). הקומיט היחיד בפין שלנו b6f533077 הוא אותו תיקון (ב-upstream הקוד עבר
   ל-pdf_viewer_image_cache.dart / pdf_viewer_rendering.dart), וקובץ הבדיקה
   `pdf_viewer_visible_render_state_test.dart` זהה בייט בבייט ב-pdfrx-v3.9.0.
   לעשות: להחליף ל-`pdfrx: ^3.9.0`, לבדוק התאמת pdfrx_engine/pdfium ואת בדיקות ה-PDF.
2. **השמדה נדחית של חלון ב-Linux** (multiview_flag.dart:118, 246 `defersDestroy: Platform.isLinux`):
   flutter#192873 תוקן ב-71876e623 (#193268, 2026-09-25), נמצא מ-3.50.0. ההערה מדברת על 3.47.2.
   לעשות: להריץ באפליקציה האמיתית ב-Linux פתיחה/סגירה של חלונות נוספים בלי הדחייה.
3. **הערת splash** (splash_screen.dart:42, main_window_screen.dart:4464): flutter#187922 תוקן ב-6ca03c62d
   (#187954, 2026-06-13) ונמצא מ-3.47.0; ההערה נכתבה יום קודם (4d0e8cab7). הרקע האטום לא עולה כלום —
   אפשר להשאיר; רק ההסבר כבר לא נכון.

## כמעט
- timezone: dart-lang/labs#390 מוזג (10dc93a, 2026-12-21), אין שחרור אחרי 0.11.2.
- xml: renggli/dart-xml#219 מוזג (7ed40da, 2026-12-26 — זה בדיוק הפין שלנו), 7.4.0 שוחרר יום לפני.
- collection: מתוך dart-lang/core#1046–#1062 מוזגו רק #1049 ו-#1060; אין שחרור מאז 1.19.1 (2024).
- flutter#175041 (בדיקת adaptive_side_pane_semantics): תוקן ב-master 981c768b9 (2026-12-17), לא ב-3.50.4
  ולא ב-3.52.0-0.2.pre.

## עדיין נדרש
Flutter: #196903, #196327, #196326, #195210, #196172, #178945, #196478, #139890, #78660, #145078 — אין קומיט
מתקן; #99323 — עדיין אין grab/grabbing במפת הסמנים של Windows (flutter_windows_engine.cc) גם ב-master.
חבילות: equatable #223–#229, provider #928–#932, dart_pdf #2097 (+ bidi: pdf 3.14.0 עדיין `bidi ^2.0.10`),
flutter_widget_from_html #1660, characters #1043/#1044, flutter_spinbox #102–#114/#116, flutter-quill #2787/#2797,
flutter_local_notifications #2874/#2898, file_picker #2299/#2301 (ו-#2156: עדיין אין בורר מיקום שלא כותב),
tools (csslib 2, html 3, markdown 4 קומיטים שלנו), irondash (1), super_native_extensions (עותק מקומי),
flutter_inappwebview (448 קומיטים שלנו, ב-upstream אין כלום מאז 2026-02-10) — לא ממוזגים / לא שוחררו.
window_manager: ה-TODO הוא מעבר ל-0.7 (קיים 0.7.2) — משימת הגירה, לא הסרה. zstandard 1.5.0 — נעילה מכוונת.

## הערה
קיימת גרסה יציבה חדשה יותר, Flutter 3.50.4 (2026-12-18); אף אחד מה-issues הפתוחים למעלה לא מתוקן בה.
