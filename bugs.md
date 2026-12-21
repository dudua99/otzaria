# bugs — journey B (dev a1ec7517, Linux debug build via flutter test, library v44)

## B-1 (from first run, step B06b) "הדף/פרק הקודם" wastes one click
From the middle of בראשית נ: click 1 → start of נ; click 2 → stays in נ (top of screen shows end of מט, לג and heading "פרק נ");
click 3 → מט. One click does nothing visible.

## B-2 (B07) Leaving a text selection open, going to Settings and back freezes the reader (debug build)
Steps: in בראשית מז select a pasuk with mouse drag → right-click → "העתק כ..." → "כמו בתצוגה" (selection stays) →
nav rail "הגדרות" → search "העתק" → "העתקת הכותרת" → "שם וכותרת" → nav rail "עיון".
Result: every frame throws `Matrix4 entries must be finite` (FollowerLayer.addToScene, scheduler callback); the screen
keeps showing the Settings page although "עיון" is selected in the rail, and every pointer event fails the hit-test
assertion (`transform.getRow(2) == Vector4(0,0,1,0)`), i.e. nothing can be clicked. The NaN follower is the text
selection toolbar (`_SelectionToolbarWrapper` → `CompositedTransformFollower` with NaN transform) whose leader is no
longer on screen. Pressing Esc clears the selection and everything works again (a beginner would not guess Esc).
In a release build the assertions are off — the visible effect there was not verified.

## B-3 (B11) The "הידעת?" tip covers the Settings button of the navigation rail
The tip card (bottom corner, ~@1179..1501 × 595..829 at 1536×864) lies over "הגדרות" in the rail (@1462,802). A click on
"הגדרות" lands on the tip and nothing happens (no feedback). Only after "הבנתי" does "הגדרות" work.

## B-4 (BS4) Renaming a workspace does not save
"שולחנות עבודה" → pencil "שנה שם" → type a new name → Enter (also tried: click outside, Esc) → the card shows the old
name "שולחן עבודה 1" again. No confirm button found. (Typed with the harness; could be a harness limit — not verified.)

## B-5 (B03b/B11) "טעמי המקרא — כמו הניקוד" stays off after turning טעמים off and on again
Both in the reader menu and in Settings › בהעתקה. "חזור לברירת המחדל" restores it.
