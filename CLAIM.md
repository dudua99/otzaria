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
