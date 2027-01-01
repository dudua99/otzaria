claim: qa-noidx8711
worker: 00-E
time: 2027-01-01T11:47:50Z
what: independent QA of prbody/noidx8711-fix, branch fix/no-index-without-library-8711 @ efce97b476 (#8711)
instructions: QA.md + notes/jan01.md section noidx8711
wip: wip/qa-noidx8711 (not yet)
done so far: -
next: read fix, build scenarios
2027-01-01T11:59:27Z heartbeat
done so far:
- diff reviewed (hasUnindexedBooks empty-library early return; awaitReady removed)
- new repo tests: fail on dev b06af8482 (2), pass on branch
next: related tests (73 files, /tmp/w/rel.txt = tests importing indexing_repository/indexing_bloc + test/indexing + startup_*) -j 1 on branch and base worktree ../base (upstream/dev b06af8482), then analyze/format/ui_lint, merge-tree vs open PRs
done: prbody/noidx8711-qa f67e9cdb6 (READY, no new commits, branch head efce97b47) 2027-01-01T12:15:40Z
