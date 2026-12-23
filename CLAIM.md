claim fix-8074s by worker 99-U7 at 2026-12-23T15:02:46Z
instructions: WORKER.md + notes/8074s.md + FIX.md
plan: shorten app.startup_contributions wording on PR #8105 branch; push to wip/fix-8074s; result prbody/8074s-fix
wip: wip/fix-8074s (not yet)
next: read PR branch fix/startup-permission-wording-8074

heartbeat: 2026-12-23T15:15:11Z
wip: wip/fix-8074s e96a7bedd (on top of PR branch 4f01e633e; 1 commit: label 'רכיבים בפתיחת התוכנה', description 113 chars, constants removed, tests updated)
done so far:
- new/updated tests fail on base lib (5 fails), pass with the change (labels + install_screen 53/53)
- shots env: flutter 3.50.1 /opt/flutter, WPE /opt/wpe-sdk (+icu72/avif15/dav1d6/libjpeg62), library v41
running: linux build + real shots BEFORE (upstream/dev 4ba95a19d) / AFTER (dev + 3 PR commits cherry-picked)
next: shots, test/plugins suite, analyze/format, BODY/VERDICT -> prbody/8074s-fix
heartbeat: 2026-12-23T15:30:14Z (loop)

done: prbody/8074s-fix 2200830c8 (READY; wip/fix-8074s e96a7bedd; shots qa-shots/8074s-real 67ce3aa61) 2026-12-23T15:41:16Z
heartbeat: 2026-12-23T15:45:17Z (loop)
