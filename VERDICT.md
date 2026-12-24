NOT READY
LIBRARY: Otzaria/otzaria-library MoreBooks/ספרים/אוצריא/תנך/דרשות ודרושים/תורת המנחה.txt — the stanza grouping can be restored safely from marks in the text, but the TARGET layout ("the original") is unknown without the printed page. MAINTAINER/REPORTER DECISION: which layout (see BODY.md "להחלטה"); no patch pushed.

Checked by 99-U1, 24.12, library v44 (SeforimLibrary v44-20261218123905) + otzaria-library HEAD 2d49755.
1. The reported book: תורת המנחה (book 8173, source MoreBooks, 6,260 lines). Three poems:
   - הקדמת המחבר, lines 34–41: 4 verses × 2 hemistichs, one hemistich per line, verse end marked by '.' (gaps exactly 2).
   - סיום הספר, lines 6102–6165 (h2 at 6101): 64 lines of 1–3 words, NO blank line between stanzas; every 4th line ends with ',' (last '.', one '*,' with a footnote) → 16 stanzas × 4 stichs, gaps exactly 4.
   - closing poem of הקדמה לספר "תלמוד תורה", lines 6200–6247: 48 lines, 12 stanzas × 4, every 4th line ends with ',' (gaps exactly 4).
   (The 4 rhymed lines 6170–6173 are one verse per line and look normal.)
   In the reader each line is a paragraph, so a poem becomes a narrow column of 64/48 two-word paragraphs with no visible stanzas — that is the "strange" layout.
2. The source file in otzaria-library has exactly the same lines (one stich per line, no tabs/columns/extra marks: checked with cat -A), so nothing was lost by the SeforimLibrary conversion. History of the file could not be read (shallow clone; the file came with the MoreBooks import).
3. Same pattern elsewhere: scan of all 8,068,680 lines of v44 (line.charCount): 365 runs of ≥12 consecutive lines of 1–20 letters in 120 books; filtered to runs with a regular stanza end every 2–4 lines, ≤3 words per line and no digits: 26 runs in 8 books — and ALL except תורת המנחה are lists (headings + one reference: תשובות מהר"ם "סימן רנב / ד"ל סי' ר"ל.", שו"ת הרשב"א ח"ז, סדר הדורות, חזון איש זרעים, הגהות הגרי"ב, סליחות). So: no other book found with poems broken one stich per line. (Poems written one verse per line, 20–45 letters, were not counted as a problem.)
4. Safe rule: YES for the grouping — the stanza end is the trailing ',' / '.' already in the text, and the counts are exact (16×4, 12×4, 4×2) — no guessing by rhyme. NOT safe: what the "original layout" is (all 4 stichs of a stanza in one row? 2+2? a blank line between stanzas?). Needs the printed page (ספר תורת המנחה, מהדורת ב"א חפץ, צפת תנש"א) or the reporter's description.
   Side effect to know: merging lines shifts every later line index of this book. v44 has 4,756 links to/from book 8173; exactly 1 starts at a line ≥ 6100 (line 6184 → דברים, LINKER); the intro poem merge (lines 34–41) would shift all 4,700+ links. A blank line between stanzas also shifts indices; no option keeps every index without padding lines.
Fixes/Refs: nothing to close yet → Refs Otzaria/otzaria#8137 when a patch is made.
