DONE

# Real-app GIF/shots for READY 7121n (issue #7121, Chrome-like in-strip tab drag) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_7121_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), window captured by `import -window` (shot_watch.sh) after every drag step. No widget-test rendering.

## Files (branch qa-shots/7121-real, commit eaeacfa067f1974a436ec6e94e551341e3203123)
- https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/drag_before.gif
- https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/drag_after.gif
- https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/middrag_before_after.png
- https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/middrag_before.png
- https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/middrag_after.png
- https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/tearout_before.png
- https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/tearout_after.png

- drag_before.gif / drag_after.gif: 1280x140 crop of the top strip, 24 frames each (hover, down, 20 move steps, drop at 1.5 s hold), -delay 6. Sizes 80 KB / 56 KB.
- middrag_*.png: step 11/20 of the drag (1280x140); middrag_before_after.png = before on top, after below.
- tearout_*.png: full window 1280x800, tab dragged down to y=420 into the reading area (drag then cancelled by returning to the strip).

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4 uid 0
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 (sha verified, release-URL fallback) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (2.1.5, no SIMD); native Ubuntu 24.04, no chroot
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Locale he_IL.UTF-8 (LANG/LC_ALL/LANGUAGE=he); RUST_BACKTRACE unset; window 1280x800 at 0,0, DPR 1.0; light theme
Library: SeforimLibrary v41-20261126162443 DB only (parts 9ab3a8f4…/ae0cd413…, whole f768b8f8… verified); no search index (BEFORE showed the indexing toast — owner: acceptable; outside the 140px strip crop)
```

## Code
- BEFORE = upstream/dev 46dd7454f46c2e1db107a53734b96e4177ead349
- AFTER = local shots-after b1af5e0c348d022034cd0397db07ae75cb4aa8ce = upstream/dev + clean cherry-picks of 8361e3d1a (test) and 8c4874bea (fix) from feat/tab-drag-chrome-like-7121 (never pushed)

## How the drag was driven
The pointer is a mouse TestGesture inside the integration test (down on tab 2 centre 933,20 → 20 equal steps to 625,20, i.e. 30% into the 4th slot from its left edge in RTL → up), one capture per step. Not xdotool: the integration-test binding does not forward OS pointer events to the app by default, so xdotool input would not reach it; the gesture goes through the app's real GestureBinding/Draggable code.

## Result
- Tab order after drop: BEFORE [בראשית, ויקרא, במדבר, שמות]; AFTER [בראשית, ויקרא, במדבר, שמות] (same drop result).
- During the in-strip drag BEFORE: _TabDragFeedback=1, _InsertIndicator=1, _MiniWindow=1 from the first move to the last (floating mock + thumbnail + insert line); tab slots never move.
- During the in-strip drag AFTER: _TabDragFeedback=0, _InsertIndicator=0, _MiniWindow=0 in every frame; the dragged tab's slot follows the pointer and the neighbours shift by one slot (see slots in the log).
- Tear-out (y=420) BEFORE and AFTER identical: _TabDragFeedback=1, _MiniWindow=1, _DropPreview present; order unchanged after the cancel.
- Both phases: current tab becomes 3 during the drag (spring-open after hovering over a tab) — same before and after.
- Producer's limitation (1) is visible in the AFTER slots: at f19 the dragged slot (L586) overlaps the 4th tab (L583) until it shifts at f20.

## [SHOTS] log BEFORE
```
[SHOTS] phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
[SHOTS] before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
[SHOTS] window size=1280x800 dark=false
[SHOTS] tabs=4 order=[בראשית, שמות, ויקרא, במדבר] current=0
[SHOTS] slots [L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40]
[SHOTS] before/pre-drag navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
[SHOTS] before f00 hover pointer=933,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] before f01 down pointer=933,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] before f02 move 1/20 pointer=918,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L898 T20 R1038 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f03 move 2/20 pointer=902,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L882 T20 R1022 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f04 move 3/20 pointer=887,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L867 T20 R1007 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f05 move 4/20 pointer=871,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L851 T20 R991 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f06 move 5/20 pointer=856,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L836 T20 R976 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f07 move 6/20 pointer=841,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L821 T20 R961 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f08 move 7/20 pointer=825,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L805 T20 R945 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f09 move 8/20 pointer=810,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L790 T20 R930 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f10 move 9/20 pointer=794,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L774 T20 R914 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f11 move 10/20 pointer=779,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L759 T20 R899 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f12 move 11/20 pointer=764,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L744 T20 R884 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f13 move 12/20 pointer=748,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L728 T20 R868 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f14 move 13/20 pointer=733,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L713 T20 R853 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f15 move 14/20 pointer=717,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L697 T20 R837 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f16 move 15/20 pointer=702,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L682 T20 R822 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f17 move 16/20 pointer=687,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L667 T20 R807 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f18 move 17/20 pointer=671,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L651 T20 R791 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f19 move 18/20 pointer=656,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L636 T20 R776 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f20 move 19/20 pointer=640,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L620 T20 R760 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f21 move 20/20 pointer=625,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L605 T20 R745 B60] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=1 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _TabDragFeedback, _MiniWindow}
[SHOTS] before f22 after drop pointer=625,20 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] before f23 after drop 2 pointer=625,20 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] before in-strip result order=[בראשית, ויקרא, במדבר, שמות] current=3
[SHOTS] before f90 tearout pointer=933,420 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L913 T420 R1053 B460] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=0 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _DropPreview, _TabDragFeedback, _MiniWindow}
[SHOTS] before after tearout-cancel order=[בראשית, ויקרא, במדבר, שמות] current=3
[SHOTS] finished
```
### watch.log
```
18:02:48 watching /tmp/shots_before
18:05:35 captured f00 wid=8388611 size=1280x800
18:05:35 captured f01 wid=8388611 size=1280x800
18:05:37 captured f02 wid=8388611 size=1280x800
18:05:37 captured f03 wid=8388611 size=1280x800
18:05:38 captured f04 wid=8388611 size=1280x800
18:05:39 captured f05 wid=8388611 size=1280x800
18:05:39 captured f06 wid=8388611 size=1280x800
18:05:41 captured f07 wid=8388611 size=1280x800
18:05:42 captured f08 wid=8388611 size=1280x800
18:05:43 captured f09 wid=8388611 size=1280x800
18:05:44 captured f10 wid=8388611 size=1280x800
18:05:45 captured f11 wid=8388611 size=1280x800
18:05:46 captured f12 wid=8388611 size=1280x800
18:05:47 captured f13 wid=8388611 size=1280x800
18:05:48 captured f14 wid=8388611 size=1280x800
18:05:48 captured f15 wid=8388611 size=1280x800
18:05:49 captured f16 wid=8388611 size=1280x800
18:05:50 captured f17 wid=8388611 size=1280x800
18:05:51 captured f18 wid=8388611 size=1280x800
18:05:52 captured f19 wid=8388611 size=1280x800
18:05:53 captured f20 wid=8388611 size=1280x800
18:05:54 captured f21 wid=8388611 size=1280x800
18:05:55 captured f22 wid=8388611 size=1280x800
18:05:56 captured f23 wid=8388611 size=1280x800
18:06:00 captured f90 wid=8388611 size=1280x800
18:06:04 finished
```
## [SHOTS] log AFTER
```
[SHOTS] phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
[SHOTS] after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] window size=1280x800 dark=false
[SHOTS] tabs=4 order=[בראשית, שמות, ויקרא, במדבר] current=0
[SHOTS] slots [L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40]
[SHOTS] after/pre-drag navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] after f00 hover pointer=933,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f01 down pointer=933,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f02 move 1/20 pointer=918,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L848 T0 R988 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f03 move 2/20 pointer=902,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L832 T0 R972 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f04 move 3/20 pointer=887,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L817 T0 R957 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f05 move 4/20 pointer=871,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L801 T0 R941 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f06 move 5/20 pointer=856,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L786 T0 R926 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f07 move 6/20 pointer=841,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L771 T0 R911 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f08 move 7/20 pointer=825,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L755 T0 R895 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f09 move 8/20 pointer=810,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L740 T0 R880 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f10 move 9/20 pointer=794,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L724 T0 R864 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f11 move 10/20 pointer=779,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L709 T0 R849 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f12 move 11/20 pointer=764,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L694 T0 R834 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f13 move 12/20 pointer=748,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L678 T0 R818 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f14 move 13/20 pointer=733,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L663 T0 R803 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f15 move 14/20 pointer=717,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L647 T0 R787 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f16 move 15/20 pointer=702,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L632 T0 R772 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f17 move 16/20 pointer=687,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L617 T0 R757 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f18 move 17/20 pointer=671,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L601 T0 R741 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f19 move 18/20 pointer=656,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L586 T0 R726 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f20 move 19/20 pointer=640,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L583 T0 R723 B40, L863 T0 R1003 B40, L723 T0 R863 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f21 move 20/20 pointer=625,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L583 T0 R723 B40, L863 T0 R1003 B40, L723 T0 R863 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f22 after drop pointer=625,20 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after f23 after drop 2 pointer=625,20 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
[SHOTS] after in-strip result order=[בראשית, ויקרא, במדבר, שמות] current=3
[SHOTS] after f90 tearout pointer=933,420 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L913 T420 R1053 B460] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=0 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _DropPreview, _TabDragFeedback, _MiniWindow}
[SHOTS] after after tearout-cancel order=[בראשית, ויקרא, במדבר, שמות] current=3
[SHOTS] finished
```
### watch.log
```
18:06:14 watching /tmp/shots_after
18:07:54 captured f00 wid=8388611 size=1280x800
18:07:54 captured f01 wid=8388611 size=1280x800
18:07:55 captured f02 wid=8388611 size=1280x800
18:07:56 captured f03 wid=8388611 size=1280x800
18:07:56 captured f04 wid=8388611 size=1280x800
18:07:58 captured f05 wid=8388611 size=1280x800
18:07:58 captured f06 wid=8388611 size=1280x800
18:08:00 captured f07 wid=8388611 size=1280x800
18:08:00 captured f08 wid=8388611 size=1280x800
18:08:01 captured f09 wid=8388611 size=1280x800
18:08:02 captured f10 wid=8388611 size=1280x800
18:08:02 captured f11 wid=8388611 size=1280x800
18:08:03 captured f12 wid=8388611 size=1280x800
18:08:04 captured f13 wid=8388611 size=1280x800
18:08:04 captured f14 wid=8388611 size=1280x800
18:08:05 captured f15 wid=8388611 size=1280x800
18:08:06 captured f16 wid=8388611 size=1280x800
18:08:07 captured f17 wid=8388611 size=1280x800
18:08:08 captured f18 wid=8388611 size=1280x800
18:08:08 captured f19 wid=8388611 size=1280x800
18:08:09 captured f20 wid=8388611 size=1280x800
18:08:10 captured f21 wid=8388611 size=1280x800
18:08:12 captured f22 wid=8388611 size=1280x800
18:08:12 captured f23 wid=8388611 size=1280x800
18:08:16 captured f90 wid=8388611 size=1280x800
18:08:19 finished
```
## Test file (local only, never committed)
```dart
// Local-only helper for the #7121 drag GIF (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_5672_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

