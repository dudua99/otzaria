claimed: 2026-12-25T08:47:12Z by worker 00-E
task: real-app captures for prbody/8173-qa per notes/linuxshots/SHOTS.md -> qa-shots/8173-real, then prbody/shots-8173-fix
instructions: WORKER.md + notes/linuxshots/SHOTS.md
progress 2026-12-25T08:52:06Z:
wip: none (harness only, nothing committed to app code; harness integration_test/shots_8173_test.dart local)
done so far:
- env ready (Flutter 3.50.1, WPE 2.48.7 + lunar libs + libjpeg62, library v41 db sha verified, qa491 model+vectors downloaded sha verified)
- BEFORE = upstream/dev 33c88bb0f; AFTER = cherry-pick 995bb7855 63f83f4a3 a2af68b4d onto it
next: runs before/notdl, after/notdl, after/installed (installs semantic data via staged import), before/installed; then qa-shots/8173-real + prbody/shots-8173-fix
done: prbody/shots-8173-fix 77ea2ae7a (images qa-shots/8173-real b2a31cf33, report prbody/8173-shots 7fba87d34) 2026-12-25T09:07:59Z
