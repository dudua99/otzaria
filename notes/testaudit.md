# Test audit (owner's request 14.12.2026) — 10 Sonnet workers S1..S10, one AREA each

Owner (translated): "Go over the code and check the tests. A pointless test, a test that checks nothing, or a redundant test (because a parallel test checks the same thing) — remove it. A test that checks something but checks it badly — fix it. Refactor tests where it helps. For EVERY test you touch: why it is redundant TODAY or why it does not really check, who uses the tested code today, how it should test, and whether a parallel test checks the same thing. Open PRs for this."
**Owner, 14.12 (update): do NOT research when/where a test started (no git-history archaeology) — only why it is redundant or weak TODAY.**

You are worker **S<k>** and you own ONLY area **ta<k>** (table below). You never edit test files outside your area (you MAY cite a test outside your area as the "parallel test").

| key | area (paths under test/) | files |
|---|---|---|
| ta1 | text_book/ | 313 |
| ta2 | plugins/ EXCEPT plugins/services/ (→ ta12) | 184 |
| ta3 | widgets/, tour/, text_display/, goldens/, helpers/, the top-level test/main_*_test.dart | 252 |
| ta4 | tools/, tool/, release/, installer/, ci/, perf/, unit/, support/, macos/ | 264 |
| ta5 | utils/ only (core/ → ta11) | 149 |
| ta6 | search/ only (the rest → ta13) | 147 |
| ta7 | pdf_book/, printing/, book_common/, tzurat_hadaf/, book_protection/, book_aliases/, divine_names/, bookmarks/, history/ | 266 |
| ta8 | settings/, shortcuts/, theme/, design_system/, navigation/, workspaces/, app_scope/ | 259 |
| ta9 | library/, data_providers/, data/, library_update/, attached_libraries/, empty_library/, migration/, models/ | 294 |
| ta10 | tabs/, reports/, update/, shamor_zachor/, user_content_import/, services/, work_status/ (personal_notes/, app_report/, android_update/ → ta14) | 176 |
| ta11 | core/ (carved from ta5, 14.12 evening) — worker S1 (ta1 is finished) | 141 |
| ta12 | plugins/services/ (carved from ta2) — worker S3 (ta3 is finished) | 121 |
| ta13 | find_ref/, semantic_search/, search_feedback/, indexing/ (carved from ta6) — worker S8 (ta8 is finished) | 150 |
| ta14 | personal_notes/, app_report/, android_update/ (carved from ta10, 14.12 21:30Z) — worker S9 (ta9 is finished) | 130 |

**Re-split 14.12 evening (coordinator):** ta1, ta3 and ta8 are fully audited, so S1/S3/S8 now own ta11/ta12/ta13. A carved area's worker first reads the ledger of the area it came from (`claim/ta5` for ta11, `claim/ta2` for ta12, `claim/ta6` for ta13) and skips every file already listed there; ta2/ta5/ta6 never touch the folders they gave away from now on (files already in their ledger stay theirs, including open batches).

**OWNER 16.12.2026 — test work is limited to THREE agents: T1, T2, T3.** The regular workers do no test work any more (issues only). S1–S10: if you are started, do NOT work — finish immediately.

## T WORKERS (16.12) — read this first if you are T1, T2 or T3
Sections 0–4 below apply to you exactly as to the S workers (setup, DEPTH RULE, ledger, audit verdicts, removal proof, batches → one PR each, BODY.md for maintainers, QA). Each run, in this order:
1. **QA first:** any `prbody/ta<k>-<b>-fix` whose VERDICT is READY and that has no `prbody/ta<k>-<b>-qa` → claim `qa-ta<k>-<b>` and QA it per section 4. (16.12: ta6-3, ta6-4, ta6-5 are waiting.) Also any `-qa` that is NOT READY with a concrete fix request → fix it on the same branch, new commits.
2. **Then audit** the first area of YOUR list that still has unaudited files (compare its ledger `claim/ta<k>` CLAIM.md with the files of the area; take the ledger over: fetch, commit on top, push fast-forward; never rewrite it):
   - T1: ta2, ta4, ta5
   - T2: ta6, ta7, ta10
   - T3: ta11, ta12, ta13, ta14
   When all your areas are done, help with the next unfinished area of another T list (read its ledger first, append to the same ledger).
