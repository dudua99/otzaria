DONE

# oldvecshots0101: real-app report
Ubuntu 24.04 native cloud, x86_64, 4 CPU, 15GB; Flutter 3.50.4; rustup 1.99.0; apt deps of CI Build (Linux) + clang-14; WPE 2.48.7 SDK (sha aba3c899) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib. Xvfb :99 1920x1080x24 + openbox; LANG=he_IL.UTF-8. Library v44-20261218123905 seforim.db (manifest sha256 of both parts and the archive verified). Window 1400x900, capture = import of the otzaria X window.
BEFORE = d568bacbfcacbfae19cd6944c0fcb7bac8904a3f. AFTER vec = cee440ad6 (origin/fix/old-vectors-text-0101). AFTER en = 3a57f6bb0 (local cherry-pick of 58a89a1d6 ad192263e b6c593ad0 60bc48b3b on d568bacbf).
OXV set: SeforimSemanticSearch df78f24eb89d168e00294b016b5225e6b9696146, temporary test in crates/engine/src/semantic/segment_set/tests.rs: release(&work,&v29(),None) + install(OXV_OUT) (cargo test --lib). Files: CURRENT, gen-000001/set.json + .del, segments/<id>.oxv + .package.json (44KB), copied to ~/.local/share/otzaria/vectors.
Run: flutter test integration_test/shots_oldvec_test.dart -d linux --timeout none --dart-define=PART=vec|en --dart-define=PHASE=before|after (CMAKE_INSTALL_PREFIX added to the prepared CMakeCache).

