# btn-click300d — the first click on a library card selects at once, with Flutter's own recognizer (24.12 22:45, coordinator)

PR #8193 (FirstTapNow, 175 lines) was CLOSED by Y-PLONI: read the closing comment on it (a second click that starts inside kDoubleTapTimeout but is HELD longer: the first onTap fired while the button was still down; and the hand-written
layer keeps timers, a global waiting state and CPU-time windows). The maintainer wrote: a better response is welcome, but as a SIMPLE implementation built on Flutter's gesture recognizers, with input tests on all platforms.
Do not reopen #8193, do not reuse FirstTapNow.

## The simple way
`SerialTapGestureRecognizer` (package:flutter/gestures.dart, multitap.dart) is documented for exactly this case ("a list item that should be selected on the first tap and open on a double-tap"): it fires on every tap at once with `count`,
and handles hold, cancel, drag, other buttons and a second pointer itself. count 1 → select + preview; count 2 → open the book; count >= 3 → nothing.
- As small as possible: a RawGestureDetector (or one tiny widget, < 40 lines, no Timer, no Stopwatch, no static state) around the card where `GestureDetector(onDoubleTap:)` is today. It wins the arena over the InkWell's tap: check ripple,
  hover, focus, keyboard (Enter/Space), semantics tap (screen reader), long press / context menu on touch, drag of a card, buttons inside the card (menu, author link, check box).
- Selection gestures (multi-select active, Ctrl/Shift/Cmd): today a double click there changes nothing. Keep today's path there (plain GestureDetector) if the choice can be made at build time; for a modifier that is only known at the click,
  measure what each option does to the final selection for Ctrl+double click and Shift+double click; the end state must be the same as on dev. If that needs more than a few lines → leave those clicks out of the change.
- Preview pane closed: a click opens the book, so it stays exactly as today.

## The danger that killed the simple version before: weak computers
The recognizer's series ends by Timer(kDoubleTapTimeout). If the first click's work (preview build) blocks the UI thread for more than ~300 ms, the timer can run before the second pointer down and a real double click becomes two single ones:
the book does not open. Measure first: 200 real double clicks (100-250 ms apart) on --cpu weak, dev against the simple version. If even one is lost that dev does not lose:
- move the heavy part, not the recognition: count 1 paints the selection at once (cheap), and the preview content is loaded when the window has passed or on the first idle frame after it — never inside the click. Measure again.
- still losing → DROP the unit, write the numbers. No timers of our own, no CPU-time windows.
## Accept only if
200/200 as on dev; double click not slower than dev (alternating, weak and normal, >= 5 launches); click → visible selection >= 200 ms earlier; nothing else in the list above changes; tests with TargetPlatformVariant.all():
hold (250 ms gap + 130 ms held, the maintainer's case), cancel, drag away, two pointers, right/middle button, touch slop, triple click, keyboard, semantics, Ctrl/Shift/multi-select end state. Net lib lines <= +40.
Also covers the category cards (CategoryGridItem in the same file). Search results are NOT in this unit (btn-click300c waits for this one and for #8046).
Result prbody/btn-click300d-fix with a Hebrew BODY that says in one sentence why it is not #8193 again. Refs #1692. No PR, no comments.
