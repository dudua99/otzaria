NOT READY
WEAK DOUBLE CLICKS LOST: real xdotool double clicks on --cpu weak: branch 191/200 opened, dev 195/200 (lost at gaps 98-180 ms on the branch, i.e. inside the window). The note's rule: "if even one is lost that dev does not lose" -> next step is the fallback of notes/btn-click300d.md (count 1 paints the selection only; the preview content is built after the window / on the first idle frame after it), measure again; still losing -> DROP. Code + tests are ready to build on.
Branch: perf/first-tap-serial-btn-click300d @ 5be6b80d0 (2 commits on upstream/dev f5804bbf2: tests fdfe95a66, change). Merge with #8046 head 6a110a34d: clean (an earlier version touched the line after `int? linkPointer;` — moved). Refs #1692. Not #8193: no own tap widget, no timers, no global waiting state, no CPU-time windows.
PR title: ביצועים: לחיצה אחת על כרטיס בספרייה בוחרת מיד (SerialTapGestureRecognizer)

## What changed (lib, net +69 lines)
- lib/widgets/layout/app_card.dart (+40): `onSecondTap` / `secondTapAllowed`. When set, a RawGestureDetector (opaque, inside the InkWell) with a `SerialTapGestureRecognizer` subclass (primary button only — the base recognizer accepts every button): count 1 → card focus (as InkWell.onTapUp did) + `onTap`; count 2 → `onSecondTap`; >= 3 nothing. It wins the arena at its own pointer-up, so the InkWell's tap is rejected.
- lib/library/view/grid_items.dart: `BookGridItem.firstTapSelects` (preview on) → AppCard.onSecondTap = onBookDoubleTap; the old `_BookCardDoubleTapRecognizer` stays for preview off (allow = !firstTapSelects && not a link pointer); link pointers stay out of both (the old "consume once" reset is gone: pointer ids never repeat). `CategoryGridItem.onCategoryDoubleTap` → AppCard.onSecondTap (both layouts).
- lib/library/view/library_browser.dart: folder card no longer wrapped in GestureDetector(onDoubleTap); book card passes firstTapSelects; selection gestures: the click stores `_selection.state` before acting, the second click of the series restores it (preview on only).
- lib/library/models/library_book_selection.dart (+11): `state` getter/setter (books in order + anchor).

## Why the selection snapshot (the "few lines" question of the note)
Option "selection clicks keep the old waiting recognizer" (tried first): Ctrl/Shift+double end state = dev, but the existing regression test `rapid modifier clicks keep their own gesture, preview=true` (e0cd6e9d5) FAILS: a plain click on book B 50 ms after Ctrl+click on A is decided before A's waiting click selects A → B is previewed instead of toggled (1 selected instead of 2). Option "selection clicks immediate, second click does nothing": Ctrl+double toggles once, Shift+double selects a range (dev: nothing). Option chosen: immediate + restore on the 2nd click → all end states = dev (Ctrl+double on unselected/selected keeps order, Shift+double, double with a selection, rapid modifier test). Cost: ~14 lines, and the check mark shows for the moment between the two clicks of a selection double click.

## Real double clicks (xdotool, X server, real app, library v44, card 'בראשית', preview on, gaps 60→280 ms)
Weak profile (one core, 40% quota, 4 GB; probe perf/action-probe-btn 7bdcdab4a+, i.e. >= 68c650bb3; raster outside the quota), alternating builds dev f5804bbf2 / branch 5be6b80d0, 100 double clicks per launch, gaps 60 -> 280 ms evenly:
| launch | dev | branch |
|---|---|---|
| 1 | 96/100 (lost gaps 60, 67, 69, 133) | 97/100 (lost 64, 142, 147) |
| 2 | 99/100 (lost 107) | 94/100 (lost 60, 98, 116, 129, 138, 180) |
| total | **195/200** | **191/200** |
A lost one = no tab opened (not instrumented: most likely the second click was counted as a new first click). Dev also loses ~2.5% here (the earlier QA saw dev 42/50 and 99/100), so part of it is the X/harness; but the branch loses more and in the middle of the window (98-180 ms), where dev lost only one (107/133). Not proven (no event log in the app), but it fits the danger in the note: the first click now builds the preview on the UI thread, the series timer (kDoubleTapTimeout, started at the first up) runs out before the second pointer-down is handled.
Normal profile: not measured in this unit (the earlier QA measured the same behaviour 50/50 on both).
Files: wip/fix-btn-click300d-2 click300d/ (results, tsv, run.sh/xdo300.sh/xdo300_test.dart from wip/qa2-btn-click300, build.sh, chain.sh). Reproduce: tool/perf_probe/setup + fetch_real_library.sh --with-index; build.sh <worktree> for dev and branch (scenario xdo300_test.dart copied to integration_test/action_probe/); chain.sh (run.sh <wt> <tag> weak 100, alternating).

## Tests
- links_test + multi_select_test on the branch: 178 pass. New/added cases: group "לחיצה ראשונה ברשת פועלת מיד" (9 behaviour tests taken over from #8193: book/folder select at once, folder double click enters, triple = one select + one open, two slow clicks, preview off as today, bouncing button book/folder, second click on another book) + new subgroup "קלט מכל סוג, בכל הפלטפורמות" with TargetPlatformVariant.all(): held second press (250 ms gap + 130 ms held: no open while held, open on release), cancel + drag away, touch slop, two pointers, right/middle button double click, semantics tap; desktop(): first click focuses the card, Space selects; multi-select (x grid/list): Ctrl+double unselected, Ctrl+double selected keeps order, Shift+double no range, double with a selection.
- On dev (upstream f5804bbf2) the same files: 160 pass / 18 fail — all 18 are the "at once" assertions (book, folder, triple, held x6, touch slop x6, focus x3); every end-state test (multi-select, cancel, drag, buttons, two pointers, semantics, bounce, preview off) passes on dev too = same behaviour.
- Related suites, 101 files (every test importing app_card/grid_items/library_browser/library_book_selection + test/library/view + test/widgets/layout): 2,296 pass / 3 skip / 0 fail.
- dart analyze (changed dirs) clean; dart format --set-exit-if-changed clean on the 6 files; dart tool/ui_lint_cli.dart exit 0.

## Not done / for QA
- Action-probe timing (single click book/folder, open by double click; >= 5 launches weak + normal) NOT run in this unit (time went to the 200+200 real double clicks). The user-visible gain is the removed kDoubleTapTimeout wait (300 ms, a timer): proven deterministically by the widget tests (selection on the first frame vs after 300 ms on dev); the same behaviour as #8193 measured 519 → 114 ms normal. Scenario: wip/qa-btn-click300 qa-btn-click300/click300_test.dart.
- Ripple (InkWell): a short click shows no ripple now (the selection appears instead); a press > 100 ms starts the ripple and it fades on release; dev shows the full ripple 300 ms late. From the code of BaseTapGestureRecognizer/InkWell, not filmed. Put to the maintainers in BODY.
- Net lib lines +69 > the +40 target (AppCard API 2 params, selection snapshot ~14).
- Process note: wip/fix-btn-click300d was force-pushed once by mistake (own wip branch); the rest of the wip is on wip/fix-btn-click300d-2.
