# #8333 — two personal libraries get the same library_id (scout, no code)

## What the app does (dev e34af2750)
- The id of an attached database (slug) is `schema_meta.library_id` after sanitizing, else the file name: `AttachedLibraryProbe.slugFor` (lib/attached_libraries/repository/attached_library_probe.dart:203-213).
- Import of a single file: `_slugTaken` rejects a second database with the same slug, in link mode (attached_libraries_repository.dart:207-209) and in copy mode (:245-252, also when `<slug>.db` already exists in the managed folder). `_slugTaken` is at :836-838 (an official id is never "taken").
- Folder of databases: `_commit` keeps one winner per slug (`_slugRank`, then first in order) and marks the rest `AttachedLibraryStatus.duplicateSlug` (:748-775). Their books are not loaded, so the second library does not appear in the tree. This is on purpose.
- Why the id must be unique: it is the key in `BookSource.attached(slug)` / wireKey `d:<slug>` (lib/models/book_source.dart), personal notes `title|db:<slug>` (personal_notes_book_key.dart:58), book links `source=db:<slug>` (book_link_builder.dart), `targetSource` of links between databases, the search index, and update pinning (TOFU) by library_id. docs/personal_databases.md:41-45 and :311 say the same.
- What the user sees:
  - on import: `SettingsMessages.attachedLibraryDuplicate` = "מסד עם אותו מזהה כבר מצורף לספרייה" (lib/core/messages/settings_messages.dart:292). It does not say which library has the id or how to fix it.
  - in a folder: only the red chip "מזהה כפול" on the card (attached_libraries_panel.dart:745), with no explanation.
  - docs/personal_databases.md:311 (troubleshooting): "שני קבצים עם אותו library_id / שם קובץ. שנו את אחד המזהים." This is not reachable from the app and does not say how.

## Where the maker gets the id from
Searched the public repos (code search `library_id org:Otzaria` + the repos linked from Otzaria_Website):
- **Personal-DB-Creator** (YairDaniel11, "ספרייה אישית לאוצריא - אופליין", the offline Windows/Mac maker, `MyLibraryOffline.exe`, v1.0.4 8103ad1 2026-11-03). This is the only maker that gives the same id twice:
  - `lib/src/controllers/app_controller.dart:62`: `if (settings.libraryId.isEmpty) settings.libraryId = newLibraryId();`. The id is made ONCE, saved in the settings file (settings_store.dart:15/34/52), and used for every build (:257).
  - `lib/src/engine/builder.dart:786`: `newLibraryId()` = `'mylib-' + microseconds base36`. Written to schema_meta at :408.
  - Changing the output name or folder (`setOutName`/`setOutDir`) does NOT change the id. A new id only comes from "מתקדם" ← "צור מזהה חדש (ספרייה נפרדת)" (settings_screen.dart:75-102, `regenerateLibraryId`). The hint there says "לפיו אוצריא מזהה שמסד חדש הוא גרסה של אותה ספרייה. אין צורך לשנות אותו."
  - Result: the reporter's two libraries (Mir + unofficial) built with one installation have the same `mylib-…` id. This matches the report exactly.
  - Building into a file that holds another library only gives a warning (builder.dart:354-357). Building to a NEW file under the same id gives no warning at all.
- **MyLibraryforOtzaria** (Tzadikvtovlo, cloud build in GitHub Actions): id = `"$OWNER-$REPO"` (.github/workflows/generate_db.yml:154/191). It is unique per repo, so it is not the cause.
- **Book-Reviews / "בודק המרות לאוצריא"** (Otzaria/Book-Reviews): v1.0.1 had the same single-id-per-install design (`settings.libraryId`). v1.0.2 (05ef791, 16.11) derives the id from the set of input files (`libraryIdForInputs`, builder.dart:1478), so different books give a different id. That is the same fix as option B below.
- Not confirmed: which download "the site" means. otzaria.org could not be reached from here, so I could not see its download link. The tool name and version should be checked with the reporter, or on the site.

## Options
**A. App: say what is wrong and how to fix it (small, ~30-40 lines + tests, recommended).**
- `AttachResult.failure` also carries the library that already has the id. The import message becomes, for example: "למסד הזה יש אותו מזהה (library_id: mylib-…) כמו "<שם המסד הקיים>". אם אלה שתי ספריות שונות, צרו לשנייה מזהה חדש בכלי שיצר אותה ובנו אותה מחדש."
- The "מזהה כפול" chip gets the same sentence as a tooltip or subtitle, with the name of the winning library.
- Files: attached_libraries_repository.dart (AttachResult + 3 failure sites), attached_libraries_bloc.dart:359 (problemMessage takes the name and id), settings_messages.dart, attached_libraries_panel.dart:745. No new setting, and the behavior does not change.
- Optionally fix docs/personal_databases.md:311 so it tells how to fix it.

**B. Maker: a new id for a different library (small, external repo YairDaniel11/Personal-DB-Creator, not ours).**
- Same idea as Book-Reviews v1.0.2. Either derive the id from the books folder, or make a new id when the books folder or output file differs from the one the id was made for (keep the id when building again into an existing database, which `useExistingDb` already does).
- Also fix the hint "אין צורך לשנות אותו": it should say a new id is needed for a separate library.
- Only the tool's author can do this. The coordinator can pass it on.

**C. App: attach the second one under a derived id, e.g. `<id>-2` (large, not recommended).**
- The slug is the key for notes, bookmarks, links (`targetSource`), the search index and update pinning, so a derived id would not be stable: it would depend on which database was attached first.
- It would also break the rule that the same library_id means a new version of the same library.
- Needs a maintainer decision and touches many places.

## Open points from the report (not checked, no data)
- "It appeared in Kitvei HaKodesh": the duplicate database's books are not loaded (duplicateSlug), so if books showed up there they probably came from the first (winning) database or from the official library. This needs the reporter's exact steps. NEEDS REPORT if the coordinator wants it explained.
- The Menachem editor (footnote links, folders with subfolders) is an external tool (OrechMenachemPy), not this app.
