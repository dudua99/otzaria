# libupd3 — PR #7613 round 3: FEWEST network requests in EVERY update path (owner request, 16.12 ~19:45Z) — TOP PRIORITY

PR #7613 (fork branch feat/library-update-fewer-requests-libupd). The owner turned it into a DRAFT and wrote on it
"אל תמזג עדיין אני רוצה להוסיף גם את החיפוש הסמנטי ווקטורים שלא ישלחו מלא בקשות". Owner, verbatim essence (16.12):
"שכל בקשה של עדכון הכולל ווקטורים, רכיבים נלווים, וכן מאגרי DB נוספים או כל דבר אחר — כמה שפחות בקשות רשת, בעיקר לגיטהאב
אך גם לכל בקשת רשת". Background: behind NetFree many users share one IP; unauthenticated api.github.com = 60 requests/hour per IP,
so checks hang on "בודק עדכוני ספרייה"/"בודק נתוני ספרייה" and fail (seen in real reports: `SemanticFailure(network) ...
uri=https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=1`, `Library Update Error (checkForUpdate)` same URL).
HARD CONSTRAINT (owner): do NOT route anything through the Otzaria site or Otzaria servers. GitHub download URLs / redirects /
raw files and the existing mirrors are fine. No new setting.

START from the current PR head (coordinator pushed 8512591684 = CI fix: library_release_cache declared unbacked in
BackupService). Read notes/libupd.md, notes/libupd2.md and the PR body (its before/after table). ADD COMMITS, push fast-forward
to the same branch. NEVER force-push. Do not undo libupd/libupd2.

## Scope — map EVERY network request made by update/check/download flows, then minimise each
Call sites found by grep on the branch (verify, and find any others — packages/ too):
- semantic search: lib/semantic_search/repository/semantic_release_locator.dart (api.github.com releases listing),
  semantic_catalog_store.dart (raw.githubusercontent model catalog), semantic_model_release.dart, semantic_import_layout.dart;
  the background vectors scheduling after a library update, the smart-search "prepare data" download path, the semantic index.
- lib/core/update_source_reachability.dart (isUpdateSourceReachable → api.github.com after a failure).
- lib/empty_library/bloc/empty_library_bloc.dart (first install incl. Talmud Bavli) and lib/library_update/mirror/library_mirror_http_client.dart.
- lib/external_catalog/repository/external_catalog_repository.dart (HebrewBooks/Otzar catalogs).
- lib/search/magic_dictionary_downloader.dart, lib/tools/biographies/data/biographies_downloader.dart, author_biography_links.dart (raw).
- lib/library_update/changes_notes/library_changes_fetcher.dart ("מה חדש בספרים").
- attached libraries ("מאגרי DB נוספים"): lib/attached_libraries/** — official offers (one manifest GET per not-installed official
  library every time the settings card opens), installed official/unofficial update checks (e.g. otzarya-unofficial-books on github.com),
  delta manifests. NOTE: a separate item 7618z changes how an official-offer HTTP 404 is SHOWN — do not touch that UI logic; only the
  number/kind of requests. If you both touch attached_library_update_service.dart keep your diff minimal and say so in VERDICT.md.
- app updates: lib/update/my_update_widget.dart, lib/update/differential/differential_update_service.dart, lib/update/updat_compat.dart,
  lib/android_update/repository/android_release_repository.dart (api.github.com).
- plugins: store catalog / plugin update checks (find where; exclude lib/plugins/models/plugin_network_allowlist* — that is a
  permission list for plugin pages, not requests the app makes).
## Techniques (use what fits each component; measure, no guessing)
1. 0 api.github.com in steady state: `releases/latest` redirect (HEAD, no body) or fixed download URLs instead of the REST API,
   like libupd/libupd2 did; the API only as a last-resort fallback, and never more than once per check run (shared, memoised).
2. Conditional requests + persistent cache: store ETag / Last-Modified and send If-None-Match / If-Modified-Since (GitHub raw,
   release-asset redirects and github.com support them) → 304 with no body.
3. One check per run: dedupe concurrent identical requests (in-flight map), share the resolved "latest" tag between components
   that read the same repo (e.g. SeforimLibrary is read by the library update AND the vectors locator — resolve it ONCE).
4. Throttle automatic checks: a component already checked successfully within a TTL is not checked again by the AUTOMATIC
   check (the explicit "עדכן ספרייה" click may re-check, but still with conditional requests). Pick TTLs per component and
   justify them in BODY.md; the vectors must still update after a library update (version mismatch → check).
5. Failures: no retry storms — bounded retries with backoff; the reachability probe runs once per run, not per component,
   and must not hit api.github.com if a plain github.com HEAD answers the question.
## Required evidence
- A request-counting test harness (fake http client recording host+method+path) covering: (a) repeat automatic check with
  nothing new, (b) explicit click with nothing new, (c) a new library release (library + vectors + companions), (d) first install,
  (e) settings card of attached libraries opened twice. Table BEFORE (upstream/dev) vs AFTER per component and per host
  (api.github.com / github.com / raw.githubusercontent.com / objects.githubusercontent.com / other), counting requests and bytes
  where meaningful. Put the table in BODY.md (extend the existing PR table; keep it readable).
- Tests that fail on dev for the new savings (at least: vectors locator does 0 api.github.com on a repeat check; shared tag
  resolution; conditional request yields 304 and no download; TTL skip; dedupe).
- Full related suites + flutter analyze + dart format + ui_lint; backup_storage_coverage_test must pass (declare any new
  cache dir in BackupService.unbackedStores with a reason). Full suite per WORKER.md.
- No behaviour regression: updates still found when a release exists (prove with tests per component).
Result prbody/libupd3-fix (VERDICT first line READY / NOT READY). BODY.md = the full updated PR body (replaces the current one).
The coordinator runs QA, updates the PR body, takes it out of draft and answers the owner's comment. Do not comment on GitHub.


## 16.12 22:00 — avoid conflicts with PR #7414 (Y-PLONI, open)
#7414 changes lib/attached_libraries/bloc/attached_libraries_bloc.dart, attached_libraries_state.dart, repository/attached_library_store.dart, repository/update/attached_library_update_service.dart, lib/settings/dialogs/library_setup_dialog.dart, lib/settings/engine/settings_repository.dart (new key keyPublishedOfficialLibraries; checkOfficialOffers only when the settings card opens). Do not touch the official-offer publish/visibility logic; in those files keep request-reduction edits minimal and local so both PRs merge cleanly. Mention #7414 in BODY.md.


## 16.12 22:10 — NEW BASE: PR head is now 2c55d73bc4 (Y-PLONI)
Y-PLONI pushed 2c55d73bc4 "רענן את מטמון הספרייה בתג שהתחלף ותקן את החרגת הגיבוי" (cached_library_release_client.dart: latestTag stored with the listing, redirect started in parallel; backup_service.dart entry; new test). Build on top of 2c55d73bc4 (fetch the PR branch head first). Never revert or rewrite his changes; if your work already started from 8512591684, rebase onto 2c55d73bc4 and keep his logic. Push to the PR branch only as a fast-forward.
