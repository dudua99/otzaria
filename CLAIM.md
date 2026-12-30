claim: shots30 at 2026-12-29T23:57:21Z by worker 99-U9
what: real-app screenshots seg8493 / report8494 / selmark8484 per notes/new29d.md section shots30
instructions: WORKER.md + FIX.md step 8 + notes/linuxshots/SHOTS.md + notes/new29d.md shots30
wip: wip/fix-shots30 (none yet)
next: read SHOTS.md, build dev + merged branches
progress 2026-12-30T00:02:06Z: env ready (Flutter 3.50.1, WPE 2.48.7 + lunar libs, library v44 extracted), building dev bcaafd11b linux debug.
(c) selmark8484 already has qa-shots/selmark8484-real -> only seg8493 + report8494.
next: write integration_test/shots30_test.dart (local only), run before/after.
progress 2026-12-30T00:22:26Z: harness /tmp-only (integration_test/shots30_test.dart) works on dev for seg panel (ברכות page shape) + 3 menu previews (בראשית מפרשים/קישורים, רשב"א על ברכות מפרשים נוספים). AFTER = bcaafd11b + 83ad7b8f4 7e1782bed 69636aac8 1dac78d2f 033eae2f7 (clean cherry-pick).
next: final before/after runs, push qa-shots/seg8493-real + qa-shots/report8494-real, prbody/shots30-fix.
done: prbody/shots30-fix a6f80af44962ebc2bd76f078e879193507db106e (2026-12-30T00:40:31Z)
