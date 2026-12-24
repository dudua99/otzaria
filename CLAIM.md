claim: btn-click300d
started: 2026-12-24T20:37:09Z
worker: 99-U8
instructions: notes/btn-click300d.md + notes/round24.md + notes/btn.md section 0
next: read notes
wip: wip/fix-btn-click300d c6c83ed97
done so far:
 - lib change (SerialTapGestureRecognizer inside AppCard: onSecondTap + secondTapAllowed; book card + folder card; modifiers/selection keep the DoubleTap path): c6c83ed97, net lib +50
 - tests taken from perf/first-click-now-btn-click300 (links_test group + multi_select group), running
next: tests (hold/drag/right button/keyboard/semantics/variant all), then dev vs branch builds, 200 real xdotool double clicks weak (scripts from wip/qa2-btn-click300)
heartbeat: 2026-12-24T20:48:46Z
2026-12-24T20:57:02Z progress:
wip: wip/fix-btn-click300d c7d3fc3eb (tests fdfe95a66 + change c7d3fc3eb on upstream/dev f5804bbf2)
done so far:
 - design: SerialTapGestureRecognizer inside AppCard (onSecondTap/secondTapAllowed, primary button only), book + folder cards with preview on; selection gestures: first tap acts now, second restores LibraryBookSelection.state snapshot (end state = dev, rapid modifier test passes). Net lib +66 (over the +40 target).
 - links_test + multi_select_test: 178 pass on branch (incl. #8193 behaviour tests + new input tests x TargetPlatformVariant.all)
 - running: profile builds of /tmp/w/dev (dev) and /tmp/w/wt (branch) with xdo300 scenario (/tmp/w/build.sh); scripts from wip/qa2-btn-click300
next: 200 real xdotool double clicks weak dev vs branch (run.sh <wt> <tag> weak 100, twice each), then normal, then related suites, prbody
2026-12-24T21:10:29Z progress:
wip: wip/fix-btn-click300d (code: tests fdfe95a66 + change 5be6b80d0 on branch perf/first-tap-serial-btn-click300d, not pushed yet; merge with #8046 head 6a110a34d clean)
 - running: real xdotool double clicks weak: dev 100 / branch 100 / dev 100 / branch 100 (/tmp/w/chain.sh, run.sh from wip/qa2-btn-click300); dev-weak1 partial 41 ok / 4 lost
 - running: related suites (101 files) on branch; new tests on dev (expected failures)
next: collect xdo results -> prbody/btn-click300d-fix (BODY draft ready)
heartbeat: 2026-12-24T21:12:02Z (loop)
heartbeat: 2026-12-24T21:27:05Z (loop)
2026-12-24T21:29:29Z progress:
 - weak real double clicks round 1: dev 96/100 (lost gaps 60,67,69,133), branch 97/100 (lost 64,142,147). Saved wip/fix-btn-click300d-2 c909f33d6 (click300d/*.results).
 - related suites (101 files): branch 2296 pass / 3 skip / 0 fail; new tests on dev: 18 fail (all immediacy), multi-select end-state tests pass on dev.
 - running round 2 (dev 100 + branch 100).
next: round 2 results -> prbody/btn-click300d-fix (drafts in wip click300d/BODY.md)
heartbeat: 2026-12-24T21:42:07Z (loop)
2026-12-24T21:52:33Z done: prbody/btn-click300d-fix a9534b034 (NOT READY: weak real double clicks branch 191/200 vs dev 195/200). Code: perf/first-tap-serial-btn-click300d @ 5be6b80d0; results wip/fix-btn-click300d-2 b8febcad1.
next (for a new unit): fallback of notes/btn-click300d.md — count 1 paints the selection only, preview content after the window; re-measure 200+200 weak.
