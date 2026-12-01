# heRef double space in complex Sefaria books — FIX + FULL BUILD + DELTA (1.12)

Library-wide heRef bug in Otzaria/SeforimLibrary (the generator of seforim.db). Maintainer requirement for every library change: "build the library locally and a delta against the last library version, to make sure nothing broke".

Rules: Do NOT open PRs, issues or comments anywhere. Push ONLY (a) result branches named below to dudua99/otzaria (remote origin of your checkout), (b) the fix branch to https://github.com/dudua99/SeforimLibrary (fork; if pushing there is not possible, ship the commits as `git format-patch` files in the result branch). Never force-push. No AI attribution anywhere. Git identity dudua99 / 99@9900.co.il, commit.gpgsign false. Never view images. NEVER end your turn while anything is running (the container is suspended ~15 min after your turn ends): use FOREGROUND waits of at most ~9.5 min each until everything is finished and pushed. Heartbeat every 30 min = a NEW commit of PROGRESS.md on orphan branch prbody/heref-space-progress.

## The bug (verified on seforim.db v41)
1,263,134 `line` rows (about 20% of all heRefs, 696 books, ALL from Sefaria) have a double space after a comma, e.g. `משנה ברורה,  רמג, א`, `מדרש אגדה, בראשית,  א, א, א`, `טור, אורח חיים,  א, א`. 108 more rows have a double space elsewhere (leave those; report what they are).

Root cause: `generator/sefariasqlite/src/jvmMain/kotlin/.../sefariasqlite/SefariaBookPayloadReader.kt`, `processNode`, leaf branch (~line 826-827 on branch `otzaria` @ 5e194585):
```
refPrefix = "$refPrefix ",
heRefPrefix = "$heRefPrefix ",
```
The complex-schema prefix always already ends with ", " (book title + ", " + optional node titles + ", "), so the extra space doubles it; `recursiveSections` then appends `letter + ", "`. The simple-schema path passes `"$bookHeTitle, "` without the extra space — palmoni5 fixed that path in 4e286b9f ("comma after the book title in simple-schema heRefs"); read that commit: it kept the manual-links data files untouched by routing both spellings through `legacyHeRefKey` (manuallinks/SefariaCorpusIndex.kt). The code has carried the double space since it was imported (blame: ab97817f, 2.1.2026) — not a regression.

## Scope of the fix (Hebrew heRef ONLY)
- Change ONLY `heRefPrefix` (line 827). Do NOT change the English `refPrefix` (line 826): `ref` is a key for the Linker (LinkerSidecar `entry.ref`, `canonicalCitation(it.ref)` in GenerateLinkerLinks) — changing it would change Linker inputs. Verify that claim and say so in the report.
- Consumers keyed by the old raw heRef with the double space must keep resolving, WITHOUT rewriting their data files (same approach as 4e286b9f) — normalize both the stored key and the lookup through one small shared helper (e.g. collapse ",  " -> ", "):
  - `legacyHeRefKey` (manual links heRef_2 from otzaria-library links files),
  - `SefariaTurSeifMarkers` (resources/tur_seifim.tsv: 11,233 rows keyed `טור, אורח חיים,  א, א`; `pointsByRef[heRef]`),
  - `SefariaCuratedCommentaryLinks` (resources/curated_commentary_links.tsv, 1 row `מאירי על חולין,  צו., ג`; `byHeRef`),
  - grep the whole repo (all modules, resources, tests, scripts, .github) for any other place that matches raw heRef strings or parses ", " levels (SynthesizeSeifimAltTocPostProcess.seifOfHeRef, InheritChaptersAltTocPostProcess.parseHeRefAmud, line_ref building, divine-name overrides, alt TOC, line_dh overrides, corrected_link_citations.tsv, link source corrections, Linker sidecar heRef column) and decide case by case; report each.
- The app (Otzaria/otzaria dev) matches refs through `lib/utils/text/ref_key.dart` (canonical keys, whitespace-insensitive — verify with generator/common ref_key_fixtures.json) and stores heRef in bookmarks only as a display label; confirm nothing in the app or in otzaria-library depends on the double space.

## Commits (on a branch `fix/heref-double-space` from upstream `otzaria` head; `git remote add upstream https://github.com/Otzaria/SeforimLibrary`)
1. Tests that FAIL before the fix: (a) a complex-schema book (reuse an existing reader test fixture, e.g. the ones 4e286b9f touched: SefariaKeterMalkhutTest / SefariaResponsaTocTest, or a minimal inline schema) yields `Title, Node, א, ב` with single spaces; (b) legacyHeRefKey maps the double-space and single-space spellings to one key; (c) Tur seif markers are still applied for the single-space heRef while the resource keeps the old spelling; (d) a curated commentary link with the old spelling still resolves.
2. The fix. Update existing tests that asserted the double-space READER OUTPUT; leave tests whose double spaces are unrelated text.
Run `./gradlew` jvmTest for every module the change touches (with the environment workarounds below) and report exact counts before/after.

## Full build + delta
Environment workarounds exactly as recorded in `git show origin/prbody/lib-2911-progress:PROGRESS.md`, `git show origin/cloud-notes:LIB_BUILD_RESUME2.md` and the workarounds section of `git show origin/prbody/libdata-2611-delta:VERDICT.md` (Maven Central mirror; Android targets removed + Stable stub; args(persistDb); generatorHeap=8g; -PinMemoryDb=false; --max-workers=2; JDK Temurin 25; acronymizer release that was latest when v41 was built; lexical.db).
- v1 = untouched v41 inputs (https://github.com/Otzaria/SeforimLibrary/releases/download/v41-20261126162443/build_provenance.json: SeforimLibrary adb91b28, Sefaria 2026-11-26_17-15-45846886986-1, otzaria tag library-links-45855761113-1-b51a108cbb20, ForDB fordb-sha256-a2500c01…; verify every sha256). Sanity: books/lines = v41 library_stats.json.
- v2 = same inputs, code adb91b28 + cherry-pick of your fix commits (report if they apply cleanly). Seed with v1's buildstate.
- `:generator-common:compressLineContent` on each DB, then `:generator-common:producePatchAndVerify -PprevDb=<v1> -PnewDb=<v2> -Pout=patch.db -PfromVersion=1 -PtoVersion=2`; count rows of every upsert_/delete_ table.
- EXPECTED: only `line.heRef` changes, and every changed heRef equals the old one with ",  " -> ", " (check ALL rows by SQL, report counts per book for the top 20 and the total; it should be ~1,263,134). NOTHING else: no line ids, line_ref keys, toc, content (Tur seif markers unchanged), links (curated + manual + Sefaria), line_dh, alt toc. Any other row is a finding — explain it.
- Also diff the Linker sidecar files of v1 and v2: only the heRef column may differ. Read LinkerToOtzaria (https://github.com/Otzaria/LinkerToOtzaria) to say whether a heRef-only sidecar change makes the incremental relink re-run books (and how many), and report it.

## Output
Orphan branch `prbody/heref-space-delta`: VERDICT.md (first line READY or NOT READY; inputs; durations; per-table counts; the heRef check; Linker impact; every consumer and how it was handled; jvmTest counts), DELTA.md (per-table counts, 30 sample heRef changes, top-20 books), BODY.md (Hebrew PR body for the SeforimLibrary maintainers: what was wrong, root cause, why only heRef, how old spellings keep resolving, what the delta shows, Linker impact; no AI attribution), and patches/ (format-patch of the fix branch). Final answer in Hebrew, short.
