claim: fix-8012s
time: 2026-12-23T13:43:52Z
worker: 99-U8
instructions: FIX.md + notes/new2312d.md section 8012s + notes/in/8012.md
wip: none yet
next: read notes, PR #7801 branch fix/default-commentators-by-generation-7781, failing test

update 2026-12-23T13:47:53Z: wip: wip/fix-8012s d438bab3d2 (test 3a, fix). test fails on dev (1/4), passes 4/4. real years computed with /tmp/w/qa/years.py (bio bundle from toldot-gedolei-yisrael release + author_biographies.json). next: related tests (commentary/links/pdf/context menu), DB measurement 3 menus, BODY; shots maybe by coordinator

update 2026-12-23T13:57:58Z: wip/fix-8012s ff0eb5c763: warm-up awaited only in sortLinksByEra (fake-async widget tests stalled when awaited in preloadErasForLinks). RUNNING related suite (180 files, /tmp/w/qa/t8012.txt) -j6 branch then base.

update 2026-12-23T14:12:18Z: wip 05c26d0bb3: year lookup reads cache only after a successful warm-up (sync sort never starts loading; Settings-less widget tests broke). RUNNING full related suite again.
