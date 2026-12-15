אין גוף PR: הפריט נעצר ב-NOT READY (לא שוחזר). ראו VERDICT.md.

## פירוט הסריקה (לרכז)
רתמה: test/settings/settings_search_hidden_shortcuts_test.dart (mount של MySettingsScreen), בתוספת stubs ל-LibraryBloc, CalendarCubit, AttachedLibrariesBloc, CustomFoldersBloc ו-IndexingBloc, ו-debugDefaultTargetPlatformOverride=windows. לכל SettingsSearchIndex.allEntries: enterText(title) → tap על התוצאה ב-SettingsSearchResultsView → pump ‏~4 שניות → בדיקה של SettingsAnchor(cardId) ו-getRect. אחרי כל תוצאה נסגרים הדיאלוגים.

| בנייה | רוחב | OK | דיאלוג קיצור (מכוון) | כרטיס ארוך/אחרון | כרטיס לא מוצג |
|---|---|---|---|---|---|
| 37b9a7e8e | 1400 | 142 | 11 | 13 | 3 |
| dev 04dd3bb51 | 1400 | 141 | 11 | 14 | 3 |
| 37b9a7e8e | 520 | 144 | 11 | 11 | 3 |
| dev 04dd3bb51 | 520 | 143 | 11 | 12 | 3 |

(ההפרשים בין הבניות: ב-37b9a7e8e יש עוד תוצאה, system.advanced.restoreAllWindows, שהוסרה ב-#5853. השאר הם הבדלי גובה בכרטיס הקיצורים.)

כרטיס לא מוצג, בכל ארבע הריצות: library.android_storage, tools.management.plugins, system.semanticData.status.

Refs #7153
