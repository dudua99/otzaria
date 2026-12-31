claim: fix-dead33
time: 2026-12-31T17:31Z, heartbeat 2026-12-31T17:36:29Z
worker: 00-C
instructions: WORKER.md + notes/dec31.md (dead31, dead32, dead33) + notes/round29.md
wip: wip/fix-dead33 2f20ba69a (base upstream/dev 7c7efc06c)
done so far:
- e49d2e4eb ARB key 'ללא|searchExclude' removed (only caller removed in 5acf9a271), catalog regenerated, test/settings/l10n 155 pass
- 2f20ba69a FakeTitlesLibraryProvider in test/test_helpers, 6 page_shape copies (7th in open PR, untouched); 14 tests pass
- assets: all used (logos via assets/support_organizations.json) -> nothing to remove
- shared fakes go to test/test_helpers (repo convention 843a0fd61), not test/support
next: commit 3 EmptyTabsRepository (30 copies, uncommitted, tests running); then _FakePersonalNotesBloc (9), _Repository (17); then base comparison + prbody
