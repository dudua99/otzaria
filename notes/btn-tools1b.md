# btn-tools1b — calendar: a click on a day does not rebuild the top bar's buttons (25.12 00:45, coordinator)

Continue prbody/btn-tools1-fix (VERDICT: C1 is the candidate; FILES.tsv 47 files not read; tools1_test.dart, run.sh). Base upstream/dev. calendar_screen.dart is held by #8113 (print): touch it only where that PR does not.
1. C1: on a day click only the date text of CalendarTopBar changes, but 22 AppIconButton + 10 BarButton are built again (~1,800-2,400 of 3,659 widgets). Smallest change that builds only the text (BlocSelector around the date label, or a buildWhen); no new layer. Lesson of #8207: no kept closure may hold an old state: every onPressed that uses the selected day must read it live. List every closure of the bar and what it reads.
   Tests: number of button builds on selectDate (fails on dev), the bar equal to dev in the narrow / medium / wide layouts, jump-to-date search (`_pendingJumpDate`), change of city / view / language / theme, print / add event / copy after several day clicks work on the NEW day.
2. Then measure weak + normal (settled): open the calendar, next / previous month, day click, week view, jump to date, settings / events / times panel, the tools launcher, measurement converter, gematria. Over the budget → take apart; else write "fine".
3. FILES.tsv / ACTIONS.tsv go on from there.
Rules notes/round24.md + notes/btn.md section 0. Branch perf/calendar-topbar-btn-tools1b. Result prbody/btn-tools1b-fix. `Refs #1692`. No PR, no comments.
