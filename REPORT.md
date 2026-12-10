DONE

Environment: Ubuntu 24.04 native, Flutter 3.50.1, Rust stable, WPE SDK 2.48.7 (+ lunar ICU72/avif15/dav1d6, libjpeg62 built from source). Xvfb 1920x1080 + openbox, LANG=he_IL.UTF-8. Library v41-20261126162443 (DB only, no index). Windows 1536x864, 1000x800, 400x800; DPR 1.
BEFORE = upstream/dev 2e0e32d56 (branch base). AFTER = feat/commentary-toolbar-in-top-row-6996 @ a547e5c0e (fix commit; a8a3404c4 on top changes only tool/ui_lint/baseline.json).
Deviation: the first AFTER run opened ברכות in page shape (the BEFORE run had saved page shape per book). The test now forces normal view + nav closed at start; both phases re-run with the same test.

## BEFORE log
lib=/root/.local/share/otzaria/books
nav labels [ספרייה=2, איתור=1, עיון=1, Library=0]
resize to 1536.0x864.0
loaded ברכות split=true pageShape=false nav=false paneOpen=true active=[רש"י על ברכות, תוספות על ברכות]
pane_open AppTopBar=(0,40 1461x56) PanelTabHeader=(12,110 350x44) Text=(372,96 1089x763) Nav=none ModalBarrier=1
pane_open counts SplitedViewScreen=1 TextBookScaffold=1 AdaptiveSidePane=2 NavSidePanel=1 CombinedView=1 TabbedCommentaryPanel=1 PluginTextReader=1 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=0
pane_open indexing texts=0 progress=0
ready pane_open window=1536x864
paneOpen=false
pane_closed AppTopBar=(0,40 1461x56) PanelTabHeader=(12,110 350x44) Text=(0,96 1461x763) Nav=none ModalBarrier=1
pane_closed counts SplitedViewScreen=1 TextBookScaffold=1 AdaptiveSidePane=2 NavSidePanel=1 CombinedView=1 TabbedCommentaryPanel=1 PluginTextReader=1 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=0
pane_closed indexing texts=0 progress=0
ready pane_closed window=1536x864
resize to 1000.0x800.0
paneOpen=true showLeftPane=true
nav_and_pane_1000 AppTopBar=(offscreen) (0,40 925x56) PanelTabHeader=(12,110 325x44) Text=(347,96 278x699) Nav=(625,96 300x704) ModalBarrier=1
nav_and_pane_1000 counts SplitedViewScreen=1 TextBookScaffold=1 AdaptiveSidePane=3 NavSidePanel=1 CombinedView=1 TabbedCommentaryPanel=1 PluginTextReader=1 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=0
nav_and_pane_1000 indexing texts=0 progress=0
ready nav_and_pane_1000 window=1000x800
resize to 400.0x800.0
paneOpen=true
narrow_400 AppTopBar=(offscreen) (0,64 400x44) PanelTabHeader=(10,122 280x44) Text=(0,108 400x639) Nav=(390,122 300x620) ModalBarrier=1
narrow_400 counts SplitedViewScreen=1 TextBookScaffold=1 AdaptiveSidePane=3 NavSidePanel=1 CombinedView=1 TabbedCommentaryPanel=1 PluginTextReader=1 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=0
narrow_400 indexing texts=0 progress=0
ready narrow_400 window=400x800
resize to 1536.0x864.0
pageShape=true
page_shape AppTopBar=(0,40 1461x56) PanelTabHeader=none Text=none Nav=(1161,96 300x768) ModalBarrier=1
page_shape counts SplitedViewScreen=0 TextBookScaffold=1 AdaptiveSidePane=2 NavSidePanel=1 CombinedView=0 TabbedCommentaryPanel=0 PluginTextReader=0 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=1
page_shape indexing texts=0 progress=0
ready page_shape window=1536x864
finished
exit=0
15:31:16 watching /tmp/shots_before
15:32:37 captured pane_open wid=8388611 size=1536x864
15:32:44 captured pane_closed wid=8388611 size=1536x864
15:32:54 captured nav_and_pane_1000 wid=8388611 size=1000x800
15:33:03 captured narrow_400 wid=8388611 size=400x800
15:33:18 captured page_shape wid=8388611 size=1536x864
15:33:21 finished

## AFTER log
lib=/root/.local/share/otzaria/books
nav labels [ספרייה=2, איתור=1, עיון=1, Library=0]
resize to 1536.0x864.0
loaded ברכות split=true pageShape=false nav=false paneOpen=true active=[רש"י על ברכות, תוספות על ברכות]
pane_open AppTopBar=(372,40 1089x56) PanelTabHeader=(12,46 350x44) Text=(372,96 1089x763) Nav=none ModalBarrier=1
pane_open counts SplitedViewScreen=1 TextBookScaffold=1 AdaptiveSidePane=2 NavSidePanel=1 CombinedView=1 TabbedCommentaryPanel=1 PluginTextReader=1 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=0
pane_open indexing texts=0 progress=0
ready pane_open window=1536x864
paneOpen=false
pane_closed AppTopBar=(0,40 1461x56) PanelTabHeader=(12,46 350x44) Text=(0,96 1461x763) Nav=none ModalBarrier=1
pane_closed counts SplitedViewScreen=1 TextBookScaffold=1 AdaptiveSidePane=2 NavSidePanel=1 CombinedView=1 TabbedCommentaryPanel=1 PluginTextReader=1 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=0
pane_closed indexing texts=0 progress=0
ready pane_closed window=1536x864
resize to 1000.0x800.0
paneOpen=true showLeftPane=true
nav_and_pane_1000 AppTopBar=(offscreen) (347,40 578x56) PanelTabHeader=(12,46 325x44) Text=(347,96 278x699) Nav=(625,96 300x704) ModalBarrier=1
nav_and_pane_1000 counts SplitedViewScreen=1 TextBookScaffold=1 AdaptiveSidePane=3 NavSidePanel=1 CombinedView=1 TabbedCommentaryPanel=1 PluginTextReader=1 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=0
nav_and_pane_1000 indexing texts=0 progress=0
ready nav_and_pane_1000 window=1000x800
resize to 400.0x800.0
paneOpen=true
narrow_400 AppTopBar=(offscreen) (0,64 400x44) PanelTabHeader=(10,122 280x44) Text=(0,108 400x639) Nav=(390,122 300x620) ModalBarrier=1
narrow_400 counts SplitedViewScreen=1 TextBookScaffold=1 AdaptiveSidePane=3 NavSidePanel=1 CombinedView=1 TabbedCommentaryPanel=1 PluginTextReader=1 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=0
narrow_400 indexing texts=0 progress=0
ready narrow_400 window=400x800
resize to 1536.0x864.0
pageShape=true
page_shape AppTopBar=(0,40 1461x56) PanelTabHeader=none Text=none Nav=(1161,96 300x768) ModalBarrier=1
page_shape counts SplitedViewScreen=0 TextBookScaffold=1 AdaptiveSidePane=2 NavSidePanel=1 CombinedView=0 TabbedCommentaryPanel=0 PluginTextReader=0 AppTopBarLayout=1 TextBookScreen=0 PageShapeScreen=1
page_shape indexing texts=0 progress=0
ready page_shape window=1536x864
finished
exit=0
15:29:04 watching /tmp/shots_after
15:30:20 captured pane_open wid=8388611 size=1536x864
15:30:27 captured pane_closed wid=8388611 size=1536x864
15:30:37 captured nav_and_pane_1000 wid=8388611 size=1000x800
15:30:46 captured narrow_400 wid=8388611 size=400x800
15:31:00 captured page_shape wid=8388611 size=1536x864
15:31:04 finished

## PNGs (qa-shots/6996v3-real2)
after_narrow_400.png 400x800 100781B
after_nav_and_pane_1000.png 1000x800 171265B
after_page_shape.png 1536x864 341055B
after_pane_closed.png 1536x864 212892B
after_pane_open.png 1536x864 273233B
before_narrow_400.png 400x800 102243B
before_nav_and_pane_1000.png 1000x800 161846B
before_page_shape.png 1536x864 341055B
before_pane_closed.png 1536x864 212892B
before_pane_open.png 1536x864 264461B