## [SHOTS] vec_before
```
phase=before part=vec lib=/root/.local/share/otzaria/books env LANG=he_IL.UTF-8
vectors=/root/.local/share/otzaria/vectors exists=true engine.vectorsFormat=oxv
consent granted
language=he
he settings tab "מערכת" found=2
he card found=true texts=[נתוני חיפוש חכם, נתוני חיפוש חכם, הנתונים שחיפוש חכם משתמש בהם. אחרי ההורדה הם מתעדכנים ברקע לפי ההגדרה שנבחרה., הנתונים שחיפוש חכם משתמש בהם. אחרי ההורדה הם מתעדכנים ברקע לפי ההגדרה שנבחרה., , מצב הנתונים, מצב הנתונים, הנתונים עוד לא הורדו, הנתונים עוד לא הורדו, הורד, הורד, , עדכון הנתונים, עדכון הנתונים, אחרי כל עדכון ספרייה, אחרי כל עדכון ספרייה, עם הספרייה, עם הספרייה, פעם בחודש, פעם בחודש, ידני, ידני, , מחיקת נתוני חיפוש חכם, מחיקת נתוני חיפוש חכם, מוחק את נתוני חיפוש חכם מהכונן ומפסיק את עדכונם, מוחק את נתוני חיפוש חכם מהכונן ומפסיק את עדכונם, מחק, מחק]
pre-shot before_settings_he snackbars=0 dialogs=0 indexing=[] progress=0 rail he=2/2 en=0/0
ready before_settings_he window=1400x900
he search panel notices shown=true texts=[, כדי להשתמש בחיפוש חכם יש להוריד תחילה את הנתונים שלו (כ-3GB)., כדי להשתמש בחיפוש חכם יש להוריד תחילה את הנתונים שלו (כ-3GB)., , הורד, הורד, , תצוגה מקדימה (דיבאג) — ללא מנוע/מודל, תצוגה מקדימה (דיבאג) — ללא מנוע/מודל]
pre-shot before_panel_he snackbars=0 dialogs=0 indexing=[] progress=0 rail he=1/1 en=0/0
ready before_panel_he window=1400x900
language=en
en settings tab "System" found=2
en card found=true texts=[Smart Search Data, Smart Search Data, The data that Smart Search uses. After the download it updates in the background as chosen below., The data that Smart Search uses. After the download it updates in the background as chosen below., , Data status, Data status, The data has not been downloaded yet, The data has not been downloaded yet, Download, Download, , Data updates, Data updates, After every library update, After every library update, With the library, With the library, Monthly, Monthly, Manual, Manual, , Delete Smart Search data, Delete Smart Search data, Deletes the Smart Search data from disk and stops updating it, Deletes the Smart Search data from disk and stops updating it, Delete, Delete]
pre-shot before_settings_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=2/2
ready before_settings_en window=1400x900
en search panel notices shown=true texts=[, To use Smart Search, first download its data (about 3GB)., To use Smart Search, first download its data (about 3GB)., , Download, Download, , Preview (debug) — no engine/model, Preview (debug) — no engine/model]
pre-shot before_panel_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=1/1
ready before_panel_en window=1400x900
language=he
errors.txt added 1300 bytes: === Library Update Error (checkForUpdate) 2027-01-01T23:32:35.991959Z === | Version: 0.9.98+99803 | Exception: שגיאה בקבלת רשימת ה-releases: 403 |  | Stack: | #0      CachedLibraryReleaseClient._fetchListingJson (package:otzaria/library_update/services/cached_library_release_client.dart:169:9) | <asynchronous suspension> | #1      CachedLibraryReleaseClient.fetchReleases (package:otzaria/library_update/services/cached_library_release_client.dart:91:20) | <asynchronous suspension> | #2      LibraryUpdateDiscovery.discover (package:seforim_library_updater/src/services/library_update_discovery.dart:69:7) | <asynchronous suspension> | #3      NetworkLibraryUpdatePlans.plan (package:otzaria/library_update/repository/library_update_plans.dart:31:20) | <asynchronous suspension> | #4      LibraryUpdateRepository.checkForUpdate (package:otzaria/library_update/repository/library_update_repository.dart:437:18) | <asynchronous suspension> | #5      LibraryUpdateBloc._check (package:otzaria/library_update/bloc/library_update_bloc.dart:360:20) | <asynchronous suspension> | #6      LibraryUpdateBloc._onStart (package:otzaria/library_update/bloc/library_update_bloc.dart:298:5) | <asynchronous suspension> | #7      Bloc.on.<anonymous closure>.handleEvent (package:bloc/src/bloc.dart:226:13) | <asynchronous suspension> |  |  | 
```
watch.log:
```
23:32:14 watching /tmp/shots_vec_before
23:32:58 captured before_settings_he wid=8388611 size=1400x900
23:33:07 captured before_panel_he wid=8388611 size=1400x900
23:33:26 captured before_settings_en wid=8388611 size=1400x900
23:33:35 captured before_panel_en wid=8388611 size=1400x900
23:33:41 finished
```