const _wanted = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'משנה ברכות', 'משנה פאה',
  'משנה דמאי', 'משנה כלאים', 'משנה שביעית', 'ברכות', 'שבת', 'עירובין', 'פסחים',
  'יומא', 'סוכה', 'ביצה', 'ראש השנה', 'תענית', 'מגילה',
];

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains('index'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

/// Logs navigation rail labels and busy state. Returns (hebrew, idle).
(bool, bool) _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  _note('$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
      'indexingTexts=$busy progressIndicators=$prog '
      'snackbars=${find.byType(SnackBar).evaluate().length} '
      'dialogs=${find.byType(Dialog).evaluate().length}');
  return (heOk && !enAny, busy.isEmpty && prog == 0);
}

Finder _titleBar() => find.byType(CustomTitleBar);
Finder _tabsInBar() =>
    find.descendant(of: _titleBar(), matching: find.byType(Tab));
Finder _allCloses() => find.descendant(
  of: _titleBar(),
  matching: find.byWidgetPredicate(
    (w) => w.runtimeType.toString() == 'TabCloseButton',
  ),
);

/// The close buttons that belong to tab [i]: their centre lies inside the
/// tab's slot (its body widened by 4px each side, the outer padding).
List<Rect> _closesOf(WidgetTester tester, int i) {
  final r = tester.getRect(_tabsInBar().at(i)).inflate(3);
  return [
    for (final e in _allCloses().evaluate())
      if (r.contains(tester.getRect(find.byWidget(e.widget)).center))
        tester.getRect(find.byWidget(e.widget)),
  ];
}



