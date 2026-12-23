claim fix-8060a by worker 99-U7 at 2026-12-23T08:29:16Z
instructions: FIX.md + notes/ms23.md section 8060a + notes/in/8060.md
next: start
heartbeat 2026-12-23T08:39:03Z
done so far:
- dev 5d9aabf7e: widget test (panel) proves: default scope "ספר זה" for both books; tapping "קטגוריה" in רי"ף immediately writes to "תלמוד בבלי" (dropdown default = most general); טורי אבן then opens in category scope "תלמוד בבלי" and any change (hide column) overwrites רי"ף. Narrow "רי״ף" category protects רי"ף but leaves a stale "תלמוד בבלי" copy.
- 0.9.98.3: live change on screen with nothing saved falls back to getParentCategory = "תלמוד בבלי" (removed on dev by 66e3c7bac / PR #5561, #5232).
next: run the same panel test on 0.9.98.3 (flutter 3.47.7 in /tmp/f347), write VERDICT/BODY/REPLY
done: prbody/8060a-fix 6e8900009da8bf970d89478ffcd266280ad78fc2 (2026-12-23T08:42:00Z)
