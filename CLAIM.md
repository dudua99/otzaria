claim qa-8035q
UTC: 2026-12-23T15:18:06Z
worker: 99-U7
what: independent QA of 8035d (feat/single-tab-drags-window-8035 @ d85375c05)
instructions: QA.md + notes/8035q.md
wip: none
next: setup, read prbody/8035d-fix

update 2026-12-23T15:20:57Z: fail-on-dev confirmed (2 tests). QA commit 8a0c06c24 (doc comment of _hitTestTab back in place) pushed to feat/single-tab-drags-window-8035. merge-tree vs dev 21adc85ec clean; vs PR #8104 ee05590a2 clean both orders. RUNNING tests (bash /tmp/w/s8035.sh: 11 files -j1 branch, base, then merged with #8104 + its 3 test files).
next: analyze/ui_lint, write prbody/8035q-qa.

done: prbody/8035q-qa 0bf9affce7992fe1d19e4c9571677087a0402d7c (READY; branch head 8a0c06c24) 2026-12-23T15:26:54Z