## [SHOTS] vec_after
```
phase=after part=vec lib=/root/.local/share/otzaria/books env LANG=he_IL.UTF-8
vectors=/root/.local/share/otzaria/vectors exists=true engine.vectorsFormat=oxv
consent granted
language=he
he settings tab "מערכת" found=2
he card found=true texts=[נתוני חיפוש חכם, נתוני חיפוש חכם, הנתונים שחיפוש חכם משתמש בהם. אחרי ההורדה הם מתעדכנים ברקע לפי ההגדרה שנבחרה., הנתונים שחיפוש חכם משתמש בהם. אחרי ההורדה הם מתעדכנים ברקע לפי ההגדרה שנבחרה., , מצב הנתונים, מצב הנתונים, נתוני חיפוש חכם הם של גרסה קודמת של התוכנה. יש להוריד אותם מחדש כדי להשתמש בו., נתוני חיפוש חכם הם של גרסה קודמת של התוכנה. יש להוריד אותם מחדש כדי להשתמש בו., הורד, הורד, , עדכון הנתונים, עדכון הנתונים, אחרי כל עדכון ספרייה, אחרי כל עדכון ספרייה, עם הספרייה, עם הספרייה, פעם בחודש, פעם בחודש, ידני, ידני, , מחיקת נתוני חיפוש חכם, מחיקת נתוני חיפוש חכם, מוחק את נתוני חיפוש חכם מהכונן ומפסיק את עדכונם, מוחק את נתוני חיפוש חכם מהכונן ומפסיק את עדכונם, מחק, מחק]
pre-shot after_settings_he snackbars=0 dialogs=0 indexing=[] progress=0 rail he=2/2 en=0/0
ready after_settings_he window=1400x900
he search panel notices shown=true texts=[, נתוני חיפוש חכם הם של גרסה קודמת של התוכנה. יש להוריד אותם מחדש כדי להשתמש בו., נתוני חיפוש חכם הם של גרסה קודמת של התוכנה. יש להוריד אותם מחדש כדי להשתמש בו., , הורד, הורד, , תצוגה מקדימה (דיבאג) — ללא מנוע/מודל, תצוגה מקדימה (דיבאג) — ללא מנוע/מודל]
pre-shot after_panel_he snackbars=0 dialogs=0 indexing=[] progress=0 rail he=1/1 en=0/0
ready after_panel_he window=1400x900
language=en
en settings tab "System" found=2
en card found=true texts=[Smart Search Data, Smart Search Data, The data that Smart Search uses. After the download it updates in the background as chosen below., The data that Smart Search uses. After the download it updates in the background as chosen below., , Data status, Data status, The Smart Search data is from an earlier version of the app. Download it again to use Smart Search., The Smart Search data is from an earlier version of the app. Download it again to use Smart Search., Download, Download, , Data updates, Data updates, After every library update, After every library update, With the library, With the library, Monthly, Monthly, Manual, Manual, , Delete Smart Search data, Delete Smart Search data, Deletes the Smart Search data from disk and stops updating it, Deletes the Smart Search data from disk and stops updating it, Delete, Delete]
pre-shot after_settings_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=2/2
ready after_settings_en window=1400x900
en search panel notices shown=true texts=[, The Smart Search data is from an earlier version of the app. Download it again to use Smart Search., The Smart Search data is from an earlier version of the app. Download it again to use Smart Search., , Download, Download, , Preview (debug) — no engine/model, Preview (debug) — no engine/model]
pre-shot after_panel_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=1/1
ready after_panel_en window=1400x900
language=he
errors.txt added 1300 bytes: === Library Update Error (checkForUpdate) 2027-01-01T23:28:36.198740Z === | Version: 0.9.98+99803 | Exception: שגיאה בקבלת רשימת ה-releases: 403 |  | Stack: | #0      CachedLibraryReleaseClient._fetchListingJson (package:otzaria/library_update/services/cached_library_release_client.dart:169:9) | <asynchronous suspension> | #1      CachedLibraryReleaseClient.fetchReleases (package:otzaria/library_update/services/cached_library_release_client.dart:91:20) | <asynchronous suspension> | #2      LibraryUpdateDiscovery.discover (package:seforim_library_updater/src/services/library_update_discovery.dart:69:7) | <asynchronous suspension> | #3      NetworkLibraryUpdatePlans.plan (package:otzaria/library_update/repository/library_update_plans.dart:31:20) | <asynchronous suspension> | #4      LibraryUpdateRepository.checkForUpdate (package:otzaria/library_update/repository/library_update_repository.dart:437:18) | <asynchronous suspension> | #5      LibraryUpdateBloc._check (package:otzaria/library_update/bloc/library_update_bloc.dart:360:20) | <asynchronous suspension> | #6      LibraryUpdateBloc._onStart (package:otzaria/library_update/bloc/library_update_bloc.dart:298:5) | <asynchronous suspension> | #7      Bloc.on.<anonymous closure>.handleEvent (package:bloc/src/bloc.dart:226:13) | <asynchronous suspension> |  |  | 
```
watch.log:
```
23:26:59 watching /tmp/shots_vec_after
23:28:58 captured after_settings_he wid=8388611 size=1400x900
23:29:08 captured after_panel_he wid=8388611 size=1400x900
23:29:27 captured after_settings_en wid=8388611 size=1400x900
23:29:36 captured after_panel_en wid=8388611 size=1400x900
23:29:41 finished
```

