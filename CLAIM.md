claim fix-8055a (worker 99-U1)
started: 2026-12-23T08:31Z; heartbeat 2026-12-23T08:56:23Z
instructions: FIX.md + notes/ms23.md section 8055a + notes/in/8055.md
wip: wip/fix-8055a (not yet)
done so far:
- physical RIGHT column = config key 'left' (page_shape_default_commentators.dart: position 0 -> 'left'; Row is RTL) = single _CommentaryPane with חלקת מחוקק by default; key 'right' = בית שמואל.
- v41 DB: SA EH (book 384) -> חלקת מחוקק (3809) 2261 COMMENTARY links, 922 src lines 5..2190; 73 non-monotonic.
- built a real-data widget test (PageShapeScreen harness of page_shape_right_pane_follows_main_test.dart + fixture extracted from v41 DB) that scrolls main and logs expected vs visible index per column.
next: run it on dev and on 0.9.98.3+809; then scrollbar / jump / selected line / multiple mode.
- RESULT so far: real-data widget test (fixture from v41 DB; v43 has identical link counts for these books) — dev 5d9aabf7e AND 0.9.98.3+809 (Flutter 3.47.7): with the default 3-column layout (left=חלקת מחוקק physical right, right=בית שמואל, bottom=באר הגולה), 40 drag steps, every column shows its expected target. Not reproduced by plain wheel/drag scrolling.
next: jumps (nav tree), selected line, multiple-mode on key 'right', column hidden/shown.
done: prbody/8055a-fix 09a4e69 (ALREADY FIXED by #7216; wip/fix-8055a 075665d5c1) 2026-12-23T08:59:23Z
