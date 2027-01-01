claim: fix-fresh0101d
time: 2027-01-01T05:36:00Z
worker: 00-D
instructions: WORKER.md + FIX.md + notes/jan01.md sections fresh0101d, fresh0101, fresh0101b/c
plan: read BODY.md of prbody/fresh0101c-fix (what was read), list our merges 20.12-29.12 not read, read them, prove up to 5 faults with failing tests on wip/freshd-<n>
progress 2027-01-01T05:37:21Z:
done so far:
- list: 95 of our merges 20.12-29.12 on upstream/dev 1c6c0fe91 not read by fresh0101c (134 - 39 read); 7 CI-only dropped -> 88, split into 4 groups, read by 4 parallel read-only reviews
next: verify each candidate with a failing test on dev 1c6c0fe91, push wip/freshd-<n>, then prbody/fresh0101d-fix
heartbeat: 2027-01-01T05:37:21Z
progress 2027-01-01T05:45:07Z:
- 4 reviews done: 1 candidate worth a test: #8239 fbd06500e semantic_data_panel ready+offline button needs stagedDataFound, _hasStagedUpdate ignores the keyed (vectorsUpdate) prepared mirror; test added to test/semantic_search/semantic_keyed_update_test.dart, running on dev 1c6c0fe91 (needs apt libgtk-3-dev pkg-config for super_native_extensions)
- weak/dropped: #7884 companion _headingsOf without title root (data: DB TOCs have a root), #7858 links_list_view marker, #7999 stale _menuForClearedSelection, #8106 same-section category fallback
next: push wip/freshd-1 if it fails on dev; prbody/fresh0101d-fix
heartbeat: 2027-01-01T05:45:07Z
done: prbody/fresh0101d-fix 6318d03dd (2027-01-01T05:49:35Z)
