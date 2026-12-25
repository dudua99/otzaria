claim: 2026-12-25T09:46:57Z
worker: 00-E
instructions: WORKER.md + notes/linuxshots/SHOTS.md, QUEUE row shots-8176 (prbody/8176-qa)
wip: wip/fix-shots-8176 (none yet)
done so far: -
next: read prbody/8176-qa VERDICT/BODY, set up Linux build env
progress 2026-12-25T09:53:06Z: env ready (Flutter 3.50.1, WPE 2.48.7 + lunar libs + libjpeg62, library v41 db sha ok). BEFORE=upstream/dev 8e3de824c, AFTER=local cherry-pick of 482d4fd89 39fa407f4 94a70d016 f07ab884a (=7846e57c8). Harness: integration_test/shots_8176_test.dart (burst xwd frames during page-shape open of שו"ע או"ח). Running BEFORE build now (flutter test -d linux).
heartbeat: 2026-12-25T10:08:09Z (loop)
progress 2026-12-25T10:08:30Z: harness uses the app's openBook (page-shape view remembered, default commentators). Finding so far: BEFORE text painted w/o markers then markers (cold 1.7s->8.9s, warm 0.9s->2.3s); AFTER loader then text once with markers, but in one AFTER warm run the loader stayed ~5s (cap 3s?). Re-running both phases with 4 bursts each (cold, warm x3) + max-frame-gap logging to separate variance from a regression.
done: prbody/shots-8176-fix db1c82c28 (images qa-shots/8176-real 21f6050af, REPORT also prbody/8176-shots 7a3faf7ca) 2026-12-25T10:19:32Z