3. Keep going about 150 minutes (`date -u`), push the ledger, stop. Never two runs on the same ledger: at start, if `claim/ta<k>` was pushed in the last 20 minutes by someone else, take the next area.

## 0. Setup and hard rules
- Setup exactly as the "Setup" paragraph of `FIX.md` on this branch (upstream remote, Flutter version from upstream CI, `flutter pub get`), plus GIT IDENTITY and commit signing from FIX.md. Read AGENTS.md (it overrides everything) — on Linux run tests with `tool/flutter_test_in_ram.sh <args>` instead of `flutter test <args>`.
- No PRs, no GitHub comments, NEVER force-push, NO Co-Authored-By / AI attribution / "🤖" anywhere (commits, BODY.md, files). Hebrew commit subjects and Hebrew BODY.md. Never open or view image files (goldens included); never regenerate goldens.
- **Tests only:** your branches change files under `test/` only — never `lib/`, tools, CI, goldens or pubspec. Code under test that seems dead goes into BODY.md (section below), not into the diff.
- Skip entirely every file listed in `notes/testaudit-openprs.txt` (open upstream PRs edit it — touching it makes conflicts).

**ta14 (14.12 21:30Z):** S9's worker first reads `claim/ta10` and skips every file listed there (and files touched by open PRs, e.g. #7256 in personal_notes/).

**DEPTH RULE (coordinator, 14.12 21:30Z) — read this before anything else.** Runs on 14.12 evening stopped after 5–15 minutes with "automated scan found nothing; ~145 files scan-level only". That is NOT an audit:
- A grep/regex scan (no-assert, isNotNull, duplicate names) only picks the ORDER of reading. It never decides a verdict.
- A file goes into the ledger as `kept` ONLY after you READ EVERY test body in it fully and compared it with the sibling tests of the same lib unit (same folder + any other test file importing the same lib file: `git grep -l "<lib file name>" test/`). Ledger lines that say "scan-level only" / "read by name only" are NOT audited — re-audit those files first.
- Duplicates usually hide ACROSS files (two files testing the same lib function) and in near-identical tests inside long files; look for those specifically.
- Do not end your run while unaudited files remain in your area: check `date -u` against your start time and keep going batch after batch until about 150 minutes have passed (then push the ledger and stop). Ending early with files left is a failed run.
- Untracked build files (.dart_tool/, platform folders) from `flutter pub get` are expected — ignore the stop hook about them; never commit them.

## 1. Ledger (your claim branch = your progress file)
Your claim branch is `claim/ta<k>`. It is yours only — take it over whatever its age (fetch it, commit on top, push fast-forward; if missing, create it as an orphan commit). Its `CLAIM.md` holds: start time, and the LEDGER — one line per test FILE you audited: `<path> | kept | batch ta<k>-<b> | skipped(open PR)`. Read it first and continue where the last run stopped; never re-audit a file already in the ledger. Push the ledger after every batch and before stopping.

