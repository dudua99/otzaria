claim: fix-btn-tools1b
time: 2026-12-24T23:20:05Z
worker: 99-U8
instructions: WORKER.md + notes/btn-tools1b.md + notes/round24.md + notes/btn.md section 0
plan: C1 calendar top bar rebuild on day click; measure
wip: wip/fix-btn-tools1b 3df6f3e
instructions: WORKER.md + notes/btn-tools1b.md + notes/round24.md + notes/btn.md section 0
done so far:
- read calendar_screen.dart BlocBuilder (300) + CalendarTopBar call; read calendar_top_bar.dart build/didUpdateWidget/_withClose
- closure inventory + proposed change + test list: HANDOVER.md in wip/fix-btn-tools1b (print button captures the screen's old state = the #8207 trap)
- #8113 touches calendar_screen.dart only at lines 9 and 858-885
interrupted: 2026-12-24T23:21:29Z the run's 3-hour budget ended (worker 99-U8 did btn-settings1 first); nothing implemented
next: implement the change in calendar_top_bar.dart per HANDOVER.md on perf/calendar-topbar-btn-tools1b from upstream/dev, tests 1-5, then measure 'calendar select day' 5+5 normal/weak
takeover: 2026-12-25T07:48:45Z from 223d67961 by worker 00-E
progress 2026-12-25T07:53:50Z (00-E): flutter 3.50.1 ok; branch perf/calendar-topbar-btn-tools1b from upstream/dev 5d1510840; writing test test/tools/calendar/widgets/calendar_top_bar_rebuild_test.dart then cache of bar buttons keyed on their inputs (per HANDOVER.md)
progress 2026-12-25T07:59:22Z: failing test committed d55c6d495 (4 fail on dev: 3 widths + next month: 8-10 BarButton builds); wip: wip/fix-btn-tools1b-00e (old wip/fix-btn-tools1b is an orphan handover commit, not fast-forwardable). next: implement cache in calendar_top_bar.dart
progress 2026-12-25T08:02:32Z: fix committed; wip: wip/fix-btn-tools1b-00e2 efd672ed8 (test 8 top-bar BarButton builds per day click on dev -> 0). next: related tests branch vs base, analyze, ui_lint, then measure (real app)
progress 2026-12-25T08:04:52Z: fix compacted (net lib +30), wip/fix-btn-tools1b-00e3 3bb739a46; running test/tools/calendar branch then base (logs /tmp/br_cal.log,/tmp/base_cal.log). next: real-app measure per prbody/btn-tools1-fix run.sh
progress 2026-12-25T08:09:03Z: restructured to avoid #8156 conflict (trailing Row stays in build); net lib +34; wip/fix-btn-tools1b-00e4 815bf8b2b; suites running (branch /tmp/br_cal.log, base /home/user/base /tmp/base_cal.log); probe setup running /root/w/setup.sh (log /root/w/setup.log). next: measure 'calendar select day' + 'next month' 5 runs normal+weak base vs branch
heartbeat: 2026-12-25T08:24:33Z (loop; measuring: /root/w/measure.sh, status /root/w/out/status.txt, results pushed to wip/fix-btn-tools1b-meas)
heartbeat: 2026-12-25T08:39:36Z (loop; measuring: /root/w/measure.sh, status /root/w/out/status.txt, results pushed to wip/fix-btn-tools1b-meas)
heartbeat: 2026-12-25T08:54:38Z (loop; measuring: /root/w/measure.sh, status /root/w/out/status.txt, results pushed to wip/fix-btn-tools1b-meas)
heartbeat: 2026-12-25T09:09:41Z (loop; measuring: /root/w/measure.sh, status /root/w/out/status.txt, results pushed to wip/fix-btn-tools1b-meas)
progress 2026-12-25T09:20:41Z: C1 measured (5 launches normal+weak, wip/fix-btn-tools1b-meas): day click 3389->2771 widgets normal (2753 weak), next month 8519->7946; times within noise. Remaining top bar on day click = 18 widgets; rest is CalendarTimesPanel (1068 in widget test, 22 bell AppIconButtons, day-dependent). step 2 scenario /root/w/tools1b_test.dart running on branch build (s2-*). next: write prbody/btn-tools1b-fix
heartbeat: 2026-12-25T09:24:43Z (loop; measuring: /root/w/measure.sh, status /root/w/out/status.txt, results pushed to wip/fix-btn-tools1b-meas)
progress 2026-12-25T09:38:15Z: final branch perf/calendar-topbar-btn-tools1b-v2 d6d303cb4 (the non -v2 branch has a wrong commit message, ignore); suite branch 695/12/0, base 687/12/0; BODY drafted (/tmp/pbt). s2 scouting running. next: s2 table into VERDICT, push prbody/btn-tools1b-fix
heartbeat: 2026-12-25T09:39:46Z (loop; measuring: /root/w/measure.sh, status /root/w/out/status.txt, results pushed to wip/fix-btn-tools1b-meas)
done: prbody/btn-tools1b-fix cda80576a (NOT READY: BELOW THRESHOLD -18% widgets; branch perf/calendar-topbar-btn-tools1b-v2 d6d303cb4 complete) 2026-12-25T09:46:46Z
