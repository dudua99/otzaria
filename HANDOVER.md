# btn-tools1b — handover (99-U8, 24.12 23:35Z; the run's 3-hour budget ended before the change)

Nothing implemented yet. Base upstream/dev 6bd20bed1. calendar_top_bar.dart is free; #8113 touches calendar_screen.dart only at lines 9 (import) and 858-885 (print), NOT the BlocBuilder (300) nor the CalendarTopBar call (~455-490).

## Why every button rebuilds on a day click
calendar_screen.dart:300 `BlocBuilder<CalendarCubit, CalendarState>` has no buildWhen; it builds a NEW `CalendarTopBar(state: state, ...)` with new closures on every
state. CalendarTopBar.build (calendar_top_bar.dart:622) creates all buttons again: prevBtn, nextBtn, todayBtn, jumpBtn, settingsBtn, eventsBtn, timesBtn, printBtn
(BarButton), viewSwitcher (AppSegmentedControl), trailingActions (google status + dividers), then AppTopBar in 3 layouts (narrow/medium/wide by LayoutBuilder).
Only `_buildDateText` (and `_buildCurrentDateHint`, `_pendingJumpDate` in didUpdateWidget:152) depend on the selected day.

## Closure inventory of the bar (what each reads) — #8207 rule
| control | closure | reads | risk if a kept widget holds an old closure |
|---|---|---|---|
| קודם / הבא | _withClose(widget.onPreviousPeriod / onNextPeriod) | screen: `() => context.read<CalendarCubit>().previous()/next()` (live) ; _withClose reads widget.isJumpToDateSearchOpen at BUILD time | none for the cubit call; the close-search wrapper must be decided at press time |
| היום | _withClose(widget.onJumpToToday) | live cubit read | same |
| מעבר לתאריך | widget.onToggleJumpToDateSearch | screen State method | none |
| הגדרות / אירועים / זמנים | _withClose(widget.onToggle*) | screen State methods (live) | icon/selected depend on isSettingsPanelOpen / isSidePanelVisible / activeSidePanelView |
| הדפסה | _withClose(widget.onPrint) | screen: `() => _togglePrintCalendar(context, state)` captures the screen's `state` AT BUILD | HIGH: a kept print button would print the OLD day. Must read live (`widget.onPrint` at press time, or the screen passes a closure that reads `context.read<CalendarCubit>().state`) |
| שבוע/חודש | onChanged: _withClose(() => widget.onViewChanged(view))() | reads widget at press time | none |
| jump search field | _handleJumpDateChanged / _submitJumpDateSearch / parseInputDate | widget.state.selectedGregorianDate, widget.parseInputDate (screen closure captures context only) | reads `widget` live → fine |
| google sync chip | none (display) | state.googleCalendarEnabled/SyncInProgress/SyncError/Connected, widget.isOfflineMode, Theme | display inputs |

## Proposed change (smallest)
In _CalendarTopBarState keep the button row widgets (everything except the date slot and the inline search field) as cached instances, rebuilt only when a
record of their inputs changes: (AppDensity isCompact, isJumpToDateSearchOpen, isSettingsPanelOpen, isSidePanelVisible, activeSidePanelView, state.calendarView,
googleCalendarEnabled, googleCalendarSyncInProgress, googleCalendarSyncError, googleCalendarConnected, isOfflineMode). Every onPressed in them must be
`() => _withClose(widget.onX)()` so the State's CURRENT widget is read at press time (fixes the print risk too). Theme/Directionality reads happen inside
BarButton/divider builds → their elements depend on the InheritedWidgets and still rebuild on theme change (verify with a test anyway).
Alternative considered: buildWhen on the screen BlocBuilder → rejected: the grid / side panel get `state` from that builder.
Each cache input needs its own invalidation test (round24: caches must say what invalidates them).

## Tests to write (from notes/btn-tools1b.md)
1. count: BarButton + AppIconButton builds on `selectDate` = 0 (dev: 32 buttons, ~1,800-2,400 widgets of 3,659).
2. bar equal to dev in narrow / medium / wide (find the same buttons, same selected states).
3. jump-to-date search: open, type, day click while open, close — `_pendingJumpDate` behaviour unchanged.
4. city / view / language / theme change rebuild the affected parts.
5. print / add event / copy after several day clicks act on the NEW day (print is the dangerous one, see table).

## Measuring
Scenario tools1_test.dart + run.sh in prbody/btn-tools1-fix; environment notes: notes/btn.md section 7. Use --only 'calendar select day' and 5 launches per side, normal + weak.
