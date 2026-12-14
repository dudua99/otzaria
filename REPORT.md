# otzaria_icons#11 — navigation rail, real app (Linux, Xvfb), before/after

BEFORE = Otzaria/otzaria upstream/dev 46dd7454f46c2e1db107a53734b96e4177ead349 (pins otzaria_icons 252787989c).
AFTER = same app, local uncommitted pubspec pin: otzaria_icons -> github.com/dudua99/otzaria_icons @ f4ac69ca7792fec84aae20279bf44e754cea5430
(branch fix/nav-icons-flat-no-pdf-flip). Compiled with no errors. Bundled font sha256 checked: AFTER otzaria_icons.otf = 5af2211f… (= f4ac69), BEFORE = b06c054f… (= 2527879).
Window 1280x800, DPR 1, Hebrew UI, library v41. The navigation rail is on the right: x=1206..1280, y=40..800.

| file | shows |
|---|---|
| before_/after_library_{light,dark}.png | full window, ספרייה selected (library screen) |
| before_/after_reading_{light,dark}.png | full window, עיון selected (Bereshit open) |
| before_/after_search_{light,dark}.png | full window, חיפוש selected |
| crop_before_/crop_after_<state>.png | nav rail crop x=1206 y=40 74x330, 2x (nearest-neighbour) |
| nav_before_after_<state>.png | the two crops side by side: LEFT = before, RIGHT = after |

Note: the BEFORE run was the first start, so an "אינדוקס" indexing note (no search index installed) was on screen in the BEFORE full shots and not in the AFTER ones. It is outside the rail; the crops are not affected.
