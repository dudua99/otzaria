## מה זה
ארגון קוד בלבד, בלי שינוי התנהגות: 12 ענפים שנבדקו כל אחד בנפרד, יחד ב-PR אחד.
- פיצול קבצים ארוכים (split33 עד split38): קוד עבר כמו שהוא לקובץ חדש או לקובץ `part`. בקובץ הישן נשאר `export show` לשמות שעברו, ולכן אף קורא לא השתנה.
- חלוקת מתודות ארוכות (func35 עד func40): חלקים עם שם ברור יצאו למתודות פרטיות, באותו סדר ועם אותן שגיאות.

כל commit עוסק בקובץ אחד או במתודה אחת, ועובר `analyze` בפני עצמו. `tool/ui_lint/baseline.json` לא השתנה: קוד שיש לו רשומה שם נשאר בקובץ המקורי.

Refs #1692

## קבצים שפוצלו
| קובץ | שורות לפני | שורות אחרי | לאן עבר |
|---|---|---|---|
| `lib/widgets/misc/app_popup_menu.dart` | 1,545 | 829 | `app_menu_items.dart` (234), בוני שורות התפריט; `anchored_app_menu.dart` (part, 500), התפריט הצמוד לכפתור |
| `lib/pdf_book/view/pdf_search_screen.dart` | 1,771 | 1,435 | `pdf_search_result_tile.dart` (93), שורת תוצאה; `pdf_search_page_matches.dart` (part, 261), מעבר להתאמה בעמוד והדגשות |
| `lib/search/view/search_scope_menu.dart` | 1,405 | 681 | `search_scope_summary.dart` (49); `search_scope_menu_layout.dart` (65); `search_scope_menu_content.dart` (part, 291); `search_scope_menu_view.dart` (part, 344) |
| `lib/plugins/database/plugin_database_service.dart` | 1,086 | 845 | `plugin_database_query_worker.dart` (248), ה-isolate של שאילתות התוספים |
| `lib/search/view/full_text_settings_widgets.dart` | 1,024 | 728 | `word_order_checkbox.dart` (96); `fuzzy_distance.dart` (part, 217) |
| `lib/search/view/search_navigation_tree.dart` | 970 | 714 | `search_navigation_tree_rows.dart` (part, 259), נתוני העץ והשורות |
| `lib/search_feedback/search_feedback_service.dart` | 889 | 816 | `search_feedback_consent_persistence.dart` (36); `search_feedback_network_block.dart` (45) |
| `lib/services/direct_error_report_service.dart` | 879 | 818 | `direct_report_delivery_result.dart` (62) |
| `lib/find_ref/repository/alt_toc_flat_entry.dart` | 875 | 376 | `global_alt_toc_selection.dart` (511), בחירת התוצאות של החיפוש הגלובלי ב-AltToc |
| `lib/widgets/smart_text/selection_fill_text.dart` | 868 | 357 | `selection_fill_paragraph.dart` (part, 514), ה-RenderParagraph וצבעי הסימון |
| `lib/tools/calendar/repository/google_calendar_repository.dart` | 866 | 732 | `google_calendar_events_merger.dart` (137), מיזוג אירועי גוגל |
| `lib/attached_libraries/view/attached_libraries_panel.dart` | 822 | 557 | `attached_library_tile.dart` (277), שורה של מסד ספרים אישי |