Finder _slots() => find.byWidgetPredicate(
  (w) => w.runtimeType.toString() == 'TabActivationRegion',
);

int _countType(String name) => find
    .byWidgetPredicate((w) => w.runtimeType.toString() == name, skipOffstage: false)
    .evaluate()
    .length;

Set<String> _typesMatching(RegExp re) => {
  for (final e in find.byWidgetPredicate((w) => re.hasMatch(w.runtimeType.toString())).evaluate())
    e.widget.runtimeType.toString(),
};

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('tab drag GIF (#7121) $_phase', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase paths portable=${AppPaths.isPortable} '
        'root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
        'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode} '
        'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}');
    _uiCheck('$_phase/startup');

    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final ws = await windowManager.getSize();
    _note('window size=${ws.width.round()}x${ws.height.round()} dark=${settings.state.isDarkMode}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    final chosen = [
      for (final t in const ['בראשית', 'שמות', 'ויקרא', 'במדבר'])
        books.firstWhere((b) => b.title == t),
    ];
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    for (final b in chosen) {
      final t = TextBookTab(book: b, index: 0, showPageShapeView: false);
      tabs.add(AddTab(t));
      await _waitUntil(tester, () => t.bloc.state is TextBookLoaded,
          timeout: const Duration(seconds: 60), throwOnTimeout: false);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    tabs.add(const SetCurrentTab(0));
    await _pumpFor(tester, const Duration(seconds: 3));
    String order() => '${[for (final t in tabs.state.tabs) t.title]} current=${tabs.state.currentTabIndex}';
    List<Rect> rects() => [for (final e in _slots().evaluate()) tester.getRect(find.byWidget(e.widget))];
    _note('tabs=${_slots().evaluate().length} order=${order()}');
    _note('slots ${[for (final r in rects()) _r(r)]}');

    try {
      await Process.run('xdotool', ['mousemove', '1270', '790']);
    } catch (_) {}

    var frame = 0;
    Future<void> grab(String label, Offset p) async {
      await _pumpFor(tester, const Duration(milliseconds: 150));
      final name = 'f${frame.toString().padLeft(2, '0')}';
      frame++;
      _note('$_phase $name $label pointer=${p.dx.toStringAsFixed(0)},${p.dy.toStringAsFixed(0)} '
          'order=${order()} slots=${[for (final r in rects()) _r(r)]} '
          'feedback(_TabDragFeedback)=${_countType('_TabDragFeedback')} '
          'insertLine(_InsertIndicator)=${_countType('_InsertIndicator')} '
          'miniWindow=${_countType('_MiniWindow')} '
          'dropTypes=${_typesMatching(RegExp('Drop|Split|Feedback|Mini', caseSensitive: false))}');
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(tester, () => File('$_dir/done_$name.txt').existsSync(),
          timeout: const Duration(seconds: 60));
    }

    final (heOk, _) = _uiCheck('$_phase/pre-drag');
    if (!heOk) {
      _note('ABORT: not Hebrew');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(5);
    }

    // 1: in-strip drag of the 2nd tab to the 4th slot.
    var r = rects();
    final start = r[1].center;
    // RTL: the 4th slot is left of the 2nd; aim past the 4th slot's centre.
    final end = Offset(r[3].left + r[3].width * 0.3, r[3].center.dy);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: start);
    await tester.pump();
    await grab('hover', start);
    await mouse.down(start);
    await grab('down', start);
    const steps = 20;
    for (var s = 1; s <= steps; s++) {
      final p = Offset.lerp(start, end, s / steps)!;
      await mouse.moveTo(p);
      await grab('move $s/$steps', p);
    }
    await mouse.up();
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await grab('after drop', end);
    await grab('after drop 2', end);
    _note('$_phase in-strip result order=${order()}');
    File('$_dir/inline_frames.txt').writeAsStringSync('$frame');

    // 2: tear-out still — drag a tab down into the reading area.
    r = rects();
    final s2 = r[1].center;
    final down = Offset(s2.dx, 420);
    await mouse.moveTo(s2);
    await tester.pump();
    await mouse.down(s2);
    await tester.pump();
    for (var s = 1; s <= 12; s++) {
      await mouse.moveTo(Offset.lerp(s2, down, s / 12)!);
      await _pumpFor(tester, const Duration(milliseconds: 60));
    }
    await _pumpFor(tester, const Duration(milliseconds: 800));
    frame = 90;
    await grab('tearout', down);
    // Cancel: back to the original spot and drop in place.
    for (var s = 1; s <= 12; s++) {
      await mouse.moveTo(Offset.lerp(down, s2, s / 12)!);
      await _pumpFor(tester, const Duration(milliseconds: 60));
    }
    await mouse.up();
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('$_phase after tearout-cancel order=${order()}');
    await mouse.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
