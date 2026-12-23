NOT READY
NEEDS REPORTER: run "download" on the online computer again (v0.30 or newer), with smart search included and without cancelling; the 8.12 23:38 run cannot have brought smart search because the library download that carries it was cancelled at 23:39:29.

# offE — Otzaria_Offline_update#435 (smart search asked for again after a damaged file on the drive)

Base: Otzaria/Otzaria_Offline_update main 3dd8c81 (also checked on tag v0.30.0 = the reporter's version).
Worker 99-U8, 23.12.

| issue | result | evidence |
|---|---|---|
| #435 | NO CODE BUG FOUND on main; on v0.30 one gap that main already removed; the reporter's last online run could not bring smart search | tests below |

## What was proved (tests, not reading)
1. **The damaged base is removed from the drive** — since 9c4985d / 8fecce9 (8.11, "חיפוש חכם: קובץ פגום בכונן נמחק ויורד מחדש"), included in v0.30.0. `SemanticSearchAssets.install` catches `_CorruptLocalFile` and deletes the drive file (unless the drive is read-only). On v0.30.0 the probe gives exactly the reporter's log line afterwards: `SmartSearchStatus(needsDriveDownload, driveIncomplete, required=qa491/legacy, drive=qa491, installed=null)`.
2. **main 3dd8c81: the online computer plans the smart search again and the next install succeeds** — new test (patch 0001) in `library_manager/test/semantic_source_validation_test.dart`, direct AND staged (removable drive → local temp) install: same-size damaged base → install fails with `localFileHashMismatch` → file gone, status `needsDriveDownload/driveIncomplete` → `peekPending` = true → `sync` downloads the base again (bytes equal to the published ones) → `install` succeeds (engine got one install). Passes on main (34/34 in the file). Test-only commit, no code change.
3. **v0.30.0: what is planned depends on the machines recorded on the drive** (probe diff `probe-v0.30.0-semantic_generations_test.diff`, not for a PR). After the rejection, `peekPending` with
   - a recorded qa491 machine, or a qa491 Otzaria installer on the drive → true, 1760 bytes (the qa491 base again) ✔
   - no recorded machine and no installer on the drive (fleet falls back to Round2) → true, but `sync` downloads the **Round2** set; the qa491 base stays missing and the offline computer then says `driveNotMatching / driveOtherGeneration` ✘.
   The reporter's offline computer stayed `driveIncomplete` on 9.12–10.12, so this Round2 download did NOT happen on 8.12 either.
   On main this gap does not exist: d8d70ac (3.12, "חיפוש חכם: המודל והווקטורים נקבעים מקטלוג המודלים של אוצריא") removed generations/fleets; the model and vectors follow the catalogue stored on the drive, the same one the offline computer reads. Not released yet (newest tag v0.30.0).
4. **Why 8.12 23:38 brought nothing:** the smart-search sync runs inside the library download, after it (`LibraryManager.downloadToMirror` → `semantic.sync`, library_manager.dart:858 on main). The log says the library download was cancelled at 23:39:29; a cancel stops the semantic step too. Plugins run as a separate component, which is why "0 ירדו, 113 דולגו" still appears. Whether the user pressed cancel cannot be told from the excerpt.
5. Main launcher: "סנכרן הכול" and the home's smart-search button call `downloadAll(forceSemantic: true)` (app_session.dart:1182, app_shell.dart:535), so a computer where only smart search is missing does get it.

## What the coordinator can read in the report (admin attachments)
- 8.12 23:38–23:40 on the online computer: who cancelled the library download (a user cancel shows `הורדת עדכוני ספרייה בוטלה:`; was there a click on "ביטול" / closing of the tool just before?).
- Whether that run included smart search at all: a line `smart search left out: library in use`, or the smart-search question dialog; and `בדיקת החיפוש החכם ברשת לא הצליחה` if the peek failed. The peek result itself is not logged in v0.30.
- Whether the drive has an Otzaria installer and a recorded qa491 machine (`semantic` machine records in the drive state) — decides point 3 on v0.30.

## Commands run
- Flutter 3.47.2 (as CI). `flutter test test/semantic_source_validation_test.dart` (library_manager, main + patch): 34/34 pass. `flutter analyze` on the file: no issues. `dart format --set-exit-if-changed`: clean.
- v0.30.0: probe test in `semantic_generations_test.dart` (print-based, results above).
- PR #487 (open, yeuda-zaksh) touches the same test file: `git merge-tree` main+patch vs #487 = clean. NOT checked: running the test on top of #487 (the cherry-pick run was blocked in this session).
- Not run: the full library_manager suite, launcher_app tests, Windows.

## Files
- `0001-435-semantic-damaged-base-redownload-test.patch` — test only, author dudua99, base 3dd8c81.
- `probe-v0.30.0-semantic_generations_test.diff` — evidence probe for v0.30.0, not for a PR.
- `BODY-435.md` — PR text if the maintainers want the regression test ("Refs #435", not Fixes: no code change).
- `REPLY-435.md` — comment for the issue.