## 2. Audit — every test case (`test(` / `testWidgets(` / `group(`) in the file
Decide ONE verdict per test, with evidence:
- **KEEP** — real behavior, assertions that would fail if the behavior broke. (Most tests. Do not churn good tests.)
- **REMOVE-NOOP** — checks nothing: no `expect`/verify; `expect(true, isTrue)`; asserts only what the test itself just set (field of a plain data object it constructed, a mock's stubbed return); pumps a widget and only finds that same widget again with no logic in between; catches the exception it should detect and passes anyway.
- **REMOVE-DUP** — another test exercises the same code path with the same kind of input and equal-or-stronger assertions. Name it (`path:line`). Keep the stronger one; if each has a unique assertion, MERGE them into one test (that is a REFACTOR, not a removal).
- **FIX-WEAK** — tests real behavior but would not catch a break: only `isNotNull`/type/`isNotEmpty` where the exact value is known; `findsWidgets` where the count matters; asserting before async work finished (missing pump/settle/await); timing-based flakiness; wrong subject (asserts on a fake instead of the real code). **Proof required (mutation check):** in a scratch copy of lib (git worktree; `git stash` forbidden), break the behavior with a one-line mutation → the OLD test still PASSES and the NEW test FAILS; restore. Put the mutation in the table.
- **REFACTOR** — near-identical copies → one table-driven test or a shared helper. Every input/expected pair is preserved; no assertion is lost.

**Removal proof (coordinator, 14.12 — QA already caught two wrong removals: a fallback test and a performance guard of a fast path):** before ANY removal (NOOP or DUP), mutate the lib behavior the test touches (one line, scratch worktree) and run the REMAINING tests: if none fails, the test was NOT redundant → it stays (or FIX-WEAK). Performance / timing tests that guard a fast path or a cache are not "clock tests that check nothing" — keep them unless they are proven flaky (failing runs on unchanged dev) and another test guards the same path. Put the mutation and the remaining test that caught it in the table row.

**Name vs input (coordinator, 14.12):** if a test's NAME promises a behavior that really exists in lib (a fallback, an edge case, an error path) but its input does not exercise it, it is FIX-WEAK (make the input match the name, prove with a mutation), NEVER REMOVE-DUP — even if its current assertion duplicates another test.

Protected — never REMOVE, only FIX-WEAK or merge:
- a test whose name/group carries an issue tag (`issue #NNN`, `#NNN`): regression tests are run by a bot per closed issue. If two such tests are true duplicates, keep one and put ALL their issue tags in the kept test's name.
- enforcement/meta tests (ui_lint_test.dart, anything listed in CI_ENFORCEMENT.md, tests that scan the repo sources, l10n catalog tests), `test/design_system/contracts/`, `testResponsive` scenes (AGENTS.md requires them), goldens.
- helpers/fakes/fixtures used by other test files (`git grep` before deleting any helper).

For EVERY test that is not KEEP, collect (this is the owner's explicit requirement):
(No origin/history research — the owner said it is unnecessary.)
1. **Who uses the tested code today** — `git grep -n '<symbol>' -- lib/` (production callers, count + main one). No production caller → also list it under "קוד מת".
2. **Why** it is redundant TODAY / checks nothing / checks badly — concrete (quote the weak line).
3. **Parallel test** — `path:line` + name, or "אין".
4. **How it should test** (for FIX-WEAK / REFACTOR) and what you did.

## 3. Batches → one PR each
- **Many small PRs (owner, 14.12: "orderly commits so that if something breaks we know where it started, and several separate PRs").** A batch = ONE folder (one directory, e.g. `test/text_book/view/`), at most ~15 non-KEEP tests or ~400 changed lines; a bigger folder is split into several batches by file. Key `ta<k>-<b>` (b = 1, 2, 3 … continue the ledger's numbering). Branch `test/audit-<folder-slug>-ta<k>-<b>` from CURRENT upstream/dev (independent of your other batches — a later batch never touches files of an earlier one).
- **Commits: ONE test file × ONE kind per commit** — never mix two files or two kinds in a commit, so any failure can be traced to (and reverted by) exactly one commit. Subject (Hebrew): `בדיקות <path under test/>: <kind> (<n>)`, kind ∈ `הסרת בדיקות שלא בודקות דבר` / `הסרת כפילות` / `חיזוק בדיקה חלשה` / `איחוד בדיקות חוזרות`. Body: one line per test — name — why (today) — parallel test path:line (or the mutation for a strengthening). After EVERY commit run that file's tests: each commit must leave them green (`git rebase -x` is not needed — just run before committing). In BODY.md give every table row the short SHA of its commit.
- Verification (exact numbers into BODY.md):
  a. Every touched test file plus every other test file in the same folders: run on the branch AND on base (`git worktree add ../base upstream/dev`) — pass/fail/skip counts. Difference = exactly the removed test cases; zero new failures.
  b. Coverage: `tool/flutter_test_in_ram.sh --coverage <those folders>` on base and on branch; compare `coverage/lcov.info` for the lib files your changed tests exercised. A lib line covered on base but not on branch must be justified in BODY.md (e.g. only the no-op test executed it and asserted nothing about it) — otherwise keep or move a real assertion so it stays covered.
  c. `dart analyze` + `dart format --set-exit-if-changed` on touched files (watch unused imports after removals).
     ‼ FORMAT (14.12, PR #7363): `dart format` covers the WHOLE file you touched. If it reformats lines you did not change (dev has unformatted code), KEEP it as a separate commit ("פורמט: dart format על <file>") — NEVER revert it. CI 'Reporting QA' (and other gates) run `dart format` on every changed Dart file and fail on any diff; reverting the formatter's changes is exactly what failed #7363. Before the result, the whole touched file must pass `dart format --output=none --set-exit-if-changed` at the branch head.
  d. `git diff --stat upstream/dev...HEAD` shows only test/ files; no file from notes/testaudit-openprs.txt; every `issue #NNN` tag that appears in removed lines still exists in the branch.
- `git push origin <branch>`, then the result branch `prbody/ta<k>-<b>-fix` (orphan; BODY.md + VERDICT.md, exactly like FIX.md OUTPUT).
- **BODY.md** (Hebrew, it becomes the PR body): what was checked (folders, number of files and tests audited, counts per verdict); the table
  `| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |`
  then `## קוד מת (לא שונה ב-PR הזה)` if any (symbol, evidence, its tests), `## בדיקות` (base vs branch counts, coverage comparison, analyze/format), the line `<!-- SUITE -->`. No "Closes" (there is no issue). No AI attribution.
- **BODY.md is read by the Otzaria maintainers, not by us (coordinator, 14.12):** no internal keys or jargon — never write ta<k>, batch numbers, "area", "ledger", `notes/…` paths, "testaudit-openprs", or the English verdict labels (KEEP / REMOVE-NOOP / REMOVE-DUP / FIX-WEAK / REFACTOR); say it in plain Hebrew (נשארה / הוסרה — לא בודקת דבר / הוסרה — כפילות של … / חוזקה / אוחדה). Open with "## מה השתנה" (which file(s), how many tests changed and how). Keep the table, the mutation proof and "## בדיקות". If one commit undid another, say only the net change.
- **VERDICT.md**: first line `READY` or `NOT READY`; then ≤25 Hebrew lines — branch + head SHA, PR title (Hebrew, e.g. `בדיקות <folder>: הסרת כפולות וחיזוק בדיקות חלשות`), counts, anything the coordinator must decide.
- If a whole batch ends with only KEEP verdicts, push no branch — just record the files in the ledger.
- Then continue with the next batch of your area. Stop after about 3 hours (push ledger first). The coordinator relaunches you to continue.

## 4. QA of a test-audit result (for the regular workers: `prbody/ta*-fix` READY without `-qa`)
Claim `qa-ta<k>-<b>`; QA.md applies EXCEPT its step 1 (there is no bug to reproduce). Instead:
1. Every REMOVE row: read the removed test and the cited parallel test; confirm the parallel test runs the same code path with equal-or-stronger assertions, or (NOOP) that the removed test really asserted nothing. For at least 3 removals (all if fewer): mutate the lib behavior the removed test claimed to cover and show the REMAINING suite still fails.
2. Every FIX-WEAK row: repeat the stated mutation — old test passes, new test fails.
3. The "who uses it today" and parallel-test columns are true (spot-check with git grep).
4. Only test/ changed; no file from notes/testaudit-openprs.txt; issue tags preserved; counts and coverage claims reproduce; analyze/format clean.
Fix by NEW commits (e.g. restore a wrongly removed test) or `NOT READY` with reasons. Output `prbody/ta<k>-<b>-qa` (BODY.md + VERDICT.md) as QA.md says.
