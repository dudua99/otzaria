claim fix-8278
UTC: 2026-12-26T20:58:59Z
worker: 00-G
what: FIX.md + notes/in/8278.md

progress 2026-12-26T21:10:28Z
wip: wip/fix-8278 (branch fix/single-alt-toc-structure-root-8278 base upstream/dev 29ee380c6)
instructions: FIX.md + notes/in/8278.md
done so far:
- cause: user headings csv without 'מבנה' column -> default structure 'כותרות' (UserImportParser.defaultHeadingStructure); alt_toc_sidebar_view _buildStructureItem draws root tile for single structure
- plan: no root tile for unnamed user structure; test test/text_book/view/alt_toc_sidebar_unnamed_user_structure_test.dart
next: run failing test (needs apt libgtk-3-dev for super_native_extensions build), then fix

progress 2026-12-26T21:13:58Z
done so far:
- test fails on dev (Actual ['כותרות','חלק ראשון','חלק שני']), commit 1 pushed to wip/fix-8278
- fix commit 067f8821a pushed to wip/fix-8278; new test passes
next: related suites test/text_book/view + test/user_content_import on branch and base, ui_lint, merge-tree, then prbody
heartbeat: 2026-12-26T21:26:29Z (branch suite running: /tmp/runtests.sh; next base suite)
heartbeat: 2026-12-26T21:41:18Z branch suite 3069 pass 0 fail; fix branch pushed @067f8821a; base suite running
heartbeat: 2026-12-26T21:50:25Z base suite running

done: prbody/8278-fix 0480cf6df (fix branch fix/single-alt-toc-structure-root-8278 @067f8821a) 2026-12-26T22:05:11Z
