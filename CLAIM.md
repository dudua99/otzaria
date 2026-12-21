claim: 2026-12-21T11:33:15Z worker 99-U7 fix 7888
instructions: FIX.md + notes/7888.md + notes/in/7888.md
wip: wip/fix-7888 (none yet)
done so far:
- local branch fix/commentary-heading-underline-7888 from origin/fix/heading-underline-color-7404 069dbc3d5
- finding: commentary sidebar (commentary_content.dart) never calls decorateSectionSource; linked headings exist only in book views (combined_book_screen _lineHtml, simple_text_viewer main) -> SmartTextWidget / ReaderParagraphRun, which #7912 fixes
next: test for Tosafot heading + section-marker <b><a section-source>[סימן]</a></b> via decorateSectionSource -> SmartTextWidget, light+dark, both render paths; fail on dev, pass on PR