## מתודות שחולקו
| קובץ | מתודה | שורות לפני | שורות אחרי | מתודות חדשות |
|---|---|---|---|---|
| `lib/core/external_uri_router.dart` | `ExternalUriRouter._parseOpen` | 225 | 68 | `_parseTab`, `_parseSingleSegment`, `_parseBook`, `_parsePdf` |
| `lib/user_content_import/services/user_sidecar_sync.dart` | `UserSidecarSync._applyFile` | 208 | 145 | `_applyVersions` |
| `lib/plugins/services/plugin_startup_contributions_service.dart` | `PluginStartupContributionsService._syncInternal` | 206 | 51 | `_applyRegistrations`, `_syncActivation` |
| `lib/settings/dialogs/change_location_dialog.dart` | `performLibraryMove` | 325 | 281 | `_saveMovedLocationSettings`, `_deleteOldLocationAfterMove` |
| `lib/plugins/services/plugin_file_download_service.dart` | `PluginFileDownloadService._downloadToPathOnce` | 193 | 156 | `_finishUnsatisfiedRange`, `_verifyDownloadedLength`, `_discardUnsafePartial` |
| `lib/plugins/services/plugin_fs_service.dart` | `PluginFsService.extractZstd` | 167 | 148 | `_deleteSourceIfUnchanged` |
| `lib/update/differential/update_package.dart` | `UpdatePackageManifest.fromJson` | 172 | 85 | `_parseEntry`, `_parseRemoval` |
| `lib/tools/gematria/gematria_search_screen.dart` | `GematriaSearchScreenState._performSearch` | 165 | 118 | `_withoutDuplicates`, `_screenResults` |
| `lib/migration/generator/generator.dart` | `DatabaseGenerator.createAndProcessBook` | 164 | 119 | `_updateExistingBook` |
| `lib/plugins/services/plugin_installer_service.dart` | `PluginInstallerService._finalizeInstall` | 137 | 78 | `_checkPermissionDecisions`, `_newInstalledPlugin`, `_savePluginRecord`, `_deleteReplacedRelease` |
| `lib/update/signature/release_data.dart` | `crossCheckLegacyManifest` | 128 | 70 | `_legacyManifestComponents`, `_checkSplitAsset` |
| `lib/tools/tikkun_korim/export/tikkun_pdf_writer.dart` | `TikkunVectorPdfWriter._writePage` | 143 | 58 | `_writeTextOp` |
| `lib/tools/tikkun_korim/engine/tikkun_processor.dart` | `processTorah` | 157 | 63 | `_tokenizeTorahBooks`, `_setPageWidths`, `_shareShiraPageWidths` |
| `lib/utils/file/sfnt_metadata_reader_io.dart` | `readMetadataSync` | 136 | 46 | `_readFaceDirectory`, `_compactMetadata` |
| `lib/semantic_search/repository/semantic_release_locator.dart` | `SemanticVectorsReleaseLocator._parseRelease` | 127 | 94 | `_pickManifestAsset`, `_publishedManifestSha256` |
| `lib/text_book/utils/reading_segments.dart` | `sourceLineIndicesForSegmentViewports` | 137 | 80 | `_unloadedSegmentLines`, `_measuredSegmentLines`, `_weightedSegmentLines`, `_keepMeasuredVisibleLines` |
| `lib/plugins/declarative/services/declarative_program_executor.dart` | `DeclarativeProgramExecutor._executeCommand` | 149 | 76 | `_readStorage`, `_findParallelEditions`, `_resolveBooks` |
| `lib/android_update/repository/android_release_repository.dart` | `AndroidReleaseRepository.latest` | 120 | 70 | `_findAsset`, `_releaseFromManifest` |

## שמות פרטיים שהפכו לגלויים
קוד שעבר לקובץ רגיל (לא `part`) צריך שם גלוי. אלה השינויים היחידים בשמות:
- `_AttachedLibraryTile` → `AttachedLibraryTile` (ונוסף `super.key`)
- `_GoogleEventsMerger` → `GoogleEventsMerger`, `_GoogleEventMapper` → `GoogleEventMapper`
- `_DatabaseQueryRequest` → `PluginDatabaseQueryRequest`, `_runDatabaseQueryWorker` → `runPluginDatabaseQueryWorker`, `_estimateValueBytes` → `estimatePluginDatabaseValueBytes`

שום שם ציבורי לא נעלם. שום קורא מחוץ לקבצים האלה לא השתנה.

## בדיקות
- הוכחת העברה (`split_check.py` מול dev): בכל אחד מששת ענפי הפיצול אף שורת קוד לא נעלמה. השורות היחידות שהשתנו הן השמות שברשימה למעלה, וה-`export show` בקבצים הישנים. בענפי המתודות, השורות שהשתנו הן רק הכותרות והקריאות של המתודות החדשות. על כל האיחוד: 69 שורות שונו, בדיוק הסכום של שנים עשר הענפים. אין קובץ שנוגעים בו שני ענפים.
- `flutter analyze` על כל הפרויקט: שגיאה אחת, וגם ב-dev ‏1c6c0fe91 היא קיימת: `test/tzurat_hadaf/daf_selection_actions_test.dart:275` עדיין משתמש ב-`DafBookLayout.pairs`, ש-74acaa4b5 הסיר.
- `dart format` נקי על 50 הקבצים ששונו. `dart tool/ui_lint_cli.dart`: 0 הפרות חדשות. `baseline.json` לא השתנה.
- כל הבדיקות (`flutter test -j 2`), ענף מול dev ‏1c6c0fe91:
  - בענף: 42,411 עברו, 452 דולגו, 29 נכשלו.
  - ב-dev: 42,412 עברו, 452 דולגו, 28 נכשלו.
  - 28 הכישלונות זהים בשני הצדדים. הם בדיקות הרשאות קבצים שנכשלות כשמריצים כ-root, ועוד הקובץ של dev שלא מתקמפל.
  - הכישלון הנוסף בענף הוא בדיקת זמן: `text_encoding_performance_test` ‏(11,178 מול תקרה של 10,730, כששתי הסוויטות רצו במקביל). כשהרצתי אותו לבד הוא עבר 3 מתוך 3 בענף ו-2 מתוך 2 ב-dev, והאיחוד לא נוגע בקוד שהוא בודק.
- `git merge-tree` מול dev העדכני: נקי. מול 65 ה-PR הפתוחים, כולל #8510, ‏#8641 ו-#8678, אין התנגשות חדשה. #8678 נוגע ב-`gematria_search_screen.dart`, והמיזוג שלו עם האיחוד עובר `dart analyze` נקי.

<!-- SUITE -->
