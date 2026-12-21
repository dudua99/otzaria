claim: 2026-12-21T11:33:15Z worker 99-U7 fix 7888
instructions: FIX.md + notes/7888.md + notes/in/7888.md
wip: wip/fix-7888 06462a6a5 (also branch fix/commentary-heading-underline-7888)
done so far:
- local branch fix/commentary-heading-underline-7888 from origin/fix/heading-underline-color-7404 069dbc3d5
- finding: commentary sidebar (commentary_content.dart) never calls decorateSectionSource; linked headings exist only in book views (combined_book_screen _lineHtml, simple_text_viewer main) -> SmartTextWidget / ReaderParagraphRun, which #7912 fixes
next: run test/widgets/smart_text + test/text_book/utils/section_source_links_test.dart branch vs base (../base worktree), analyze, then BODY/VERDICT (COVERED BY #7912)
- test commit 06462a6a5: fails on dev a? (6/8 fail), passes on PR (8/8)
