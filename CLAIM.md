claim: fix-8037r
time: 2026-12-23T13:48:44Z
worker: 99-U9
what: #8037/#6826 round 2 — thumb must not move when only the height estimate changes (pixel model kept)
instructions: FIX.md + notes/8037r.md (+ prbody/8037s-fix, wip/fix-8037s)
wip: wip/fix-8037r (none yet)
next: read 8037s results, set up env
heartbeat: 2026-12-23T14:01:30Z
wip: wip/fix-8037r a84a4b239
done so far:
- failing test bb679ed0b (2 tests '#8037' in test/widgets/scrollable_positioned_list_scrollbar_test.dart) fails on dev 5d9aabf7e
- fix in _updateMetrics/_shownProgress: metrics-only change (no scroll this frame, anchor same) keeps the shown ratio; movement = proportional toward edges; drag/viewport change = physical. all 65 tests pass
next: extra tests (wheel after open, track click, Home/End, resize), then real-app measurement attempt, analyze/format/ui_lint, merge-tree
heartbeat: 2026-12-23T14:06:15Z
wip: wip/fix-8037r b59695d0f (test bb679ed0b + fix b59695d0f; 72/72 scrollbar tests)
done so far:
- fix final: _shownProgress (metrics-only change keeps the thumb; scroll/drag = proportional; track click = physical target; viewport change = physical)
- running related tests (160 files from /tmp list: importers of the scrollbar/text views) branch vs base
- Linux env setup running (/tmp/w/env/setup.sh: apt, WPE, lunar libs, libjpeg62, v41 DB)
next: real-app measurement harness (integration_test, local only) opening יבמות/שבת/טור/בראשית in the middle, log thumb top per frame for 10 s, before/after
heartbeat: 2026-12-23T14:26:18Z (loop) — real-app measurement build/run in /home/user/app (/tmp/w/env/run.sh)
heartbeat: 2026-12-23T14:30:42Z
done so far:
- branch fix/scrollbar-thumb-stable-on-estimate-8037 f436adad5 pushed (rebased on dev 2c5b691f1): test 59c5862d3 + fix f436adad5; scrollbar file 72/72, dev 63 pass 2 fail
- real app (Linux/Xvfb, DB v41): dev thumb moves with fixed anchor (יבמות 294.6->282.8, טור 294->408); fix: 0 moves in 6 openings. logs /tmp/w/before_log.txt (copied into BODY)
- branch 160 related test files: +1940 -4 (4 = helper files without main)
next: base run of the same 160 files (/home/user/base, log /tmp/w/base.log), then push prbody/8037r-fix
heartbeat: 2026-12-23T14:41:20Z (loop) — real-app measurement build/run in /home/user/app (/tmp/w/env/run.sh)
done: prbody/8037r-fix d69a1b185 (READY; branch fix/scrollbar-thumb-stable-on-estimate-8037 f436adad5) 2026-12-23T14:47:52Z
