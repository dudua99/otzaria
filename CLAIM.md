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
