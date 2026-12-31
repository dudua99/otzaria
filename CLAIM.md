claim: qa-speed37 by worker 00-G at 2026-12-31T21:59:43Z
what: independent QA per QA.md of prbody/speed37-fix (perf/pdf-3112 @ fff1fd503)
instructions: QA.md + notes/dec31.md section speed37 (+ speed31)
wip: wip/qa-speed37 (none yet)
done so far: -
next: worktree of perf/pdf-3112, run its tests vs dev, adversarial tests (thumbnails render on tab switch, search tab auto, focus, commentary search clear/counter)
heartbeat: 2026-12-31T22:04:41Z diff reviewed (no fault found yet: ThumbnailsView via ListenableBuilder, NavPanelTabHeader listens itself, search field autofocus cached; panel: empty query+empty counts shows nothing). flutter 3.50.1 in /root/fl, worktrees /root/qa (branch) /root/base (dev 0cb9cc1b4); needed apt libgtk-3-dev for super_native_extensions.
next: new tests branch/base, related tests -j 1 both, adversarial tests
heartbeat: 2026-12-31T22:25:17Z (loop) related tests running /root/m/rel-*.txt
done: prbody/speed37-qa c8a172a (READY, no commits on perf/pdf-3112) 2026-12-31T22:34:49Z
