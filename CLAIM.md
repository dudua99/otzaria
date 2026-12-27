claim: qa-load-hidden by worker 00-G at 2026-12-27T07:20:49Z
what: independent QA of prbody/load-hidden-fix (perf/hidden-tab-font-load-hidden @ c73895501) per QA.md + notes/load27.md + notes/btn.md section 0
instructions: QA.md + notes/load27.md + notes/round24.md + notes/btn.md
next: code review of the diff, own widget tests for quick sequences / split / second window, related tests base vs branch, then real-app probe (wip/fix-load-hidden tool) if time
heartbeat: 2026-12-27T07:54:03Z
done so far:
- code review of c73895501 (text_book_screen.dart +51/-1): deferral only when TickerMode off AND not a leaf of TabsBloc.currentTab; split panes, settings route over the shown tab, reparenting covered by the TickerMode fallback; font-family/nikud reloads stay immediate; per-tab font size is not persisted, so a hidden tab closed before being shown loses nothing.
- open question NOT proven: per-book font (enablePerBookSettings) of a tab still loading while hidden + a global font change in that window: dev applies per-book last, branch applies the global one at show. A widget test with real per-book file did not reach _loadPerBookSettings (neither on dev), so no claim.
- running: related tests (41 files importing text_book_screen/reading_screen) base /tmp/app vs branch /tmp/lh
next: counts; then the REAL-APP measurement per prbody/load-hidden-fix VERDICT (build tool/perf_probe/hidden_tabs_probe.dart from wip/fix-load-hidden on dev and on the branch, htrun.sh normal+weak, 5 interleaved runs) -> prbody/load-hidden-qa
wip: wip/qa-load-hidden 5784c445d (REVIEW.md: everything verified so far + exact next steps)
interrupted: 2026-12-27T08:03:46Z 00-G stopped at its 3 h run budget (not a failure); tests/analyze/format/conflicts/code review DONE, real-app measurement NOT started
next: step 1-3 of REVIEW.md in wip/qa-load-hidden (real-app probe dev vs branch normal+weak, the per-book question, then prbody/load-hidden-qa)

takeover: 2026-12-27T08:09:20Z from cf62dba by worker 00-C (resume step 1-3 of REVIEW.md in wip/qa-load-hidden)
heartbeat: 2026-12-27T08:12:19Z 00-C
done so far (00-C): env ready (Flutter 3.50.1 /opt/flutter, probe env /opt/otzaria-probe-env.sh via setup_linux_probe_env.sh of perf/action-probe-btn, library v44 at /root/.cache/otzaria-real-library/v44-20261218123905 verified); worktrees /home/user/dev (5d32e38bf) and /home/user/br (c73895501)
next: pub get + prepare_native_build_dependencies in both, copy tool/perf_probe/hidden_tabs_probe.dart from wip/fix-load-hidden (+ first-frame font check), flutter build linux --profile -t tool/perf_probe/hidden_tabs_probe.dart in both, htrun.sh 5 interleaved normal + weak
update 2026-12-27T08:34:36Z 00-C:
wip: wip/qa-load-hidden 37788d4 (probe/hidden_tabs_probe.dart = author's probe + HTFRAME first-frame font check + drag-and-back-hidden phase; probe/runall.sh)
done so far: both profile bundles built (/home/user/dev, /home/user/br); smoke run on dev OK (HTFRAME shows painted font per frame)
running: /home/user/m/runall.sh (5 interleaved normal + 2 weak per side, ~35 min); re-run = build bundles then runall.sh
next: htshow.py on /home/user/m/r/*.log, check HTFRAME of branch (first onstage frame = new font), write prbody/load-hidden-qa
heartbeat: 2026-12-27T08:35:12Z (loop 00-C)
heartbeat: 2026-12-27T08:50:15Z (loop 00-C)
heartbeat: 2026-12-27T09:05:17Z (loop 00-C)
done: prbody/load-hidden-qa 46fdc21 (READY; wip/qa-load-hidden ede69f5) 2026-12-27T09:07:24Z 00-C
heartbeat: 2026-12-27T09:20:20Z (loop 00-C)
heartbeat: 2026-12-27T09:35:22Z (loop 00-C)
heartbeat: 2026-12-27T09:50:25Z (loop 00-C)
heartbeat: 2026-12-27T10:05:27Z (loop 00-C)
