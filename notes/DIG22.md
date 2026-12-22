# DIG 22.12 — "dig until solved" round (owner, 22.12 evening: get the 0.9.99 milestone from 121 open to ~50 — mostly BUGS)
Every `<N>z` queue line is one open 0.9.99 issue. Read, in this order: `notes/in/<N>.md` (full thread refreshed 22.12 15:00Z, newest last), the older results named in the queue line
(`git show origin/prbody/<K>:VERDICT.md` / BODY.md), then FIX.md. AGENTS.md of upstream/dev wins.
**Goal per issue: one of these outcomes, PROVEN (never guessed), first line of VERDICT.md:**
1. `READY` — reproduced (failing test / real app run on upstream/dev), history searched (`git log -S`, regression first), root cause fixed at the root, permanent test. Normal FIX.md result + branch.
2. `NOT READY` + `ALREADY FIXED: <dev sha> #PR` — with a test or run that shows the reporter's exact case working on dev and failing on the reporter's version (tag 0.9.98.3 / their commit). The coordinator closes with it.
3. `NOT READY` + `DUPLICATE OF #M` — same cause, shown.
4. `NOT READY` + `MAINTAINER DECISION: <the one open question + your recommendation>` — only if the thread really has no decision. If a maintainer already said yes/no, that IS the decision (quote it).
5. `NOT READY` + `NEEDS REPORT/REPORTER: <exact question or file>` — only after at least THREE different reproduction attempts that differ from what older results tried (other window size, attached/personal library, RTL/LTR, tab types,
   fresh vs migrated settings, slow disk, 2 CPUs/4 GB, update from the old version's data). List the attempts.
6. `NOT READY` + `LIBRARY: <repo> <what>` — data/links: exact cause + patch file (public repos only) + before/after counts.
7. `NOT READY` + `WINDOWS-LOCAL-CHECK: <exact steps, what to measure, expected>` — when only Windows can show it. Still find the suspicious code and write what each measured outcome would prove.
Do not repeat an older attempt that already failed: start where it stopped. A partial, safe, proven fix is worth more than none (say it is partial → Refs).
Hard limits: no new settings; no PRs; no comments; no private-repo content; no pin to a personal fork; an open PR by someone else on the issue → outcome "COVERED BY #X". Suggestions (not bugs) are NOT implemented here.
Library DB for local use: see older notes (notes/*lib*.md) for how the public library release is fetched.
Fast: split independent checks and run them in parallel; targeted tests first, the wide suite once at the end.