## [SHOTS] en_before
```
phase=before part=en lib=/root/.local/share/otzaria/books env LANG=he_IL.UTF-8
language=en
perBook=true
book=בראשית displayButton=true
display panel: footer en=0 he=1 view en=0 he=1
pre-shot before_display_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=1/1
ready before_display_en window=1400x900
columns panel (This Sefer): en=0 he=1 scope-line=[המפרשים והטורים המוסתרים יחולו על "בראשית" בכל שולחנות העבודה]
pre-shot before_columns_book_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=1/1
ready before_columns_book_en window=1400x900
workspace option found=1
columns panel (Workspace Sefer): en=0 he=1 scope-line=[המפרשים והטורים המוסתרים יחולו על "בראשית" בשולחן העבודה הנוכחי בלבד]
pre-shot before_columns_workspace_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=1/1
ready before_columns_workspace_en window=1400x900
language=he
errors.txt added 1300 bytes: === Library Update Error (checkForUpdate) 2027-01-01T23:25:56.444323Z === | Version: 0.9.98+99803 | Exception: שגיאה בקבלת רשימת ה-releases: 403 |  | Stack: | #0      CachedLibraryReleaseClient._fetchListingJson (package:otzaria/library_update/services/cached_library_release_client.dart:169:9) | <asynchronous suspension> | #1      CachedLibraryReleaseClient.fetchReleases (package:otzaria/library_update/services/cached_library_release_client.dart:91:20) | <asynchronous suspension> | #2      LibraryUpdateDiscovery.discover (package:seforim_library_updater/src/services/library_update_discovery.dart:69:7) | <asynchronous suspension> | #3      NetworkLibraryUpdatePlans.plan (package:otzaria/library_update/repository/library_update_plans.dart:31:20) | <asynchronous suspension> | #4      LibraryUpdateRepository.checkForUpdate (package:otzaria/library_update/repository/library_update_repository.dart:437:18) | <asynchronous suspension> | #5      LibraryUpdateBloc._check (package:otzaria/library_update/bloc/library_update_bloc.dart:360:20) | <asynchronous suspension> | #6      LibraryUpdateBloc._onStart (package:otzaria/library_update/bloc/library_update_bloc.dart:298:5) | <asynchronous suspension> | #7      Bloc.on.<anonymous closure>.handleEvent (package:bloc/src/bloc.dart:226:13) | <asynchronous suspension> |  |  | 
```
watch.log:
```
23:24:27 watching /tmp/shots_en_before
23:26:20 captured before_display_en wid=8388611 size=1400x900
23:26:35 captured before_columns_book_en wid=8388611 size=1400x900
23:26:42 captured before_columns_workspace_en wid=8388611 size=1400x900
23:26:50 finished
```

