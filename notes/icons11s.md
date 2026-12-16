# icons11s — real-app screenshots of the navigation rail with the fixed icon font (14.12)

Maintainer Nathaniel-260 asked on Otzaria/otzaria_icons#11 for screenshots. Our fixed branch (no PDF fold flip, only the
navigation glyphs search_24_* and otzaria_icon_2_page_24_* simplified): https://github.com/dudua99/otzaria_icons
branch fix/nav-icons-flat-no-pdf-flip @ f4ac69ca7792fec84aae20279bf44e754cea5430 (github.com clone works; api.github.com may not).

NO code change in the app, NO PR. Shots only (SHOTS.md rules, library as in SHOTS.md):
- BEFORE: app at upstream/dev as is (it pins otzaria_icons ref 252787989c).
- AFTER: same app with a LOCAL, UNCOMMITTED pubspec change: otzaria_icons git ref -> f4ac69ca7792fec84aae20279bf44e754cea5430
  (url https://github.com/dudua99/otzaria_icons). Never commit/push this pubspec change.
  NOTE: if the app does not compile against the newer icons package (icons main has 810 glyphs vs the pinned 600 — names
  should be a superset), report the exact error; do NOT change app code.
- Shots (1280x800, light and dark): the main navigation rail/top bar showing ספרייה, איתור, עיון, חיפוש, כלים, הגדרות:
  (1) library screen open (all nav items unselected except ספרייה), (2) עיון selected (a book open), (3) חיפוש selected.
  Also one 2x zoomed crop of the nav area per shot (crop by coordinates from the widget tree/log, never by looking).
- Push to branch qa-shots/icons-nav-real (orphan, images + REPORT.md listing each file and what it shows).
Never open or view images. Result prbody/icons11s-shots (VERDICT.md: READY + the shots commit SHA).

UPDATE 16.12 07:12Z — CANCELLED: mmichaelush closed otzaria_icons#11 and #12 (a new icon book_open_iyun for the "עיון" button went into icons 0.9.0, PR #14). Stop; no shots needed.
