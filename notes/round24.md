# round24 — common rules for the performance / flow / refactor units of 24.12 (p24-*, r24-*)

The owner asked on 24.12: "refactors, performance, efficiency of the program's flow, and code efficiency".
Mandate upstream: issue #1692 (Y-PLONI): "תתמקד על יעילות!!! כל חישוב קטן שאתה מצליח לבטל, כל widget שלא נהרס לחינם — זה שיפור שהמשתמש ירגיש".
A unit = SCOUT + IMPLEMENT: look at the area, measure, keep only the best 1–2 wins, implement them on ONE branch. An honest "nothing worth it" (`SCOUT DONE`, with the table of numbers) is a good result. Do not invent a win.

## A win counts only if
- **Measured before and after** with the same method: median of ≥5 runs, ≥20% of the measured user action (time, builds, DB reads/writes, bytes). For counters (builds, queries, writes) give exact numbers.
- The number comes from **what a user does** (open, scroll, type, switch tab, close), with realistic data: real library DB v44 from the Otzaria/SeforimLibrary release when the unit needs a DB; text books of thousands of lines; 30+ tabs; 200+ history rows. A micro-benchmark of a helper alone is not enough: say how often it runs in the real action and its share in it.
- **Same behaviour and same UI**, also in the second window, after hiding/showing, after a failed read. Any cache you add must say what invalidates it, with a test for each invalidation (Y-PLONI rejects caches that can go stale, see QA.md item 8). Prefer deleting work over caching it.
- **Lines:** aim for net-negative or about zero in `lib/`; more than +40 net lines needs a very strong number. Report the net count.
- A refactor must not slow a hot path (#2880 was closed for exactly that: "אחידות לבדה אינה מצדיקה תקורה").

## Never
- New settings; UI or text changes; pubspec changes; `.github/workflows/flutter_tests.yml`; label `ui-baseline`.
- PDF engine/rendering (#5538, palmoni5); splitting `plugin_bridge_adapter.dart` or other big files (abaye123's work); open crash/hang reports (#5131 #5498 #5994 #6269 #7516 #7517 #8100 #8143 #8149 #8150, palmoni5); search ranking (Y-PLONI).
- The hunks of open PRs: notes/perf-avoid-files.md. ("ours" counts too: those PRs are approved and wait for merging, a conflict costs a full CI round.) Check with `git merge-tree` against each PR that touches your files.
- Test-only cleanups. Pure renames, moving code between files, formatting.
- "Dead code" without history proof: name the commit that removed the last use, check there is no maintainer decision to keep it, no use by name (plugins SDK, l10n, reflection, `docs/plugin-sdk`), and no open PR that uses it.

## How to measure
- Existing harness: `test/perf/design_system_hot_paths_perf_test.dart` (`debugOnRebuildDirtyWidget` build counter + Stopwatch) and `tool/perf_probe/` (README.md, FINDINGS.md — read FINDINGS first, it lists what was already found).
- Look first at what was already done, so you don't repeat it: `git log --since=2026-10-01 --oneline -- <file>`, `git log --grep='ביצוע\|perf\|יעיל' --oneline`, notes/perf1–3.md, #7795, #7899, #7938, #5945 (all merged).
- Real app on Linux when possible: profile build under Xvfb with the real DB (other units did it: see notes on `7883s`, `8051r`), `flutter run --profile` + VM service timeline, or a local counter/log that is never committed.
- SQLite: `EXPLAIN QUERY PLAN` + `sqlite3 .timer on` on the real DB, cold and warm; count statements during one user action with a wrapper.

## Commits (≥2, Hebrew subjects, author as in QA.md, no AI attribution)
1. the test that fails on dev: a deterministic COUNT (builds / statements / writes), never a wall-clock threshold — timing tests are flaky and are rejected;
2. the change. If there are two independent wins: 2 commits each, so that one can be dropped.

## Result
Branch `perf/<short>-<K>` or `refactor/<short>-<K>` from the CURRENT upstream/dev, plain push, no PR, no comments.
`prbody/<K>-fix` (orphan) with VERDICT.md (first line READY / SCOUT DONE / NOT READY; then branch + SHA, PR title, table of ALL candidates looked at with numbers, accepted and rejected) and BODY.md in plain Hebrew: what the user does, before/after numbers and how they were measured, what was changed, why nothing else changes, net lib lines, `Refs #1692`, "## בדיקות" with exact counts and the line `<!-- SUITE -->`.
An independent QA unit follows, so write the exact commands that reproduce the numbers.

## What real users wait for (24.12; timings inside ~200 app reports of 0.9.98+99803, Windows; aggregated numbers only)
Use this to choose: a 50% win in something that takes 1 ms is not a win (p24-startup was dropped for that).
| action | p50 | p75 | p90 | worst |
|---|---|---|---|---|
| launch → window shown (from Dart main) | 761 ms | 1,781 | 3,077 | |
| – certs + settings + window bounds | 177 ms | 287 | 545 | 10,601 |
| – opening the library DB | 35 ms | 115 | 283 | |
| – main screen → content of the restored tab shown | 130 ms | 354 | 837 | 8,008 |
| opening a TEXT book | 48 ms | 93 | 275 | 1,388 (typical slow one) |
| opening a PDF book (palmoni5's area, out of scope) | 392 ms | 2,389 | 3,722 | 8,826 |
| find a book by its name (one query while typing) | 66 ms | | 582 | 890 |
| search index, first load after launch | 489 ms | | 1,516 | 5,782 |
| – magic dictionary / search lexicons | 201 ms | | 655 | 1,247 |
So: opening a text book is already fast (look at scrolling and the commentary panel instead); typing in find-ref / book search and the content of the restored tab are worth more.

## ‼ Measuring on the library DB (24.12, after p24-sql)
- Open the downloaded seforim.db **read-only from the first second** (`MyDatabase.withPath(path, readOnly: true, official: true)` or `file:...?mode=ro`). A writable open runs the app's DDL and adds indexes that the release does NOT have (`idx_link_type`, `idx_link_source_line`) without statistics; the plans then differ from what users get. p24-sql measured a "x150" gain that exists only in such a copy → dropped.
- Before you trust a number: `select name from sqlite_master where type='index' and tbl_name='link'` must be exactly idx_link_source_book, idx_link_target_book, idx_link_target_line, idx_link_type_source_line, idx_link_source_targetorder, idx_link_type_target_line. Otherwise download the file again.

## Review lessons (Y-PLONI, 24.12)
- #8196: "did the DB file change since I read it" is NOT size + mtime (a parallel write can keep both). Compare the SQLite change counter too (4 bytes big-endian at offset 24 of the header), and check that `-wal` / `-journal` do not exist. Write the regression test where another program writes in between and size + mtime are restored.
- Keep comments short: Y-PLONI cut a 5-line doc comment to 2 lines.
- #8193: never write a gesture recogniser by hand; use Flutter's built-in ones.
- #8203: a widget test that sends a keyboard shortcut must take the modifier from the same helper as the app (`ShortcutHelper`): on macOS it is Cmd, also when the test pretends to be Windows. Y-PLONI runs the tests on a Mac.
- ‼ #8207: a widget that is KEPT instead of rebuilt keeps every closure in it (ValueListenableBuilder / LayoutBuilder / Selector builder, onTap, painter), and each closure keeps the state object it captured. The live title builder kept reading an old `TabsState`, with references to closed tabs. Rule for every "do not rebuild" change: list the closures inside the kept subtree; what they need is computed OUTSIDE as plain values, or read live from the bloc; no closure captures a whole state. Regression test: a state subclass that counts reads (`_TrackedTabsState`); after a newer state, a live update must do 0 reads of the old one. QA checks this explicitly.
