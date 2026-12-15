# 7121 real3 — tear-out threshold in the real Linux app (QA 7121tq)

Code: feat/tab-drag-chrome-like-7121 @ 7b7b9e9e8dffa725cbe1b8aab9acddcaff2f0786 (= 45eb927a7 + doc-comment commit; based on upstream/dev 46dd7454f). Linux GTK app on Xvfb+openbox, Flutter 3.50.1, library v41-20261126162443 (DB only, no index: the indexing toast is present, outside the drag area), he_IL locale, window 1280x800 DPR 1, light theme. Pointer = mouse TestGesture inside the integration test (real GestureBinding/Draggable); capture by import -window.

- wobble10_after.gif (1280x300 crop, f00–f16): drag tab 2 along the strip, down to 10px below the strip (y=50), held 3.1s (3 frames), back into the strip, drop → order [בראשית, ויקרא, במדבר, שמות]. _TabDragFeedback/_MiniWindow/_DropPreview = 0 in every frame.
- pull40_after.gif (f50–f58): drag tab 2 then jump 40px below the strip (y=80): at +70ms no mock (log), at +296ms _TabDragFeedback=1 _MiniWindow=1 _DropPreview=1 with no further pointer movement; back into the strip → mock gone, drop in place, order unchanged.
- hold10_full.png = f09 (10px below, 1.0s), hold40_full.png = f51 (40px below, mock + split preview).

