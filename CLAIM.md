claim: fix-dead33
time: 2026-12-31T17:31Z, heartbeat 2026-12-31T17:36:29Z
worker: 00-C
instructions: WORKER.md + notes/dec31.md (dead31, dead32, dead33) + notes/round29.md
wip: wip/fix-dead33 b15425c52 (6 commits, cap reached)
done so far:
- e49d2e4eb ARB key 'ללא|searchExclude' removed (only caller removed in 5acf9a271), catalog regenerated, test/settings/l10n 155 pass
- 2f20ba69a FakeTitlesLibraryProvider in test/test_helpers, 6 page_shape copies (7th in open PR, untouched); 14 tests pass
- assets: all used (logos via assets/support_organizations.json) -> nothing to remove
- shared fakes go to test/test_helpers (repo convention 843a0fd61), not test/support
next: proofs: flutter analyze, touched tests branch vs base (worktree ../base), merge-tree vs open PRs, prbody/dead33-fix with TABLE.tsv
heartbeat: 2026-12-31T17:52:44Z commits 3-6 done (EmptyTabsRepository 30, StubTextBookBloc 10, format, NoLinksTextBookRepository 17)
done: prbody/dead33-fix 65e6a21be (branch refactor/dead-3112c @ b15425c52, READY) 2026-12-31T18:12:21Z
