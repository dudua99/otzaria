claim: 2027-01-01T07:32:57Z worker 00-F
item: split41 refactor per notes/jan01.md split41 (+ split31d/split32 rules in notes/dec31.md) + FIX.md
wip: wip/fix-split41 (none yet)
done so far: -
next: read notes and split40 result, build base
progress 2027-01-01T07:38:51Z: wip: wip/fix-split41 7ff16c3916
done so far:
- base 6778d936d = refactor/split40 af454e4d2 + merge func43 5b32e57c7 (split-round-0101, split39, func42 included); pushed first on wip/fix-split41
- candidates (>=800, no open PR, not in stack, no unmerged branch of ours since 27.12 except the old fix/maharsha-tosafot-base-8393 that diffs everything): app_info_dialog 817, legacy_word_to_otzaria 821, adaptive_side_pane 992 (one widget), user_content_repository 873 (one class), file_system_library_provider 808 / sqlite_data_provider 806 (one class each), alt_toc_flat_index 818 (part of seforim_repository, split31-a branch touches it)
- file 1: app_info_dialog.dart 817->164, new info_section_view.dart 674 (rename _InfoSection->InfoSectionView + super.key; export show InfoTopicIcon; baseline entries moved, total 489 unchanged; deep_links.md row)
next: file 2 legacy_word_to_otzaria.dart, then proofs (split_check, refs, tests branch vs base 6778d936d, analyze, Xvfb start)
progress 2027-01-01T07:42:34Z: branch refactor/split41 @ 01c44dd3c (3 files / 3 commits), base pushed as tmp/split41-base 6778d936d
done so far:
- app_info_dialog 817->162 (+info_section_view 668), legacy_word_to_otzaria 821->563 (+legacy_word_paragraphs 265), sqlite_data_provider 806->734 (+book_toc_reader 80)
- split_check 6778d936d..HEAD: names 42->42, MISSING code 13 = ADDED code 13, all renames (_InfoSection, _Text, _buildParagraphs, _plainText) + super.key
- refs of moved names equal before/after
running: fork CI Flutter Tests 53108383528 (branch) / 53108385456 (base)
next: full analyze, local related tests branch vs base, linux build + Xvfb start, merge-tree vs open PRs, TABLE.tsv, prbody/split41-fix; delete tmp/split41-base after CI
heartbeat: 2027-01-01T07:54:32Z local related tests (96 files) branch done, base running; WPE SDK ready for linux build
heartbeat: 2027-01-01T08:05:43Z local related tests equal (+1849 ~5 -8 both, same 8 root-permission failures); linux debug build ok, 80 s Xvfb run no FLUTTER ERROR; waiting for fork CI runs; TABLE.tsv drafted
done: prbody/split41-fix cb0a3baa9 (branch refactor/split41 @ 01c44dd3c)
