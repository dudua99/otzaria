# round29 (owner, 29.12.2026): issues one by one; speed and code structure in few big PRs

Owner's words: "for every problem its own PR, never mix two problems. Speed and code quality: as many commits as possible to document the changes, but in as few PRs as possible. Also work on a correct division of the code: split long files into several short, focused and more abstract files. After every split it is mandatory to check that nothing broke and no call got lost. Show me every change in a table."

- Issue rows: one branch = one issue. Found a second bug on the way? Write it in VERDICT under "found on the way", do not fix it.
- `split29*` and `perf29*` rows: you push a branch only. The coordinator joins all split branches into ONE PR and all perf branches into ONE PR. So keep every commit self-contained (analyze clean, tests pass), so that one commit can be left out.
- Every split/perf unit writes `TABLE.tsv` in its prbody (UTF-8, header line). The owner reads it, so the text is in plain Hebrew.
- Persist as you go: push after every commit, heartbeat as in WORKER.md. No process may outlive your run.

## split29 rules
**Which files:** only those in your row. No open PR touched them on 29.12. Check again before you start and at the end (`git merge-tree` with the heads of the open PRs you can fetch); a file that got an open PR meanwhile is skipped and named in the VERDICT. Never touch files of #8342 #8345 #8346 (yom-chadash's splits) or of any other open PR.

**How to divide:**
1. First read the whole file and write down its responsibilities. Each new file has one subject and a name that says it (not `_part2`, `_helpers`, `_utils`).
2. Prefer REAL separate Dart files with their own imports, for everything that needs no private access: models, pure functions, standalone widgets, dialogs, painters, constants. A private name that must become visible to a sibling file is allowed only if it stays inside the feature folder; give it a clear name, and list every rename in the VERDICT.
3. `part` / private `extension` only when the code really shares private state of one class. No artificial interfaces, base classes, wrappers or barrel files: "more abstract" means a clear boundary, not more layers.
4. Target: files of about 300-800 lines. Do not cut a unit that belongs together just to reach a number. A file that is long but is one subject: leave it, say why.
5. The public import path stays valid. Callers change only when they get a better, direct import and no open PR touches them; otherwise the old file exports the moved public names.
6. MOVE ONLY. No logic change, no "small improvement", no reordering inside a class, comments move with their code. A real bug or duplicate found on the way → list it, do not fix.
7. Update what names the path: `tool/ui_lint/baseline.json` (move the entries, the total must not grow), workflows' `paths`, docs, tools, and tests that read the source as text (`File('lib/...').readAsStringSync()`).
8. Test files are split only if your row says so.

**Commits:** one commit per extracted file (Hebrew subject: what moved and from where). Never one commit for a whole big file.

**Proof, all mandatory, all in VERDICT.md:**
1. `python3 scripts/split_check.py upstream/dev HEAD` from cloud-notes: MISSING code 0 and names gone 0. Every ADDED/MISSING line that remains (a prefix like `ClassName.` for a static call, a rename) is listed and explained. Paste the summary lines.
2. No call lost: `git grep` every moved public name before and after; the counts of references in lib + test must be equal (except import lines). Overrides, `part of`, conditional imports, `@visibleForTesting`, plugin/JS bridge names given as strings: check separately.
3. `flutter analyze` clean, `dart format`, ui_lint without new entries.
4. The full `flutter test` on the branch and on upstream/dev, in shards that do not depend on each other: same counts, same failures.
5. The app starts and the touched screens open: one run under Xvfb in Linux with no FLUTTER ERROR (log only, never open a picture).
6. Startup: no new import may pull a heavy library into `main.dart`'s path.

`TABLE.tsv` columns: `קובץ מקורי`, `שורות לפני`, `שורות אחרי`, `קובץ חדש`, `שורות`, `מה עבר לשם`, `commit`.
VERDICT first line READY / NOT READY, then the branch + sha. An independent QA unit follows and repeats proofs 1-4 with its own eyes on every ADDED line.

## perf29 rules
notes/round24.md + notes/btn.md sections 7-12 are in force (measured, same behaviour, ≥20% of a real user action, count tests, caches need an invalidation story). Different from before: a unit may keep SEVERAL small wins, each with its own two commits (failing count test, change), because they all go into one PR. Below 20% but pure deletion of needless work (a query, a rebuild, a read, a timer nobody needs) with net-negative lines counts too: give the exact count.
`TABLE.tsv` columns: `איפה`, `מה המשתמש עושה`, `לפני`, `אחרי`, `מה השתנה`, `commit`.

### perf29-reg
Speed REGRESSIONS: compare the released 0.9.98.3 with the current upstream/dev on the same machine, library v44, Linux profile: launch, restore of 15 tabs, opening a text book cold/warm, switching tabs, typing in find-ref (30 real queries, letter by letter), typing in the library search, full-text search, opening the commentary panel, scrolling 200 lines. Everything more than 15% slower or with more DB statements/rebuilds in dev → bisect to the PR, fix at the root without losing what that PR gave. Find-ref got many PRs in the last days (#8349 #8344 #8394 #8396 and open #8385 #8437): count the extra lookups per letter.
### perf29-new
Everything merged into dev since 27.12 (`git log --since=2026-12-27 --first-parent`): for every PR that touches lib, what it loads, when, and whether anybody needs it then. Fix what runs for nothing. Skip hunks of open PRs.
### perf29-idle
The app at rest: 15 tabs, 10 minutes, minimized and visible. Every timer, stream, poll, isolate, animation and file watcher that wakes up: who needs it, how often. Remove or stop what nobody needs. Counts of wake-ups, frames and CPU seconds before/after.

## 8411c qa
Independent QA of the second round of prbody/8411b-fix, branch fix/find-ref-mishna-gemara-word-8411 @ 51c0c6984. Own query list, not the writer's: nicknames of books that contain ש"ס / הש"ס / גמרא / משנה (משנה תורה, משנה ברורה, משנת ..., גמרא ...), with and without prefix letters, short forms, order of words. The only allowed differences from dev are the ones the issue asks for. Also: merge with #8385 and #8437 together, run test/find_ref on the merged tree.
## 8442 bug
Text and triage: notes/8442-input.md. On Windows, Ctrl+Tab / Ctrl+Shift+Tab gets stuck on a TEXT book tab after a plugin tab (WebView). #7323 was fixed by #7634 only for page-shape view (`showPageShapeView`). Check in dev what gives the focus back to the app when the tab that opens is a regular text tab, a commentators tab, PDF, search, tool. History first (#7634, #6403, #6648). A widget test that fails on dev with a plugin tab holding the focus. One root fix for all tab kinds rather than one more per-screen request. Line 2 of the VERDICT: `WINDOWS-CHECK: <steps>`, because only a real Windows shows the native focus.
## 8443 scout
Text and triage: notes/8443-input.md. Library v44: links of תוספות on חולין דף קיב ע"א (lines of the daf → commentary "תוספות על חולין"). Three possible causes: missing links in the DB (compare neighbours קיא-קיג, and which other tractates have such holes: a table), the filter of the commentators tab, a wrong selected segment. App bug → fix with a failing test. Data → `LIBRARY:` with the exact rows and which source file produces them (Otzaria/SeforimLibrary, branch otzaria).
