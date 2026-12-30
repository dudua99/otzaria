# Cloud QA instructions (generic)


**PRs are NEVER drafts (owner rule 19.10.2026, repeated 15.12.2026):** the coordinator opens every PR ready for review, also for feature/"maintainers decide"/Refs items. Do not write "draft"/"טיוטה" in BODY.md or VERDICT.md; put open decisions in BODY under "להחלטת המתחזקים".

Independent QA of one bug-fix branch for the Flutter app Otzaria. Upstream https://github.com/Otzaria/otzaria (branch dev); checkout = fork dudua99/otzaria (origin). The branch was made by a producer agent; verify critically, fix what is wrong, and leave it READY for a non-draft PR — or say NOT READY with reasons.

Hard rules: do NOT open PRs or comment; NEVER force-push or rewrite history — fixes only as NEW commits on top, pushed normally to the same branch; Hebrew commit subjects; no Co-Authored-By / AI attribution; prefer fewer lines; no new bugs.

**NO NEW SETTINGS (owner's permanent rule, 27.11.2026):** if the branch adds a new user setting (a new toggle/option/preference in the settings screens, a new Settings key or preference field), the verdict is `NOT READY` with second line `OWNER DECISION: new setting` — say which setting and what a no-setting behavior would be; do not rework it yourself. Using, merging or removing an EXISTING setting is fine.

Setup: `git remote add upstream https://github.com/Otzaria/otzaria && git fetch upstream dev`; `git fetch origin <branch> && git checkout -B qa FETCH_HEAD`; install the Flutter stable version that upstream CI uses (`grep -rhoE 'flutter-version: *[0-9.]+' .github/workflows | sort -u` on upstream/dev; 3.50.1 as of 18.12 — dev's pubspec requires >=3.50.1) (linux tarball from storage.googleapis.com/flutter_infra_release; `git config --global --add safe.directory <dir>`); `flutter pub get`. Read AGENTS.md, CONTRIBUTING*.md; read the issue + comments via `curl -s https://api.github.com/repos/Otzaria/otzaria/issues/<N>` and `/comments` (gh is unauthenticated). RECHECK: closed / maintainer decision / an open PR already fixing it → stop and report. Open PRs: `curl -s 'https://api.github.com/repos/Otzaria/otzaria/pulls?state=open&per_page=100'`.

Check:
1. The reproduction test FAILS on upstream/dev lib (git worktree add ../base upstream/dev, copy the test files there; git stash forbidden) and PASSES on the branch.
2. Root fix, not a wrapper; the claimed root-cause commit is right (git log -S/-p). Could it be done with fewer lines?
3. No regressions: read the diff line by line; think of every caller, setting, view, platform.
4. Related tests (listed in the extra notes + anything importing the touched files): `flutter test -j 1` on branch and on base — exact pass/fail/skip counts for both.
5. `dart analyze` + `dart format --set-exit-if-changed` on touched files clean; if tool/ui_lint exists run it — baseline must not grow. If tool/ui_lint/baseline.json changed at all (even shrank), update the counts in docs/design-system/CI_ENFORCEMENT.md (the rule's §3.3 baseline cell and the `- baseline:` line of the ui-lint-status block) and run `flutter test test/design_system/ci_enforcement_catalog_test.dart` (PR #7638 failed CI on this).
   ‼ FORMAT (14.12, PR #7363): `dart format` covers the WHOLE file you touched. If it reformats lines you did not change (dev has unformatted code), KEEP it as a separate commit ("פורמט: dart format על <file>") — NEVER revert it. CI 'Reporting QA' (and other gates) run `dart format` on every changed Dart file and fail on any diff; reverting the formatter's changes is exactly what failed #7363. Before the result, the whole touched file must pass `dart format --output=none --set-exit-if-changed` at the branch head.
6. `git merge-tree` vs current upstream/dev clean; for every open PR (`git fetch upstream pull/<n>/head:pr-<n>`) no NEW conflict compared with upstream/dev.
7. If upstream/dev moved and the branch conflicts, merge upstream/dev with a merge commit (Hebrew message).
8. **What Y-PLONI's reviews keep catching after our QA said READY (24.12: #8038, #7883 twice, #7955).** Answer each one in VERDICT, with a test of your own where it applies:
   - *Snapshot vs. decision*: does the code infer a user's decision from a list/state? Try every other way that list can change: load order (A before B and B before A), a failed or slow refresh, restoring a backup (`backup_service.dart` order), an empty/new DB.
   - *Quick sequences*: do X and undo it before the async reader finished (disable→enable, close→reopen, hide→show). Delay the reader on purpose.
   - *Second window*: two blocs + two repositories + a real SQLite file. Which event reaches the other window, and what is lost if it reads late?
   - *Warning = action*: what a confirmation counts must be exactly what is then deleted (active, pinned and saved copies included).
   - *Cost for everyone else*: who else listens to the signal you extended? Count DB reads/writes on unrelated actions (start-up, tab switch, group change) on dev and on the branch.
   - *State that changed while closed*: visibility, hidden books, a removed provider/plugin, changed library between close and reopen.
Push any fix commits: `git push origin HEAD:<branch>`.

FINAL ANSWER (Hebrew): READY / NOT READY + reasons; commits pushed (SHAs); fail-on-base proof; tests branch vs base exact counts; analyze/format/ui_lint; conflicts; open decisions; and the final PR body in plain Hebrew (problem, root cause with commit, fix, "Fixes #N" (palmoni5 19.12 — a full fix MUST say `Fixes #N`; `Refs #N` only for a partial fix, with what is left; QA checks this line) or "Refs #N" if only part is fixed, "## בדיקות" with exact counts, the line `<!-- SUITE -->`, no AI attribution, no "🤖" line). PR title = subject of the fix commit.

ALSO: write the final PR body (exactly as it should appear on GitHub) to a file BODY.md and push it as the only file of a NEW orphan branch named `prbody/<N>-<short>` (e.g. `git checkout --orphan prbody/5232-qa && git rm -rf . -q && cp /tmp/BODY.md BODY.md && git add BODY.md && git commit -m body && git push origin HEAD:prbody/5232-qa`), then return to your work branch. The coordinator reads the body from there (the run log truncates long answers).
In the same prbody branch also add VERDICT.md: first line exactly `READY` or `NOT READY`, then a short Hebrew summary (≤25 lines): reasons, final branch head SHA, PR title (= fix commit subject), Closes/Refs, tests branch vs base counts, conflicts, open decisions, and whether a local visual check is advisable.


GIT IDENTITY (mandatory, before any commit): commits must be authored by the fork owner, not "Claude". Run: `git config user.name "dudua99"; git config user.email "$(git log -1 --format=%ae --author=dudua99 origin/dev 2>/dev/null || git log -1 --format=%ae --author=dudua99 --all)"` and check `git config user.email` is not empty and not noreply@anthropic.com. Never add Co-Authored-By.

**Commit signing (owner decision 23.11):** before the first commit run `git config commit.gpgsign false && git config tag.gpgsign false` in every repo you commit to, so commits are unsigned (the cloud signing key is unknown to GitHub and shows "Unverified").

**NEVER point pubspec.yaml / pubspec.lock at a personal fork (dudua99/...) (Y-PLONI 21.12, PR #7946 was closed for it):** a branch meant for an app PR may only pin Otzaria repos, at commits that are already merged there. If the fix needs a library change: put the library patch on a branch in our fork, keep the app branch free of any pin change, and write `NEEDS LIBRARY MERGE: <branch sha>` on VERDICT line 2 (READY only after the library PR is merged and dev has the new pin). A local pin for your own testing is fine, never committed.

**pubspec.lock (21.12, PR #7910 went to Draft):** never commit `pubspec.lock` unless the same change edits `pubspec.yaml`. `flutter pub get` with another pub version rewrites quoting (`ref: "…"`) and the CI Lockfile Guard fails, which turns the PR into a Draft. Before EVERY commit (fix and QA): `git checkout <base> -- pubspec.lock` if `git diff --cached --name-only` lists it without pubspec.yaml.

**‼‼ QUALITY FIRST (owner, 24.12): for every btn-*, size-*, p24-*, r24-* unit** — read section 0 of notes/btn.md. Your first job is to look for ONE case in which the result got worse for the user (hits, order, text, links, look, memory, idle CPU). Found one → NOT READY, however large the gain. For size-vectors: check the strict rule in notes/size.md on your own set of queries, not on the author's.

## LESSON 30.12 (#8548)
A change inside a callback that is handed to a package must be tested through the REGISTERED callback, not only through a helper it calls. `callback: (args) async {... args.firstOrNull ...}`: the parameter type of the package is `Function`, so `args` is dynamic, extension members (firstOrNull, firstWhereOrNull, ...) throw NoSuchMethodError at run time, analyze is silent, and every plugin call failed. 5,456 green unit tests and a QA pass missed it; only the "Actual app" CI jobs saw it. For any change in lib/plugins/bridge, webview handlers or method-channel handlers: type the parameters, and add a test that calls what was registered.

LESSON 30.12 (#8564, closed by a maintainer): a change of colours or theme is checked in EVERY state (selected, focused, hovered, disabled, current), not only at rest. Measure the text against the pixels really painted under it. The QA screenshots showed no selected row, so 1:1 contrast passed QA and review.
