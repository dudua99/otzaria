DONE

Environment: Ubuntu 24.04 native, Flutter 3.50.1, Rust stable 1.100.1, WPE SDK 2.48.7 (+ lunar ICU72/avif15/dav1d6, libjpeg62 built). Xvfb 1920x1080, openbox, LANG=he_IL.UTF-8. Library v41-20261126162443 (DB only, no index). Window 1536x864 and 1000x800, DPR 1.
BEFORE = upstream/dev 2e0e32d56; AFTER = feat/commentary-toolbar-in-top-row-6996 @ 9e61cc3bf (same code as 973b6d082 used in the worktree, only the commit message differs).
Deviation: the first runs hung at the narrow step because the rect logger threw (Infinity during the pane animation); logger wrapped in try/catch, rerun clean.

## BEFORE log
lib=/root/.local/share/otzaria/books
nav labels [ספרייה=2, איתור=1, עיון=1, Library=0]
resize to 1536.0x864.0
loaded ברכות split=true paneOpen=true active=[רש"י על ברכות, תוספות על ברכות]
pane_open AppTopBar=(0,40 1461x56) PanelTabHeader=(12,110 350x44)
pane_open indexing texts=0 progress=0
ready pane_open window=1536x864
paneOpen=false
pane_closed AppTopBar=(0,40 1461x56) PanelTabHeader=(12,110 350x44)
pane_closed indexing texts=0 progress=0
ready pane_closed window=1536x864
resize to 1000.0x800.0
paneOpen=true
narrow_open rects error Unsupported operation: Infinity or NaN toInt
ready narrow_open window=1000x800
finished
exit=0
07:29:58 watching /tmp/shots_before
07:30:50 captured pane_open wid=8388611 size=1536x864
07:30:57 captured pane_closed wid=8388611 size=1536x864
07:31:05 captured narrow_open wid=8388611 size=1000x800
07:31:06 finished

## AFTER log
lib=/root/.local/share/otzaria/books
nav labels [ספרייה=2, איתור=1, עיון=1, Library=0]
resize to 1536.0x864.0
loaded ברכות split=true paneOpen=true active=[רש"י על ברכות, תוספות על ברכות]
pane_open AppTopBar=(372,40 1089x56) PanelTabHeader=(12,54 350x44)
pane_open indexing texts=0 progress=0
ready pane_open window=1536x864
paneOpen=false
pane_closed AppTopBar=(0,40 1461x56) PanelTabHeader=(12,54 350x44)
pane_closed indexing texts=0 progress=0
ready pane_closed window=1536x864
resize to 1000.0x800.0
paneOpen=true
narrow_open rects error Unsupported operation: Infinity or NaN toInt
ready narrow_open window=1000x800
finished
exit=0
07:31:08 watching /tmp/shots_after
07:33:36 captured pane_open wid=8388611 size=1536x864
07:33:43 captured pane_closed wid=8388611 size=1536x864
07:33:51 captured narrow_open wid=8388611 size=1000x800
07:33:52 finished

## PNGs
after_narrow_open.png 1000x800
after_pane_closed.png 1536x864
after_pane_open.png 1536x864
before_narrow_open.png 1000x800
before_pane_closed.png 1536x864
before_pane_open.png 1536x864