## [SHOTS] log
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 1
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
window size=1280x800 dark=false
tabs=4 order=[בראשית, שמות, ויקרא, במדבר] current=0
slots [L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40]
after/pre-drag navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
strip bottom=40 (pointer below = strip.bottom + N)
after f00 A hover pointer=933,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after f01 A down pointer=933,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after f02 A along 1/4 pointer=898,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L828 T0 R968 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A along 1/4 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f03 A along 2/4 pointer=863,20 order=[בראשית, שמות, ויקרא, במדבר] current=0 slots=[L1003 T0 R1143 B40, L793 T0 R933 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A along 2/4 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f04 A along 3/4 pointer=828,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L758 T0 R898 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A along 3/4 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f05 A along 4/4 pointer=793,20 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L723 T0 R863 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A along 4/4 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f06 A down10 1/3 pointer=793,30 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L723 T0 R863 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A down10 1/3 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f07 A down10 2/3 pointer=793,40 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L723 T0 R863 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A down10 2/3 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f08 A down10 3/3 pointer=793,50 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L723 T0 R863 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A down10 3/3 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f09 A hold10 #1 pointer=793,50 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L723 T0 R863 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   A hold10 #1 elapsed=1049ms feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f10 A hold10 #2 pointer=793,50 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L723 T0 R863 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   A hold10 #2 elapsed=1874ms feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f11 A hold10 #3 pointer=793,50 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L723 T0 R863 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   A hold10 #3 elapsed=3166ms feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f12 A back 1/4 pointer=751,43 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L681 T0 R821 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A back 1/4 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f13 A back 2/4 pointer=709,35 order=[בראשית, שמות, ויקרא, במדבר] current=2 slots=[L1003 T0 R1143 B40, L639 T0 R779 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A back 2/4 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f14 A back 3/4 pointer=667,28 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L597 T0 R737 B40, L863 T0 R1003 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A back 3/4 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f15 A back 4/4 pointer=625,20 order=[בראשית, שמות, ויקרא, במדבר] current=3 slots=[L1003 T0 R1143 B40, L583 T0 R723 B40, L863 T0 R1003 B40, L723 T0 R863 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture A back 4/4 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f16 A after drop pointer=625,20 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after A result order=[בראשית, ויקרא, במדבר, שמות] current=3
after f50 B hover pointer=933,20 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after B entered below40 +70ms feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after B below40 +296ms feedback(_TabDragFeedback)=1 miniWindow=1 dropPreview=1
after f51 B hold40 #1 pointer=933,80 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L913 T80 R1053 B120] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=0 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _DropPreview, _TabDragFeedback, _MiniWindow}
after   B hold40 #1 elapsed=1646ms feedback(_TabDragFeedback)=1 miniWindow=1 dropPreview=1
after f52 B hold40 #2 pointer=933,80 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L913 T80 R1053 B120] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=0 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _DropPreview, _TabDragFeedback, _MiniWindow}
after   B hold40 #2 elapsed=3016ms feedback(_TabDragFeedback)=1 miniWindow=1 dropPreview=1
after f53 B hold40 #3 pointer=933,80 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L913 T80 R1053 B120] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=0 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _DropPreview, _TabDragFeedback, _MiniWindow}
after   B hold40 #3 elapsed=3802ms feedback(_TabDragFeedback)=1 miniWindow=1 dropPreview=1
after f54 B hold40 #4 pointer=933,80 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L913 T80 R1053 B120] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=0 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _DropPreview, _TabDragFeedback, _MiniWindow}
after   B hold40 #4 elapsed=4950ms feedback(_TabDragFeedback)=1 miniWindow=1 dropPreview=1
after f55 B back 1/3 pointer=933,60 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40, L913 T60 R1053 B100] feedback(_TabDragFeedback)=1 insertLine(_InsertIndicator)=0 miniWindow=1 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>, _DropPreview, _TabDragFeedback, _MiniWindow}
after   post-capture B back 1/3 feedback(_TabDragFeedback)=1 miniWindow=1 dropPreview=1
after f56 B back 2/3 pointer=933,40 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture B back 2/3 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f57 B back 3/3 pointer=933,20 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after   post-capture B back 3/3 feedback(_TabDragFeedback)=0 miniWindow=0 dropPreview=0
after f58 B after drop pointer=933,20 order=[בראשית, ויקרא, במדבר, שמות] current=3 slots=[L1003 T0 R1143 B40, L863 T0 R1003 B40, L723 T0 R863 B40, L583 T0 R723 B40] feedback(_TabDragFeedback)=0 insertLine(_InsertIndicator)=0 miniWindow=0 dropTypes={InProcessTabDropReceiver, PaneDropTarget, SplitPaneView, SplitedViewScreen, BarSplitButton<int>, BarSplitButton<void>}
after B result order=[בראשית, ויקרא, במדבר, שמות] current=3
finished
```
## watch.log
```
08:02:21 watching /tmp/shots_r3
08:05:35 captured f00 wid=8388611 size=1280x800
08:05:36 captured f01 wid=8388611 size=1280x800
08:05:37 captured f02 wid=8388611 size=1280x800
08:05:38 captured f03 wid=8388611 size=1280x800
08:05:39 captured f04 wid=8388611 size=1280x800
08:05:40 captured f05 wid=8388611 size=1280x800
08:05:41 captured f06 wid=8388611 size=1280x800
08:05:41 captured f07 wid=8388611 size=1280x800
08:05:42 captured f08 wid=8388611 size=1280x800
08:05:44 captured f09 wid=8388611 size=1280x800
08:05:44 captured f10 wid=8388611 size=1280x800
08:05:46 captured f11 wid=8388611 size=1280x800
08:05:46 captured f12 wid=8388611 size=1280x800
08:05:47 captured f13 wid=8388611 size=1280x800
08:05:48 captured f14 wid=8388611 size=1280x800
08:05:49 captured f15 wid=8388611 size=1280x800
08:05:51 captured f16 wid=8388611 size=1280x800
08:05:52 captured f50 wid=8388611 size=1280x800
08:05:54 captured f51 wid=8388611 size=1280x800
08:05:55 captured f52 wid=8388611 size=1280x800
08:05:56 captured f53 wid=8388611 size=1280x800
08:05:57 captured f54 wid=8388611 size=1280x800
08:05:58 captured f55 wid=8388611 size=1280x800
08:05:59 captured f56 wid=8388611 size=1280x800
08:05:59 captured f57 wid=8388611 size=1280x800
08:06:01 captured f58 wid=8388611 size=1280x800
08:06:02 finished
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

  testWidgets('tab tear-out threshold GIF (#7121 real3) $_phase', timeout: Timeout.none, (tester) async {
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

    String gate() =>
        'feedback(_TabDragFeedback)=${_countType('_TabDragFeedback')} '
        'miniWindow=${_countType('_MiniWindow')} '
        'dropPreview=${_countType('_DropPreview')}';

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    var r = rects();
    final strip = r.reduce((a, b) => a.expandToInclude(b));
    _note('strip bottom=${strip.bottom.round()} (pointer below = strip.bottom + N)');
    final start = r[1].center;
    final mid = Offset(r[2].center.dx, start.dy);
    final end = Offset(r[3].left + r[3].width * 0.3, start.dy);
    final below10 = Offset(mid.dx, strip.bottom + 10);

    Future<void> moveSteps(Offset from, Offset to, int n, String label,
        {bool shoot = true}) async {
      for (var s = 1; s <= n; s++) {
        final p = Offset.lerp(from, to, s / n)!;
        await mouse.moveTo(p);
        if (shoot) {
          await grab('$label $s/$n', p);
          _note('$_phase   post-capture $label $s/$n ${gate()}');
        } else {
          await _pumpFor(tester, const Duration(milliseconds: 40));
        }
      }
    }

    // A: 10px below the strip and back — stays a reorder.
    await mouse.addPointer(location: start);
    await tester.pump();
    await grab('A hover', start);
    await mouse.down(start);
    await grab('A down', start);
    await moveSteps(start, mid, 4, 'A along');
    await moveSteps(mid, below10, 3, 'A down10');
    final sw = Stopwatch()..start();
    for (var k = 1; k <= 3; k++) {
      await grab('A hold10 #$k', below10);
      _note('$_phase   A hold10 #$k elapsed=${sw.elapsedMilliseconds}ms ${gate()}');
    }
    await moveSteps(below10, end, 4, 'A back');
    await mouse.up();
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await grab('A after drop', end);
    _note('$_phase A result order=${order()}');

    // B: 40px below the strip, held >200ms — tears out.
    r = rects();
    final s2 = r[1].center;
    final below40 = Offset(s2.dx, strip.bottom + 40);
    frame = 50;
    await mouse.moveTo(s2);
    await tester.pump();
    await grab('B hover', s2);
    await mouse.down(s2);
    await tester.pump();
    // Start the drag inside the strip, then jump 40px below in one step.
    await mouse.moveTo(s2 + const Offset(-12, 0));
    await _pumpFor(tester, const Duration(milliseconds: 60));
    await mouse.moveTo(below40);
    final sw2 = Stopwatch()..start();
    await tester.pump(const Duration(milliseconds: 16));
    _note('$_phase B entered below40 +${sw2.elapsedMilliseconds}ms ${gate()}');
    await tester.pump(const Duration(milliseconds: 16));
    _note('$_phase B below40 +${sw2.elapsedMilliseconds}ms ${gate()}');
    for (var k = 1; k <= 4; k++) {
      await grab('B hold40 #$k', below40);
      _note('$_phase   B hold40 #$k elapsed=${sw2.elapsedMilliseconds}ms ${gate()}');
    }
    // Cancel: back into the strip at the start and drop in place.
    await moveSteps(below40, s2, 3, 'B back');
    await mouse.up();
    await _pumpFor(tester, const Duration(seconds: 1));
    await grab('B after drop', s2);
    _note('$_phase B result order=${order()}');
    await mouse.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
