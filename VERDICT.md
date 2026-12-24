READY
ענף perf/tikkun-export-teardown-p24-leaks @ 3f70d015e (מעל upstream/dev 4d8293300). שני קומיטים: בדיקה שנכשלת על dev, ואחריה התיקון.
כותרת ה-PR: ביצועים: ייצוא תיקון קוראים מפרק את עץ העמוד ומשחרר את ה-FocusManager שלו
Refs #1692

מה נמצא: `_layoutOffscreen` בונה עץ ווידג'טים מחוץ למסך לכל עמוד של ייצוא תיקון קוראים. הפירוק ב-finally לא קורה בפועל: `attachToRenderTree(owner, element)` עם element קיים רק מסמן markNeedsBuild, ו-finalizeTree לא בונה. מאז 08a8aefd3 (18.9) העץ לא פורק אף פעם, ו-dispose של State, Ticker ו-TextPainter לא רץ.
מספרים (ספירה מדויקת, 3 עמודים, debugDefaultTargetPlatformOverride=windows), אובייקטים שנשארו בלי dispose:
- dev: ‏1425. מתוכם 673 elements, ‏381 render objects (מהם 61 RenderParagraph), ‏317 TextPainter, ‏6 AnimationController+Ticker ו-3 FocusManager.
- ענף: 3, שורש העץ בלבד (RenderObjectToWidgetElement, שאין לו dispose ציבורי ואין אליו הפניה).
מה נשאר חי אחרי GC מלא (WeakReference + forceGC): ב-dev נשארים 3 FocusManager, ‏3 FocusScopeNode ו-3 _HighlightModeManager. כל FocusManager בדסקטופ נרשם כ-observer של WidgetsBinding עד dispose. לכן כל עמוד שיוצא משאיר observer לתמיד, וכל שינוי lifecycle של החלון קורא לכולם. בענף לא נשאר כלום. את העץ עצמו ה-GC אוסף גם ב-dev, אבל רק בלי dispose, כלומר ה-paragraphs הנייטיביים משתחררים רק ב-finalizer.
הערכה כנה: זו דליפה אמיתית שגדלה עם כל ייצוא, אבל מה שנשאר חי קטן (כמה מאות בתים לעמוד, ו-observer אחד לעמוד). זה לא מגהבייטים. התיקון הוא 7 שורות, והוא מממש את מה שההערה בקוד כבר מתארת ("פירוק העץ").
שורות נטו ב-lib: ‎+7 (‏8 נוספו, 1 נמחקה).
טבלת המועמדים (מ-leak_tracker על כ-37,500 בדיקות, notDisposed עם מחסנית יצירה; הטבלה המלאה ב-LEAKS-TOP45.txt):
1. התקבל: tikkun_pdf_exporter.dart:776-780, כל עץ העמוד (ראו למעלה).
2. נדחה, בקובץ שב-perf-avoid-files ולכן לא נגעתי: settings_card.dart:541/553 TextPainter בלי dispose, ‏line_scroll_controller.dart:134/142-144, ‏tools_launcher_panel.dart:2771 CurvedAnimation, ‏items_list_view.dart:147, ‏tab_search_menu.dart:194, ‏nav_side_panel.dart:13, ‏commentary_list_base.dart:317, ‏pdf_commentary_panel.dart:457/485 ‏(PDF), ‏app_window_keys.dart:37, ‏text_book_screen.dart:336.
3. נדחה, היגיינה בלי גידול: CurvedAnimation מעל בקר של ה-State עצמו (settings_anchor:56, ‏app_top_bar:356, ‏tour_overlay_screen:274, ‏ui_snack:466/474). הבקר עצמו עובר dispose ואין מאזין גלובלי, ולכן ה-GC אוסף. אותו דבר ל-OverlayEntry שהוסר ולא עבר dispose (ui_snack:280, ‏link_preview_overlay:179), ל-TextPainter למדידה בבנייה (full_text_settings_widgets:480, ‏text_display_profile_editor:496) ול-searching_tab.isLeftPaneOpen שלא עובר dispose בסגירת הטאב (אין מאזינים אחרי unmount).
4. נדחה (a/b): אובייקטים שהבדיקה עצמה יוצרת (טאבים ומודלים שהבדיקות לא סוגרות: pdf_tab, ‏text_tab), וסינגלטונים לכל חיי האפליקציה (focus_repository, ‏developer_diagnostics, ‏app_report_capture_pointer_tracker, ‏external_tab_drag, ‏plugin_safe_mode, ‏sqlite_data_provider:47).
5. חיפוש ידני (סעיף 3 בהנחיות): addListener בלי removeListener, ‏.listen בלי cancel, ‏Timer.periodic, ‏StreamController בלי close, ‏Bloc/Cubit בלי close. כל המקרים שנמצאו הם סינגלטונים או מטופלים בצורה תקינה (נבדקו book_preview_panel, ‏text_book_screen, ‏splited_view, ‏page_shape, ‏selectionSyncController בארבעה קבצים, ‏talmud_daf_availability, ‏custom_folders_bloc, ‏library_bloc, ‏main_window_screen calendar). לא נמצאה דליפה נוספת.
בדיקות (test/tools/tikkun_korim, ‏-j 2): בענף 589 עברו ו-1 דולגה. ב-dev ‏588 עברו, 1 דולגה ו-1 נכשלה (הבדיקה החדשה). test/tools/tikkun_korim/export על dev החדש: 106 עברו.
analyze ו-format נקיים. merge-tree מול dev ‏4d8293300 נקי (ה-cherry-pick עבר בלי קונפליקט). הקובץ לא מופיע ב-perf-avoid-files. ui_lint לא רלוונטי (lib/tools/tikkun_korim/export אינו קובץ UI ש-ui_lint סורק, ולא השתנה שום widget).
אין שינוי חזותי. ה-PDF זהה, כי הפירוק קורה אחרי האיסוף. אין צורך בבדיקה מקומית.
