claim: 2027-01-01T09:38:44Z worker 00-D
unit: qa-indexrace0101 (QA of prbody/indexrace0101-fix, branch fix/index-run-during-library-update @ 9d11a006f)
instructions: QA.md + notes/jan01.md section indexrace0101
wip: wip/qa-indexrace0101 (not yet)
done so far: -
next: read fix, set up flutter
heartbeat: 2027-01-01T09:47:12Z
done so far:
- flutter 3.50.1 in ~/sdk (needs apt libgtk-3-dev for super_native_extensions build)
- new test passes on branch 9d11a006f, fails on dev 32216a1b2 with "Bad state: seforim.db is held for an external write"
next: review callers/bloc, related tests branch vs ../base, analyze/format/ui_lint, merge-tree
done: prbody/indexrace0101-qa 282f98c9d 2027-01-01T09:55:12Z
