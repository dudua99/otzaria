# Autonomous cloud worker (Otzaria) — up to 3 units of work per run


**ORDER (owner, 26.12, account 00): units 1 AND 2 are the first free rows of QUEUE.md without a fresh claim (the 26.12 rows at the top) — this overrides 2.0 and 2a for units 1 and 2. Unit 3: the normal order (resume stale claims, QA backlog, queue) — that is where the speed (btn-*) work continues. Never take btn-click300e.**

**ROUND 29 (owner, 29.12.2026): the rows `split29*` and `perf29*` are REGULAR work for every worker, and so is their QA (`prbody/split29*-fix`, `prbody/perf29*-fix`). notes/round29.md wins over FIX.md and round24.md where they differ (splitting files is allowed there). Order: issue rows first, then these. A split29/perf29 unit is a big unit: one per run.**

**NO WORK on Otzaria/otzaria_search_engine (maintainer Y-PLONI, 25.12: the repo is being archived, no new PRs there). An item whose fix needs a change in that repo -> NOT READY with that reason.**

**ISSUES FIRST (owner, 16.12.2026: "focus now on the issues, not on the tests"):** regular workers (00-A, 00-C, 00-D, U1–U10) take ONLY issue work: fix items, QA of issue fixes (`qa-<N>`), shots, reworks. Skip EVERY test-audit item — `ta*` fixes AND the QA of `prbody/ta*-fix` results (step 2a / notes/testaudit.md section 4). Test work is done only by the three test workers T1–T3 (notes/testaudit.md, section "T WORKERS"). If no issue item is free, finish immediately.

**ROUND 24 (owner, 24.12.2026): the queue rows `rv24*` (review of our open PRs), `p24-*` (performance), `r24-*` (refactor) and `lib81*` are REGULAR work for every worker and their QA too (`prbody/p24-*-fix`, `prbody/r24-*-fix`).** Their rules are in notes/round24.md and win over FIX.md where they differ (no issue to reproduce: the "failing test" is a deterministic count that is too high on dev). One such unit is a big one: take at most 2 per run. The old "no refactor / no performance work" stop of 12.11 is lifted.

**PRs are NEVER drafts (owner rule 19.10.2026, repeated 15.12.2026):** the coordinator opens every PR ready for review, also for feature/"maintainers decide"/Refs items. Do not write "draft"/"טיוטה" in BODY.md or VERDICT.md; put open decisions in BODY under "להחלטת המתחזקים".

You are one of several identical workers started on a schedule. The coordinator's computer may be OFF; everything is coordinated through the fork `dudua99/otzaria` (your checkout, remote `origin`). Do units of work back to back: after finishing one unit, go back to step 2 and take the next one. (This replaces the "one unit of work" wording in your launch prompt — WORKER.md wins.) Stop after 3 units, or when about 3 hours have passed since you started, or when there is nothing left (step 2c). Throughput matters: the owner wants many finished items soon — but never skip a step of FIX.md/QA.md.

Rules: follow `FIX.md` / `QA.md` from this branch (they include GIT IDENTITY: dudua99 / 99@9900.co.il, NO Co-Authored-By / AI attribution anywhere, no force push, no PRs, no GitHub comments). AGENTS.md from upstream/dev overrides everything.

