claim: qa-load-links by worker 00-G at 2026-12-27T06:15:39Z
what: independent QA of prbody/load-links-fix (perf/links-incoming-type-first-load-links @ 19279a4b7) per QA.md + notes/load27.md + QUEUE row
instructions: QA.md + notes/load27.md + notes/round24.md + notes/btn.md section 0
next: read prbody/load-links-fix, write own harness
heartbeat: 2026-12-27T06:33:37Z
done so far:
- own harness /tmp/ll (qa_links_test.dart, cases.tsv 185 cases: 12 heaviest, 70 random with incoming, 15 without, windows start/middle/end; official + non-official): row SETS identical in 370/370; ORDER of official window rows differs in 112 (type interleaving only; order within each type identical)
- after the app's own mergeLinksByIdentity: 1 visible swap (Deut line 113: OTHER link to 112 vs 112-113). QA fix: tie-break on index2End in mergeLinksByIdentity -> dev+tb vs branch+tb identical in 370/370
next: commit tie-break + unit test on the branch, related tests base/branch, plans, timing cold/warm/weak, v41, prbody/load-links-qa
heartbeat: 2026-12-27T06:39:30Z
- pushed QA commits to perf/links-incoming-type-first-load-links: 27879d32b test, f5fee3497 tie-break in mergeLinksByIdentity, 33f37ef8c format. related tests (17 files) base 394/0/1skip, branch 396/0/1skip
- running: /tmp/ll/time.sh warm/cold normal/weak (cgroup v1 40% 1 core) on heavy.tsv; then plans (qa_plan_test.dart) on v44 + v41
next: timing table, plans, merge-tree vs open PRs, prbody/load-links-qa
done: prbody/load-links-qa 4c394466f (branch perf/links-incoming-type-first-load-links 33f37ef8c, wip/qa-load-links 97659f94f) 2026-12-27T07:19:29Z
