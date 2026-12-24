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
