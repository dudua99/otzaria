READY
ענף refactor/split41 @ 01c44dd3ce. הבסיס: 6778d936d = refactor/split40 @ af454e4d2 + מיזוג func43 @ 5b32e57c7 (split-round-0101, ‏split39 ו-func42 כבר בפנים). שלושה commits של העברה בלבד, commit לכל קובץ חדש. אין PR.
קבצים: app_info_dialog.dart ‏817→162 (info_section_view 668). ‏legacy_word_to_otzaria.dart ‏821→563 (legacy_word_paragraphs 265). ‏sqlite_data_provider.dart ‏806→734 (book_toc_reader 80). פירוט ב-TABLE.tsv.
למה אלה: אלה הקבצים מעל 800 שורות שאף PR פתוח לא נוגע בהם (79 PRים), גם לא הערימה ולא ענף שלנו שלא מוזג מאז 27.12. את fix/maharsha-tosafot-base-8393 לא ספרתי, כי הוא ענף ישן שה-diff שלו מול dev כולל כמעט הכול.
לא נלקחו: adaptive_side_pane ‏(992, ווידג'ט אחד עם state), ‏user_content_repository ‏(873, מחלקה אחת), ‏file_system_library_provider ‏(808, מחלקה אחת), ‏alt_toc_flat_index ‏(818, ‏part של seforim_repository, שענף split31-a נוגע בו). גם הקבצים ש-split39 ו-split40 דילגו עליהם לא נלקחו.
part: אין. export show בקובץ הישן לכל שם ציבורי שעבר: InfoTopicIcon, ‏readBookTocTree, ‏readBookTocEntries.
שינויי שם (4): ‎_InfoSection→InfoSectionView (ועוד super.key, בגלל use_key_in_widget_constructors). ‎_Text→LegacyWordText, ‏‎_buildParagraphs→buildLegacyWordParagraphs, ‏‎_plainText→legacyWordPlainText (לא מיוצאים, נשארים בתיקייה lib/utils/file).
baseline.json: 9 רשומות עברו למפתח info_section_view.dart, עם אותם scope ו-fp. הסכום 489 לא השתנה, ולכן CI_ENFORCEMENT.md לא השתנה. ‏ci_enforcement_catalog_test עובר. ‏docs/deep_links.md: שורה אחת לקובץ החדש.
הוכחה 1, split_check: ‏NAMES 42→42. ‏gone = 4 השמות הישנים, ‏new = 4 החדשים. ‏MISSING code 13 = ADDED code 13, כולן שורות השינוי שם (+super.key). ‏MISSING imports 0. ‏RUNS: כל קובץ חדש הוא בלוק רצוף.
הוכחה 2: ההפניות לשמות שעברו (InfoTopicIcon, ‏readBookTocTree, ‏readBookTocEntries, ‏‎_FolderTile, ‏‎_AttachedLibraryTile, ‏‎_ErrorTile, ‏‎_PluginRow, ‏‎_FieldState, ‏‎_paragraphBoundaries, ‏‎_bookTocJob, ‏‎_openInfoPath, ‏‎_canOpenPaths) זהות לפני ואחרי. ‏dialog_wording_test קורא את app_info_dialog.dart כטקסט: ‏confirmText 'סגור' נשאר שם, והבדיקה עוברת.
הוכחה 3: ‏flutter analyze על כל הפרויקט: No issues found. ‏dart format נקי. ‏ui_lint --check: 0 חדשות.
הוכחה 4: 96 קבצי הבדיקה הקשורים (-j 2): בענף ‎+1849 ~5 -8, ובבסיס ‎+1849 ~5 -8. אותם 8 כשלונות בשני הצדדים: הרשאות קבצים כ-root (library_update_repository, ‏file_sync_document_formats, ‏navigation_repository, ‏library_index_life). ‏CI של ה-fork: ענף 53108383528, בסיס 53108385456 (הבסיס נדחף כ-tmp/split41-base ונמחק אחרי ה-CI). כל 18 ה-jobs עוברים בשני הצדדים. ה-shards זהים: 7734/19, ‏7769/44, ‏8253/11, ‏8410/82, ‏8553/47.
הוכחה 5: ‏flutter build linux --debug הצליח, וגם Build (Linux) ב-CI. האפליקציה רצה 80 שניות תחת Xvfb ‏(he_IL, בלי ספרייה) בלי FLUTTER ERROR.
הוכחה 6: אין ייבוא חדש כבד. הקבצים החדשים מייבאים רק מה שהקובץ הישן כבר ייבא.
התנגשויות: merge-tree מול 79 PRים פתוחים: 0 חדשות לעומת הבסיס. ב-#3036 וב-#8528 יש רק שורת "Auto-merging docs/deep_links.md", בלי התנגשות. מול dev ‏1c6c0fe91: נקי.
