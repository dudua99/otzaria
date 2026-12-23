claim: fix-8012s
time: 2026-12-23T13:43:52Z
worker: 99-U8
instructions: FIX.md + notes/new2312d.md section 8012s + notes/in/8012.md
wip: none yet
next: read notes, PR #7801 branch fix/default-commentators-by-generation-7781, failing test

update 2026-12-23T13:47:53Z: wip: wip/fix-8012s d438bab3d2 (test 3a, fix). test fails on dev (1/4), passes 4/4. real years computed with /tmp/w/qa/years.py (bio bundle from toldot-gedolei-yisrael release + author_biographies.json). next: related tests (commentary/links/pdf/context menu), DB measurement 3 menus, BODY; shots maybe by coordinator

update 2026-12-23T13:57:58Z: wip/fix-8012s ff0eb5c763: warm-up awaited only in sortLinksByEra (fake-async widget tests stalled when awaited in preloadErasForLinks). RUNNING related suite (180 files, /tmp/w/qa/t8012.txt) -j6 branch then base.

update 2026-12-23T14:12:18Z: wip 05c26d0bb3: year lookup reads cache only after a successful warm-up (sync sort never starts loading; Settings-less widget tests broke). RUNNING full related suite again.

update 2026-12-23T14:20:11Z (99-U8):
wip: wip/fix-8012s 05c26d0bb3eea6b8959e8537e8dde863f206537d (base upstream/dev 5d9aabf7e; 4 commits: test cc103caf4, fix d438bab3d + 2 fix-ups)
done so far: fix + 4 tests (main test fails on dev). related suite 180 files -j6: branch +3138 ~2 -1 (plugin_bridge_adapter 'כשל באמצע הכתיבה', also fails on dev as root), dev +3134 ~2 -2. analyze/format clean on the 2 files. Real-DB before/after lists: menus-8012.txt (ברכות, שבת, שו"ע או"ח, בראשית; script menu.py + years.py here, bio bundle = toldot-gedolei-yisrael latest release biographies-app.json.gz + otzaria-library author_biographies.json, DB v44). BODY draft: BODY-draft.md here.
interrupted: time budget of worker 99-U8 (3 units/3h); everything verified so far is saved here and in wip/fix-8012s.
next: (1) ui_lint + merge-tree vs dev and vs PR #7801 (branch fix/default-commentators-by-generation-7781) — no file overlap expected (this touches only lib/services/commentary_service.dart + new test); (2) real before/after shots of the "מפרשים נוספים" menu on ברכות ב. per notes/linuxshots/SHOTS.md (dev vs branch) -> qa-shots/8012s-real; NOTE the app needs assets/bio/biographies-app.json.gz (CI action fetch-biographies) or no years show; (3) create clean branch fix/sibling-commentators-by-year-8012 from wip/fix-8012s, push, write prbody/8012s-fix (BODY from BODY-draft.md + 3 tables + shots, VERDICT).

takeover: 2026-12-23T14:43:14Z from a9f5fe701badff8780b7982b714a8203999d7561 by worker 99-U7
next: continue from next: (1) above

update 2026-12-23T14:43:58Z (99-U7): rebased wip onto upstream/dev 21adc85ec cleanly (local branch fix/sibling-commentators-by-year-8012 560712bae); merge-tree vs PR #7801 head clean (no file overlap). installing flutter.
next: tests+analyze+ui_lint on rebased, then shots per SHOTS.md, then prbody.

update 2026-12-23T14:55:27Z (99-U7): branch fix/sibling-commentators-by-year-8012 pushed @ 560712bae (rebased on dev 21adc85ec). test 4/4, analyze/format/ui_lint clean. Linux env ready (WPE+lunar+libjpeg62, flutter 3.50.1, library v44 sha ok, assets/bio from toldot latest). harness /tmp/w/h8012.dart (opens רש"י על ברכות line 3 = ב., right-click, opens submenu, logs items).
RUNNING: real-app BEFORE (dev) then AFTER build+shots.
next: push qa-shots/8012s-real, related suite on rebased branch, prbody.

update 2026-12-23T15:05:59Z (99-U7): real shots pushed qa-shots/8012s-real 20ea4ec90 (before/after + side by side; log in /tmp only, items order recorded below in BODY). RUNNING related suite (183 files: tests importing commentary_service + 5 users + text_book_repository) -j4 branch then base: re-run with bash /tmp/w/suite.sh pattern (flutter test -j 4 <files>).
next: write prbody/8012s-fix.
heartbeat: 2026-12-23T15:10:30Z (loop)

done: prbody/8012s-fix cd446ec2948899971dfd28dfe89f1d6f101f5f3d (READY; branch fix/sibling-commentators-by-year-8012 560712bae; shots qa-shots/8012s-real 20ea4ec90) 2026-12-23T15:17:48Z
