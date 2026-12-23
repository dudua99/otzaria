DONE
# Real-app shots #8088 (8088w)
Env: Ubuntu 24.04 native build (SHOTS.md proven way: WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg62 built from libjpeg-turbo 2.1.5), Flutter 3.50.1, clang-14, Xvfb :99 1920x1080x24 + openbox, LANG=he_IL.UTF-8, RUST_BACKTRACE unset.
Library: SeforimLibrary v41-20261126162443 (sha256 of parts and whole verified), no search index (indexing toast present in BEFORE, see log; owner accepted).
BEFORE = upstream/dev 5d9aabf7e. AFTER = 1a4a6bb0d + ac59be796 (cherry-picks of 92e79236f + 17d5cedbe) on 5d9aabf7e. Window 1280x800, dpr 1.0.
Note: the expand level is saved for all books, so AFTER started with level 2 already chosen by the BEFORE run (initial tiles {1:5,2:7}).
## BEFORE log
lib=/root/.local/share/otzaria/books
tour visible: 1
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
book "כלי יקר על נביאים" lines=8457 tocRoots=1 showLeftPane=true
book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
initial visible tiles by level={1: 9} first=[1:שער, 1:הקדמת המגיה, 1:הקדמת המחבר, 1:הקדמת הספר, 1:יהושע, 1:שופטים]
he menu buttons=1
he menu texts=[הרחבות, כווץ הכל, הצג עד רמה 2, הצג עד רמה 3, הצג עד רמה 4, הרחב הכל, פתיחה אוטומטית לפי מיקום הקריאה]
he item "הרחבות" rect=40x16 overflow=false
he item "כווץ הכל" rect=51x20 overflow=false
he item "הצג עד רמה 2" rect=84x20 overflow=false
he item "הצג עד רמה 3" rect=85x20 overflow=false
he item "הצג עד רמה 4" rect=85x20 overflow=false
he item "הרחב הכל" rect=61x20 overflow=false
he item "פתיחה אוטומטית לפי מיקום הקריאה" rect=218x20 overflow=false
pre-shot 8088_he_menu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready 8088_he_menu window=1280x800 view=1280x800 dpr=1.0
choose "הצג עד רמה 2"
after "הצג עד רמה 2" visible tiles by level={1: 5, 2: 7} first=[1:שער, 1:הקדמת המגיה, 1:הקדמת המחבר, 1:הקדמת הספר, 1:יהושע, 2:א]
pre-shot 8088_he_tree_two_levels navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready 8088_he_tree_two_levels window=1280x800 view=1280x800 dpr=1.0
settingsLanguage=en
en menu buttons=1
en menu texts=[Collapse all, Show up to level 2, Show up to level 3, Show up to level 4, Expand all, Expand automatically to the reading position]
en item "Collapse all" rect=77x20 overflow=false
en item "Show up to level 2" rect=125x20 overflow=false
en item "Show up to level 3" rect=123x20 overflow=false
en item "Show up to level 4" rect=124x20 overflow=false
en item "Expand all" rect=69x20 overflow=false
en item "Expand automatically to the reading position" rect=298x20 overflow=false
pre-shot 8088_en_menu navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 1, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} hebrewUi=false indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready 8088_en_menu window=1280x800 view=1280x800 dpr=1.0
done
## BEFORE watch.log
12:37:10 watching /tmp/w/shots_before
12:41:55 captured 8088_he_menu wid=8388611 size=1280x800
12:41:58 captured 8088_he_tree_two_levels wid=8388611 size=1280x800
12:42:04 captured 8088_en_menu wid=8388611 size=1280x800
12:42:08 finished
## AFTER log
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
book "כלי יקר על נביאים" lines=8457 tocRoots=1 showLeftPane=true
book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
initial visible tiles by level={1: 5, 2: 7} first=[1:שער, 1:הקדמת המגיה, 1:הקדמת המחבר, 1:הקדמת הספר, 1:יהושע, 2:א]
he menu buttons=1
he menu texts=[הרחבות, כווץ הכל, הצג שתי רמות של כותרות, הצג שלוש רמות של כותרות, הצג ארבע רמות של כותרות, הרחב הכל, פתיחה אוטומטית לפי מיקום הקריאה]
he item "הרחבות" rect=40x16 overflow=false
he item "כווץ הכל" rect=51x20 overflow=false
he item "הצג שתי רמות של כותרות" rect=161x20 overflow=false
he item "הצג שלוש רמות של כותרות" rect=162x20 overflow=false
he item "הצג ארבע רמות של כותרות" rect=162x20 overflow=false
he item "הרחב הכל" rect=61x20 overflow=false
he item "פתיחה אוטומטית לפי מיקום הקריאה" rect=218x20 overflow=false
pre-shot 8088_he_menu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 8088_he_menu window=1280x800 view=1280x800 dpr=1.0
choose "הצג שתי רמות של כותרות"
after "הצג שתי רמות של כותרות" visible tiles by level={1: 5, 2: 7} first=[1:שער, 1:הקדמת המגיה, 1:הקדמת המחבר, 1:הקדמת הספר, 1:יהושע, 2:א]
pre-shot 8088_he_tree_two_levels navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 8088_he_tree_two_levels window=1280x800 view=1280x800 dpr=1.0
settingsLanguage=en
en menu buttons=1
en menu texts=[Collapse all, Show 2 heading levels, Show 3 heading levels, Show 4 heading levels, Expand all, Expand automatically to the reading position]
en item "Collapse all" rect=77x20 overflow=false
en item "Show 2 heading levels" rect=153x20 overflow=false
en item "Show 3 heading levels" rect=150x20 overflow=false
en item "Show 4 heading levels" rect=151x20 overflow=false
en item "Expand all" rect=69x20 overflow=false
en item "Expand automatically to the reading position" rect=298x20 overflow=false
pre-shot 8088_en_menu navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 1, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} hebrewUi=false indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 8088_en_menu window=1280x800 view=1280x800 dpr=1.0
done
## AFTER watch.log
12:46:20 watching /tmp/w/shots_after
12:49:11 captured 8088_he_menu wid=8388611 size=1280x800
12:49:14 captured 8088_he_tree_two_levels wid=8388611 size=1280x800
12:49:19 captured 8088_en_menu wid=8388611 size=1280x800
12:49:23 finished
## PNGs (1280x800 each)
after_8088_en_menu.png
after_8088_he_menu.png
after_8088_he_tree_two_levels.png
before_8088_en_menu.png
before_8088_he_menu.png
before_8088_he_tree_two_levels.png
