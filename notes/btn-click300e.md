# btn-click300e — last round of the instant first click in the library (24.12 23:58, coordinator)

Read first: notes/btn-click300d.md, prbody/btn-click300d-fix (VERDICT, BODY), notes/round24.md. Start from perf/first-tap-serial-btn-click300d @ 5be6b80d0 (rebase on dev). Raw data and scripts: wip/fix-btn-click300d-2.

btn-click300d is NOT READY: on weak the branch opened 191/200 real double clicks, dev 195/200. The difference alone is not significant, but the branch loses in the MIDDLE of the window (98-180 ms). Owner's rule: a double click must never get worse. Doubt = rejected.

## Step 1: know the reason (before any change)
Log inside the app (local, not committed): time of every pointer down / up as it reaches GestureBinding, the event's own `timeStamp`, the count the recognizer gave, the start and end of every frame > 30 ms. Run 100 double clicks weak on dev and on the branch. For every lost one say which: (a) the X server / xdotool never delivered it; (b) delivered late because the UI thread was busy, and the timer had fired first; (c) `kDoubleTapSlop` / `kDoubleTapMinTime`.
(a) is noise on both sides and does not count. Only (b) counts.

## Step 2: the fallback
- Click 1: ONLY the card's selected look (colour/border) and the focus, on the next frame. No preview build, no bloc event that rebuilds the library screen. Count the widgets built between click 1 and the end of the window: must be a few dozen (the two cards), not the panel.
- The preview content comes when the series window has passed (as today, ~300 ms after the click), or at once when the user does something else. Reading the DATA of the preview in the DB worker may start at click 1, if its result does not touch the UI thread before the window is over.
- Second click: opens; the preview of a book that is being opened is not built.
- Keep it small: the target is less code than 300d (+69 net lines). If the delayed preview needs its own timer or a global state → STOP, that is what #8193 was closed for. Look for the end of the window in what the recognizer / the existing `_BookCardDoubleTapRecognizer` already gives.

## Step 3: proof
- Real double clicks (xdotool), interleaved dev/branch, 4 launches a side, 100 each, weak: losses of kind (b) on the branch <= dev, gap by gap. The same on normal, 100 a side: 0 lost of kind (b).
- Single click: time to the selected look (weak + normal), time to the finished preview (must not be later than dev).
- All tests of 300d stay; the ones about "preview at once" become "look at once, preview after the window".
- Held second click, drag, touch, right/middle button, Ctrl/Shift, triple click: as in 300d.
Result:
- READY only if no kind (b) loss is added and the preview is not later than today.
- Otherwise write DROP with the reason. Then this subject is finished; no further round.

Branch perf/first-tap-look-btn-click300e. Result prbody/btn-click300e-fix (VERDICT, BODY in Hebrew, short). `Refs #1692`. No PR, no comments.
