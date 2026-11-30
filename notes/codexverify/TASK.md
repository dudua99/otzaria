# Verify the accuracy of comments an automated agent ("Codex") posted from the account dudua99 (30.11)

Between 29.11 14:00 and 30.11 09:30 UTC an automated agent ("Codex") posted 52 comments from the account dudua99 on Otzaria/otzaria: "QA עצמאי" reviews on other contributors' PRs and diagnoses/questions on issues. The account owner stopped it and will DELETE every comment that is wrong (without replying). Your job is ONLY to judge each comment. Do NOT post, edit, delete, react, label or open anything on GitHub; push ONLY the result branch named in your launch prompt. Never open/view image URLs or attachments. No AI attribution anywhere. Git identity: dudua99 / 99@9900.co.il, commit.gpgsign false.

api.github.com is blocked here and `gh` is not authenticated. Everything GitHub-side was collected for you in `notes/codexverify/<N>.md` on this branch (cloud-notes): the item's title/body/state, the Codex comment(s) to verify (with comment ids), every other comment in order, and for PRs: head SHA, commits (author/committer), files, timeline (force pushes, draft/ready, labels, reviews, merges), inline review comments, recent CI runs, and the CI runs the comment cites (jobs and conclusions). For code, use git (github.com git transport works):
- `git remote add upstream https://github.com/Otzaria/otzaria && git fetch upstream dev`
- PR heads: `git fetch upstream pull/<N>/head:pr<N>`; dev at a past time: `git rev-list -1 --before=<ISO time> upstream/dev`.
- Flutter is not needed; read code and history (`git log -S`, `git show`, `git merge-tree --write-tree`). If you must run a quick Dart/Flutter check, install the Flutter version from `.github/workflows/flutter_tests.yml` (storage.googleapis.com works) — only if it is decisive.
For library-data claims (books, v41 catalog, Sefaria), check what you can from public git repos (Otzaria/otzaria-library, Otzaria/SeforimLibrary release `library-changes.md` via github.com release download URLs) — no multi-GB downloads.

## For each Codex comment
1. Check EVERY material claim: file:line facts, CI states and causes, counts ("N commits behind", "6 files not format-clean"), "already exists in dev", dependencies/lockfile, merge-tree conflicts, which code path a symptom comes from, and any rule it invokes.
2. Verdict, judged AS OF THE TIME it was posted (a claim true then and only outdated now is NOT wrong):
   - CORRECT — all material claims hold.
   - WRONG — at least one material claim is false, or the conclusion/recommendation does not follow (it invents a rule, blames a PR for a dev-wide failure, misreads code, misidentifies a cause).
   - PARTLY — minor inaccuracies, the main point holds.
   - UNVERIFIABLE — you could not check it (say exactly why).
3. Flag INAPPROPRIATE if, even when accurate, it presumes authority the account does not have: telling a maintainer (Y-PLONI = lead maintainer; palmoni5, Nathaniel-260, abaye123 = maintainers) what to do with their own PR, demanding process changes, "keep it Draft" on someone else's PR, or claiming a maintainer's PR violates contribution rules.
4. Note replies/actions it caused (someone quoting it, fixing per it, asking "who fixes it?").

## Output
On an orphan branch named in your launch prompt, commit RESULT.md:
- First line: `DONE <n> comments`.
- A table: `| item | comment id | verdict | inappropriate? | reason (1–3 lines with evidence: SHA, file:line, run id) | replies/actions |`.
- Then a short list `DELETE: <ids>` = WRONG ones, and `CONSIDER: <ids>` = PARTLY or INAPPROPRIATE ones, each with one line why.
Push it, then end with a short Hebrew summary. Be careful and evidence-based; when unsure say UNVERIFIABLE rather than guess.
