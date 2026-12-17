claim: qa-7735
worker: 00-D
start: 2026-12-17T22:38:41Z
what: independent QA per QA.md of prbody/7735-fix (branch fix/economy-indexing-toggle-7735 @ 60aa007a9)
instructions: QA.md + notes/7735.md
next: setup flutter, verify test fails on base
2026-12-17T22:44:14Z progress: dev already applies the stored mode at every book/batch boundary (_applyResourcePolicy at indexing_repository.dart 942/1434), so "applies only next run" in BODY is wrong. Engine set_economy_indexing (&mut self) commits the writer + wait_merging_threads -> the branch's immediate switch can commit a PARTIAL book mid-PDF/text book (invariant at indexing_repository.dart ~1823); and _onSetEconomyIndexing re-emits isEconomy only after the engine call, so button still unpressed during the stall. Leaning NOT READY.
next: test showing isEconomy stays false while engine switch pending (real IndexingBloc), run producer tests branch/base, write prbody/7735-qa
2026-12-17T22:48:30Z progress: confirmed with scratch test (real IndexingBloc + gated fake repo): isEconomy stays false until engine switch completes. Running test/indexing branch+base (-j 1). next: write prbody/7735-qa NOT READY
2026-12-17T22:53:59Z done: prbody/7735-qa b321fc163 (NOT READY)
