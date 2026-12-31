claim: fix-dead33
time: 2026-12-31T17:26:55Z
worker: 00-C
what: dead33 (notes/dec31.md dead31/dead32/dead33): unused assets, unused settings_en.arb strings, test fakes copied into 5+ files -> test/support. Branch refactor/dead-3112c. Result prbody/dead33-fix with TABLE.tsv.
instructions: WORKER.md + notes/dec31.md (dead31, dead32, dead33) + notes/round29.md
wip: wip/fix-dead33 (none yet)
done so far: ARB key 'ללא|searchExclude' unused since 5acf9a271 (only call removed); assets all used (logos via support_organizations.json); dup fakes list via /tmp script (test/test_helpers is the repo's shared-stub folder, 843a0fd61)
next: shared fakes: _FakeLibraryProvider (page_shape x6 free), _PdfTabsRepository-like (x30), _Repository (x17), _FakePersonalNotesBloc (x9)
