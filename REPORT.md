DONE

8372 real-app shots. Ubuntu 24.04 native build, x86_64, 4 cpu; Flutter 3.50.1; WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 in /opt/wpe-sdk/lib; clang-14. Library v41 seforim.db (sha256 verified), no search index. Xvfb + openbox, window 1280x800, DPR 1, light theme, ENGLISH UI (settingsLanguage=en: the issue is about the English UI; nav rail English in both shots).
BEFORE: 68c5cad04 (upstream/dev). AFTER: 4db91e82a (wip/fix-8372 = the branch commits on 68c5cad04; same code as the final branch).
Flow: close all tabs; open books 3192 (דרך ה'), 3542 (רד"ק על מלכים ב'), 7279 (טורי אבן) by otzaria://open/book/<id>; rename the active workspace to "סדר א'" and add "סדר ב'" (two workspaces, so the name pill shows). Shot of the window; crop = top-left 640x44 of the title bar x2, BEFORE above AFTER.
The BEFORE shot has the indexing toast (the app started indexing: no index in this environment); it is outside the cropped title bar.

## before log
```
lib=/root/.local/share/otzaria/books
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=en
phase=before
open book 3192 handled=true
open book 3542 handled=true
open book 7279 handled=true
tabs=[דרך ה', רד"ק על מלכים ב', טורי אבן] current=2
workspaces before=[שולחן עבודה 1] active=שולחן עבודה 1
workspaces after=[סדר א', סדר ב'] active=סדר א'
before title-bar Hebrew texts: ["סדר א'" isolates=[] @96,10-138, "דרך ה'" isolates=[] @191,12-231, "רד"ק על מלכים ב'" isolates=[] @337,12-448, "טורי אבן" isolates=[] @481,12-536, "טורי אבן" isolates=[] @508,52-848]
pre-shot before_title_bar navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 0, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} englishUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready before_title_bar window=1280x800 view=1280x800 dpr=1.0
done
```
## after log
```
lib=/root/.local/share/otzaria/books
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=en
phase=after
open book 3192 handled=true
open book 3542 handled=true
open book 7279 handled=true
tabs=[דרך ה', רד"ק על מלכים ב', טורי אבן] current=2
workspaces before=[סדר א', סדר ב'] active=סדר א'
workspaces after=[סדר א', סדר ב'] active=סדר א'
after title-bar Hebrew texts: ["סדר א'" isolates=[2068, 2069] @96,10-138, "דרך ה'" isolates=[2068, 2069] @191,12-232, "רד"ק על מלכים ב'" isolates=[2068, 2069] @337,12-449, "טורי אבן" isolates=[2068, 2069] @481,12-537, "טורי אבן" isolates=[] @508,52-848]
pre-shot after_title_bar navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 0, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} englishUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_title_bar window=1280x800 view=1280x800 dpr=1.0
done
```
## watch.log
```
08:26:15 watching /home/user/shots/s_before
08:32:30 captured before_title_bar wid=8388611 size=1280x800
08:32:30 finished
08:33:35 watching /home/user/shots/s_after
08:37:07 captured after_title_bar wid=8388611 size=1280x800
08:37:07 finished
```
## files
out/after_title_bar.png PNG 1280x800 1280x800+0+0 8-bit sRGB 195651B 0.000u 0:00.000
out/before_title_bar.png PNG 1280x800 1280x800+0+0 8-bit sRGB 204169B 0.000u 0:00.000
out/crop_title_bar_before_after.png PNG 1280x182 1280x182+0+0 8-bit sRGB 12618B 0.000u 0:00.000

Harness: shots_8372_test.dart on qa-shots/8372-real.
