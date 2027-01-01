claim: fix-fresh0101g
time: 2027-01-01T08:11:06Z
worker: 00-C
what: fresh0101g scout: faults in merges into dev 01.12-10.12, all authors; at most five, each failing test on wip/freshg-<n>
instructions: notes/jan01.md fresh0101g/f/c/fresh0101 rules (only faults a failing test proves; no crash/hang, no accessibility, no linker)
next: list merges 01.12..10.12 touching lib, pick small logic PRs, check each still on dev
heartbeat: 2027-01-01T08:12:27Z
done so far:
- 239 merges 01.12-10.12 touch lib (list: git log upstream/dev --first-parent --since=2026-12-01 --until=2026-12-10)
- slice A (find-ref/text utils) and slice B (calendar/toc/links) given to two helper agents in local worktrees (branches freshg-a*, freshg-b*)
- slice C (link menus, commentators) reviewed here
next: collect findings, push wip/freshg-<n>, BODY/VERDICT
heartbeat: 2027-01-01T08:13:13Z slice C read, no provable fault: b6c1e6c13 #6619 (reduce on group cannot be empty: sections are never keys of lastSectionsByCoveringRange), b90b8713e #6501, 6cf4be221 #6654 (__ALL__ guarded by loadsAll before loadBaseNames). waiting for helpers A/B
heartbeat: 2027-01-01T08:17:57Z slice B done: no provable fault in 14 merges (801403170 e5a627b44 a74614a8c e38098af9 0cfd2d2b7 e72c6399b 240005ed0 d2f21db50 3296b7e3b 6d8826d76 3f2a90507 b5dd91f8f 201f33d83 2aae3cbce). waiting for slice A
done: prbody/fresh0101g-fix 4cc9650 2027-01-01T08:19:57Z
