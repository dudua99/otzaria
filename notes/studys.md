# studys — real-app shots of three candidates for the "עיון" (study) navigation icon (14.12)

Context: on Otzaria/otzaria_icons#12 Nathaniel-260 wrote that the study icon there (a flat open book; it is just the set's
`book_open_medium` scaled) "is not enough" and needs real design work. The coordinator drew three candidates based on the
Otzaria logo's own book (two upright pages, the cover behind them, the notch of the cover's spine at the bottom), on whole
pixels at the set's 1.5 stroke. Only the two glyphs `otzaria_icon_2_page_24_regular` / `_filled` differ from PR #12.

Icon font branches (https://github.com/dudua99/otzaria_icons — github.com clone works; api.github.com may not):
- A `study/cand-a` @ 0055c944604fbdf0f4fd1ad7e12dff69e85c5707 — pages + cover with sides + spine notch
- B `study/cand-b` @ 1bf3211a5f1347080ebe4b4ffd15cbd0763c395d — pages + cover only at the bottom, with short upturned ends
- C `study/cand-c` @ 019f8dc0fa9a6c0a76c2b49fce86eec6946b532a — pages + a base line with the spine notch
- reference: PR #12 `fix/nav-icons-flat-no-pdf-flip` @ f4ac69ca7792fec84aae20279bf44e754cea5430 (flat book), and the app's
  current pin (dev as is = the original traced logo book).

NO code change in the app, NO PR. Shots only (SHOTS.md rules, library as in SHOTS.md), same method as icons11s:
- For each of A, B, C: the app at upstream/dev with a LOCAL, UNCOMMITTED pubspec change: otzaria_icons git ref -> that SHA
  (url https://github.com/dudua99/otzaria_icons). Never commit/push the pubspec change. Do NOT change app code.
- Per candidate, 1280x800, light and dark: (1) library screen open (עיון unselected), (2) עיון selected (a book open).
  For each, a 2x crop of the nav rail (crop by coordinates from the widget tree/log, never by looking).
- One comparison sheet per theme and state (4 sheets): the same nav-rail crop side by side in this order:
  dev (current) | PR #12 | A | B | C, with a small Latin label under each (cur, pr12, A, B, C). The dev and PR #12 crops can
  be taken again in the same run so all five come from one build setup.
- A font-level sheet (no app needed): each of the five study glyphs, regular and filled, rendered black on white and white on
  dark grey at 16, 20, 24, 32 and 48 px (fontTools + Pillow from each branch's lib/fonts/otzaria_icons.otf; glyph names
  `otzaria_icon_2_page_24_regular` / `_filled`), labeled as above. Also the same row with the neighbouring nav glyphs
  (library, search) at 24 px for context.
- Push everything to branch qa-shots/study-cands (orphan: images + REPORT.md listing every file, what it shows, and the raw
  pixel ink % of each study glyph crop at 24 px). Never open or view images.
Result prbody/studys-shots (VERDICT.md: DONE + the shots commit SHA + the list of raw URLs).