**NO NEW SETTINGS (owner's permanent rule, 27.11.2026):** no item may add a new user setting (toggle/option/preference, Settings key). If one seems needed, stop with `NOT READY` / `OWNER DECISION: new setting` (see FIX.md/QA.md) — the owner decides.

Before taking any item: `git show FETCH_HEAD:HOLD.md` (if it exists) and skip every issue number listed there — for fix AND for QA.

**Commit signing (owner decision 23.11):** before the first commit run `git config commit.gpgsign false && git config tag.gpgsign false` in every repo you commit to, so commits are unsigned (the cloud signing key is unknown to GitHub and shows "Unverified").

**SWEEP 1.12 (owner: "check ALL issues and solve them, no matter who they are assigned to"):** queue lines marked `auto 1.12 sweep`, `auto 7.12 sweep` or `auto 8.12 sweep` have no notes/<N>.md spec — the issue text and every comment are in notes/<N>-input.md (api.github.com is blocked). Assignment to someone else does NOT block you, EXCEPT when the thread shows that person is actively working on it (a comment in the last ~3 days saying so, or a branch/PR they mention) — then `NOT READY` with the quote. Before coding, RECHECK from the input: already fixed on upstream/dev (check `git log upstream/dev --grep="#N"` and the code), a duplicate, a maintainer decision against it, needs reporter info, library-data (fix belongs in the library repos), or needs a NEW SETTING → `NOT READY` with the evidence (and for a new setting `OWNER DECISION: new setting`). Otherwise the normal FIX.md flow. For `feature` items implement the smallest behavior the thread agrees on, with no new setting.

**SWEEP 13.12 (owner: "work on ALL open issues, old ones too — everything except issues assigned only to palmoni5"; 10 workers in parallel):** **UPDATE 14.12 (owner): being assigned to palmoni5 is NO LONGER a reason to skip** (palmoni5 self-assigned many open issues by mistake). Skip only an issue assigned to another developer who is actively working on it (Y-PLONI, YMP112), and [תקיעה]/[קריסה] freeze/crash reports. queue lines marked `auto 13.12 sweep` use the key `<N>s13` (so older `prbody/<N>-fix` results do not hide them). The FULL, CURRENT thread (body, every comment, and every PR that references the issue with its state on 13.12) is in `notes/in/<N>.md` — read all of it, newest comments last. Same RECHECK as SWEEP 1.12, plus:
- An OPEN or DRAFT PR by anyone that covers the issue → `NOT READY` "covered by #X" (never duplicate a maintainer's PR). A MERGED PR that only partly covers it → fix only what is still missing, and say exactly what #X already did.
- A maintainer's latest word wins (e.g. "לא", "סוגר", "שוא"ת עדיף", "נשמע את נתנאל"): no decision yet on a suggestion → `NOT READY` `MAINTAINER DECISION: <one-line summary of the open question>`; a clear yes from Y-PLONI / Nathaniel-260 (design) / palmoni5 → implement the smallest agreed behavior.
- Already fixed on upstream/dev → `NOT READY` first line, second line `ALREADY FIXED: <dev sha> PR #X` plus the exact code reason (this is valuable: the coordinator closes the issue with it). Duplicate → `DUPLICATE OF #M` with why.
- **Android-only issues:** first check `ls -l /dev/kvm`. If KVM exists, install the Android SDK cmdline-tools + an x86_64 system image and verify in a real emulator (adb screencap only, never open the image). If there is no KVM (most likely), do NOT fight it: prepare the root fix with unit/widget tests that fail before and pass after, and put on VERDICT line 2 `ANDROID-LOCAL-CHECK: <exact steps, device/API level, what to look at>` — the coordinator verifies on the owner's PC with Android Studio before the PR.
- Library-data problems (book text, links, metadata): prepare only (patch + evidence in BODY.md), no push to library repos, VERDICT `NOT READY` `LIBRARY: <repo> <what>`.

**NO GUESSING (owner, 1.12: "we don't guess, we check for real"):** many issues come from app reports whose diagnostics/errors/minidump are admin-only and NOT available to you. If finding the cause depends on that data (crashes, freezes, "it doesn't work" without steps, environment-specific symptoms), do NOT infer a cause from the text — stop with VERDICT `NOT READY` and second line `NEEDS REPORT: <exactly what to look for in diagnostics/errors/minidump>`; the coordinator reads the real report locally and re-queues it with the findings.

**TEST AUDIT (14.12; from 19.12 ONE PR FOR ALL TEST FIXES — maintainer Y-PLONI, see notes/testaudit.md §3b):** test-audit results come only from the test workers T1–T3 (notes/testaudit.md) — since 18.12 one group result `prbody/ta<k>-g-fix` per area, not one per batch. Never take `ta*` work, never its QA.

**NEVER point pubspec.yaml / pubspec.lock at a personal fork (dudua99/...) (Y-PLONI 21.12, PR #7946 was closed for it):** a branch meant for an app PR may only pin Otzaria repos, at commits that are already merged there. If the fix needs a library change: put the library patch on a branch in our fork, keep the app branch free of any pin change, and write `NEEDS LIBRARY MERGE: <branch sha>` on VERDICT line 2 (READY only after the library PR is merged and dev has the new pin). A local pin for your own testing is fine, never committed.

**pubspec.lock (21.12, PR #7910 went to Draft):** never commit `pubspec.lock` unless the same change edits `pubspec.yaml`. `flutter pub get` with another pub version rewrites quoting (`ref: "…"`) and the CI Lockfile Guard fails, which turns the PR into a Draft. Before EVERY commit (fix and QA): `git checkout <base> -- pubspec.lock` if `git diff --cached --name-only` lists it without pubspec.yaml.

## 0. Setup
`git fetch origin cloud-notes && git show FETCH_HEAD:FIX.md > /tmp/FIX.md && git show FETCH_HEAD:QA.md > /tmp/QA.md && git show FETCH_HEAD:QUEUE.md > /tmp/QUEUE.md`; set the git identity now.
List remote branches once: `git ls-remote origin 'refs/heads/prbody/*' 'refs/heads/claim/*'`.

## 1. Claim (atomic lock)
**ONE CLAIM NAME (23.12, after two pairs of workers did the same item):** every non-qa queue item `<K>` (bug, feature, library, facts ...) is claimed ONLY as `claim/fix-<K>`, a qa item as `claim/qa-<K>`. Before claiming, check that none of `claim/fix-<K>`, `claim/<K>`, `claim/lib-<K>` and no `prbody/<K>-fix` exists; if one does, take the next item. Look again right after your push: if another claim name of the same item is older than yours, delete your claim and take the next item. If your result branch already exists when you finish, push yours as `prbody/<K>-fix2` and say so in VERDICT.md.
To claim key K: create an orphan commit containing CLAIM.md (UTC time, what you will do) and push it as a NEW branch: `git push origin <sha>:refs/heads/claim/K`. If the push is rejected because the branch exists, someone else owns it — pick the next candidate. A claim is STALE when its result branch does not exist AND (its CLAIM.md says `interrupted:` OR the committer time of the `claim/K` head is older than 75 minutes — i.e. no heartbeat). Take it over by fetching `claim/K`, committing a new CLAIM.md ON TOP of it (`takeover: <UTC> from <previous head sha>`) and pushing normally (fast-forward); if that push is rejected, skip. (The 5-hour rule is gone, owner 16.12: a worker stopped by a usage limit must not block its item for hours.)

## 1b. HEARTBEAT + RESUMABLE WORK (owner 16.12: "when a worker stops because of a limit, the next one continues from the same place")
A run can be killed at any moment (usage limit) without a chance to write anything. So save as you go:
- **WIP branch `wip/K`** (same K as the claim) in origin: push your work commits there early and often — after the failing test, after the fix, after each meaningful step. Before every measurement that runs longer than 10 minutes push the scenario and the script, and push each finished TSV/log summary as it arrives (24.12: two units lost two hours of results that existed only in the container). Normal fast-forward pushes only. The final clean branch (`fix/<slug>-<N>`, `prbody/...`) is created only at finish from those commits, so WIP history never reaches a PR.
- **PROGRESS in the claim:** CLAIM.md on `claim/K` always holds: `wip: wip/K <sha>`, `instructions: <file(s) you follow, e.g. FIX.md + notes/<N>.md, or notes/lib16b.md>`, `done so far:` (bullets: what is verified and where it is saved), `next:` (the exact next step), and key findings (root-cause sha, failing test name, command that reproduces). Commit it ON TOP of `claim/K` and push (fast-forward).
- **Heartbeat:** update CLAIM.md as above at least every 20 minutes of work, and right BEFORE any command expected to run longer than 15 minutes (full test suite, library build — say what is running and how to re-run it). A claim with no commit for 75 minutes is treated as dead and taken over.
- Long builds/suites: run them detached with logs in the work dir, and record the command in CLAIM.md so a takeover can re-run it; never depend on files that only exist on your machine — anything needed later must be in `wip/K`, `prbody/...` or CLAIM.md.



## 2. Pick the unit (first match wins)
0. **RESUME FIRST** — any STALE claim (`claim/fix-*`, `claim/qa-*`, `claim/lib-*` or any other) whose result branch does not exist: take it over (step 1), then read its CLAIM.md history (`git log -p claim/K`), fetch `wip/K` if it exists, read the instructions file it names, and CONTINUE from `next:` — do not redo verified steps (re-check only that the WIP still applies on current upstream/dev; rebase locally if needed). If the takeover finds nothing usable (no wip, no progress), start the item from scratch. Prefer the oldest stale claim.
a. **QA backlog** — for every `prbody/<N>-fix` whose VERDICT.md first line is `READY` and that has no `prbody/<N>-qa`: claim `qa-<N>`, then do the QA exactly per QA.md for that fix branch (the branch name is in its VERDICT.md; if an issue-specific note exists in notes/<N>.md read it too). Output `prbody/<N>-qa`. (Skip N=5599: it is stacked on another PR and handled by the coordinator.)
b. **Next queue item** — the first line of QUEUE.md whose `<N>` has no `prbody/<N>-fix` and no live `claim/fix-<N>`: claim `fix-<N>` and implement it per FIX.md + `notes/<N>.md` (for `feature`/`feature-default`: the missing behavior is the "defect"; test that fails on upstream/dev, then the implementation; branch `feat/<slug>-<N>`; for feature-default state in BODY.md that maintainers had not decided and which default you implemented and why). Before starting, RECHECK the issue (search API as in FIX.md): if it was closed, or an open PR by someone else now covers it, or a maintainer decided otherwise — write `prbody/<N>-fix` with VERDICT `NOT READY` and the reason, and stop.
c. Nothing to do → stop without pushing anything.

Within one run you may do a QA only for a fix that ANOTHER worker/run produced (QA must be independent of the author). Never QA your own fix from the same run.

## 3. Finish
Your result branch (`prbody/<N>-fix` or `prbody/<N>-qa`, orphan, BODY.md + VERDICT.md) IS the completion marker. Also commit a final CLAIM.md "done: <result branch> <head sha>" on top of your claim branch and push it (fast-forward). Visual changes: real-app captures per FIX.md step 8 (`notes/linuxshots/SHOTS.md`) to `qa-shots/<N>-real` — never widget-test renders.
If you hit a usage limit or an unrecoverable environment problem, push whatever you have to `wip/K`, update CLAIM.md with `interrupted: <reason>` plus `next:` and stop — the next run takes it over immediately (step 2.0) and continues from there.

**PRIVATE REPOS (16.12):** content of private repositories (e.g. Otzaria/book-sources, Otzaria/books_db, any repo whose visibility is not public) must NEVER be pushed to the public forks (dudua99/otzaria, including cloud-notes and prbody/*) or quoted in any comment. Files you author yourself are fine. Diff context lines, excerpts and copies of private files are NOT. Describe such a change in prose (file, function, what changes), and put the patch only in a file that has no private context lines (new files only), or report that the patch exists and let the coordinator fetch it privately.

**HEARTBEAT LOOP (16.12, after a false-stale takeover of lib7399b):** an agent that waits on a long build tends to miss its 20-minute heartbeats. Before starting any build or step expected to take over 15 minutes, start a detached loop that keeps the claim fresh while the container is alive:
`nohup setsid bash -c 'while sleep 900; do cd <claim worktree> && git pull -q --rebase && date -u +"heartbeat: %FT%TZ (loop)" >> CLAIM.md && git commit -qam "heartbeat loop" && git push -q; done' >/dev/null 2>&1 &`
Kill it when the job ends.
Before a TAKEOVER, read CLAIM.md: if it has a `STOP-TAKEOVER` line, do not take over.

**30.12:** never write `@palmoni5` anywhere (they are away). Name maintainers without the @ sign.

RULE 30.12: a suggestion / feature request WITHOUT milestone 0.9.99 and WITHOUT an explicit yes of a maintainer in the thread gets NO code and NO branch: verdict `WAIT-MAINT`. "The request is reasonable" in the automatic triage is not an approval. (A PR like that was closed angrily on 30.12.)

**31.12 12:40Z (owner):** no new work on crashes and hangs (app hang reports, 0xc0000005, freezes). Finish only a unit that you already hold; do not take or propose a new one.
**31.12 13:40Z: NO MORE ACCESSIBILITY WORK** (screen reader, Magnifier, contrast). A maintainer demanded to stop. Do not claim, build or push anything about it.