## [SHOTS] en_after
```
phase=after part=en lib=/root/.local/share/otzaria/books env LANG=he_IL.UTF-8
language=en
perBook=true
book=בראשית displayButton=true
display panel: footer en=1 he=0 view en=1 he=0
pre-shot after_display_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=1/1
ready after_display_en window=1400x900
columns panel (This Sefer): en=0 he=0 scope-line=[The hidden commentaries and columns will apply to "⁨בראשית⁩" in every workspace]
pre-shot after_columns_book_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=1/1
ready after_columns_book_en window=1400x900
workspace option found=1
columns panel (Workspace Sefer): en=0 he=0 scope-line=[The hidden commentaries and columns will apply to "⁨בראשית⁩" in the current workspace only]
pre-shot after_columns_workspace_en snackbars=0 dialogs=0 indexing=[] progress=0 rail he=0/0 en=1/1
ready after_columns_workspace_en window=1400x900
language=he
errors.txt added 1300 bytes: === Library Update Error (checkForUpdate) 2027-01-01T23:31:25.316008Z === | Version: 0.9.98+99803 | Exception: שגיאה בקבלת רשימת ה-releases: 403 |  | Stack: | #0      CachedLibraryReleaseClient._fetchListingJson (package:otzaria/library_update/services/cached_library_release_client.dart:169:9) | <asynchronous suspension> | #1      CachedLibraryReleaseClient.fetchReleases (package:otzaria/library_update/services/cached_library_release_client.dart:91:20) | <asynchronous suspension> | #2      LibraryUpdateDiscovery.discover (package:seforim_library_updater/src/services/library_update_discovery.dart:69:7) | <asynchronous suspension> | #3      NetworkLibraryUpdatePlans.plan (package:otzaria/library_update/repository/library_update_plans.dart:31:20) | <asynchronous suspension> | #4      LibraryUpdateRepository.checkForUpdate (package:otzaria/library_update/repository/library_update_repository.dart:437:18) | <asynchronous suspension> | #5      LibraryUpdateBloc._check (package:otzaria/library_update/bloc/library_update_bloc.dart:360:20) | <asynchronous suspension> | #6      LibraryUpdateBloc._onStart (package:otzaria/library_update/bloc/library_update_bloc.dart:298:5) | <asynchronous suspension> | #7      Bloc.on.<anonymous closure>.handleEvent (package:bloc/src/bloc.dart:226:13) | <asynchronous suspension> |  |  | 
```
watch.log:
```
23:29:49 watching /tmp/shots_en_after
23:31:44 captured after_display_en wid=8388611 size=1400x900
23:31:58 captured after_columns_book_en wid=8388611 size=1400x900
23:32:04 captured after_columns_workspace_en wid=8388611 size=1400x900
23:32:11 finished
```

## PNGs
qa-shots/oldvectors0101-real after_panel_en.png 1400x900
qa-shots/oldvectors0101-real after_panel_he.png 1400x900
qa-shots/oldvectors0101-real after_settings_en.png 1400x900
qa-shots/oldvectors0101-real after_settings_he.png 1400x900
qa-shots/oldvectors0101-real before_panel_en.png 1400x900
qa-shots/oldvectors0101-real before_panel_he.png 1400x900
qa-shots/oldvectors0101-real before_settings_en.png 1400x900
qa-shots/oldvectors0101-real before_settings_he.png 1400x900
qa-shots/oldvectors0101-real pair_panel_en.png 2800x900
qa-shots/oldvectors0101-real pair_panel_he.png 2800x900
qa-shots/oldvectors0101-real pair_settings_en.png 2800x900
qa-shots/oldvectors0101-real pair_settings_he.png 2800x900
qa-shots/enrest0101-real after_columns_book_en.png 1400x900
qa-shots/enrest0101-real after_columns_workspace_en.png 1400x900
qa-shots/enrest0101-real after_display_en.png 1400x900
qa-shots/enrest0101-real before_columns_book_en.png 1400x900
qa-shots/enrest0101-real before_columns_workspace_en.png 1400x900
qa-shots/enrest0101-real before_display_en.png 1400x900
qa-shots/enrest0101-real pair_columns_book_en.png 2800x900
qa-shots/enrest0101-real pair_columns_workspace_en.png 2800x900
qa-shots/enrest0101-real pair_display_en.png 2800x900

AE before/after: settings_he 2165, panel_he 115684, settings_en 3372, panel_en 104642, display_en 11216, columns_book_en 122261, columns_workspace_en 19584 (the longer line wraps and moves what is below).
Deviations: the first dev vec run was taken while the app was building the search index (indexing toast on screen); it was run again after the index was done and only that run is used.
