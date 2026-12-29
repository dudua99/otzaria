claim: fix-8412
time: 2026-12-29T05:27:21Z
worker: 00-W4
instructions: FIX.md + notes/new29.md (8412)
wip: wip/fix-8412 (none yet)
done so far:
- claimed
next: read notes/new29.md section 8412, recheck issue
heartbeat: 2026-12-29T05:33:54Z
done so far:
- issue open, no PR; branch feat/select-opened-segment-8412 local; tests written (commentary_content_loaded_test, simple_text_viewer_test '8412'), running
next: verify tests fail on dev, fix commentary_content.dart:187 + simple_text_viewer.dart:3962 (linkSelectedLine), table of opening paths
heartbeat: 2026-12-29T05:47:22Z
wip: wip/fix-8412 f7ae3a180
done so far:
- tests fail on dev (commentary_content_loaded_test + simple_text_viewer_test '8412'); fix f7ae3a180 (linkSelectedLine in both double-click builders)
running: flutter test -j 1 $(cat 103 files: importers of commentary_content/simple_text_viewer + test/widgets/commentary + page_shape) on branch and on /home/user/base8421 (dev)
next: compare counts, merge-tree, table of opening paths in BODY, prbody/8412-fix
done: prbody/8412-fix 997f0d2 (READY, REAL SHOTS NEEDED), branch feat/select-opened-segment-8412 @ f7ae3a180; 2026-12-29T05:58:18Z
