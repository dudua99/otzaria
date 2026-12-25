claim: fix-shots-8225
time: 2026-12-25T09:52:58Z
worker: 00-A
instructions: QUEUE.md line shots-8225 + notes/linuxshots/SHOTS.md + prbody/8225-qa
wip: wip/fix-shots-8225 (none yet)
done so far: -
next: read prbody/8225-qa VERDICT/BODY and SHOTS.md, build before/after, capture
progress 2026-12-25T09:58:04Z: env native Ubuntu 24.04 per SHOTS.md (apt, Flutter 3.50.1, WPE 2.48.7 + lunar libs + libjpeg62 in /opt/wpe-sdk/lib), library v44-20261218123905 seforim.db (sha256 of parts verified vs manifest). BEFORE = upstream/dev 8e3de824c; AFTER = cherry-pick ec9929f3e+24528d607. Running: flutter build linux --debug (before). PDF: generated test PDF with nested outline (my own content).
next: write integration_test/shots_8225_test.dart (open PdfBookTab with openLeftPane), capture before/after
progress 2026-12-25T10:08:39Z: BEFORE captured clean (no indexing/toast, Hebrew UI) from 8e3de824c; running AFTER (local cherry-pick). harness in prbody later
done: prbody/shots-8225-fix f55daaff747143a89b515c0116516e4d5e850b9c (shots qa-shots/8225-real 6b5fc8c83, report prbody/8225-shots 6a074b2c6) 2026-12-25T10:12:03Z
