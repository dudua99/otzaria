# perf30-mem: זיכרון עם הרבה לשוניות

## שיטה
- upstream/dev bcaafd11b, Ubuntu 24.04 (4 ליבות, 15GB), Flutter 3.50.1, בניית **profile** ללינוקס, Xvfb, ספרייה v44-20261218123905, חלון 1400x900.
- הבדיקה (wip/fix-perf30-mem:mem30_test.dart) רצה בתוך האפליקציה: `flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem30_test.dart --dart-define=MEM_OUT=<dir> [--dart-define=CYCLES=20 --dart-define=WAIT_MIN=5 | --dart-define=VARIANT=pdf|shape|text --dart-define=CYCLES=10 --dart-define=WAIT_MIN=0]`.
- בכל נקודה: VmRSS/RssAnon/RssFile מ-/proc/self/status, ו-getMemoryUsage + getAllocationProfile(gc: true) של ה-isolate הראשי דרך VM service (כל ה-isolates באותה קבוצה חולקים heap, ולכן allHeap בלוג סופר את אותו heap כמה פעמים; המספר הנכון הוא mainHeap).
- semanticsEnabled: false. בריצת הניסיון עם ברירת המחדל של testWidgets (semantics דלוק) ה-heap אחרי פתיחה היה גבוה בכ-15MB (SemanticsConfiguration, AttributedString וכו'); זה לא מה שמשתמש רגיל רואה.
- PDF: שני קבצים שנוצרו מקומית ב-Chromium (gen_pdfs.js; 213KB ו-114KB, עברית).
- הערה: ב-flutter drive --profile גוף בדיקה שנכשל מדווח "All tests passed". לכן הבדיקה כותבת BODY FAILED ללוג, ואף ריצה סופית לא כתבה אותו.

## תוצאות (TABLE.tsv)
- ה-heap של Dart: עלייה 180MB, 18 לשוניות 302MB (כ-6.8MB ללשונית, בעיקר טקסט הספרים: _TwoByteString ו-Link), אחרי סגירה 199MB. 20 מחזורים: 201.8 -> 199.0, שיפוע ‎-0.17MB למחזור. **אין דליפה ב-Dart.**
- מה נשאר אחרי סגירה (מעל העלייה, אחרי 5 דקות): הספר הפתוח (Link ‏+3.9MB, מחרוזות ‏+5MB), מטמון המילון LaazDictionaryEntry (‏3,838, ‏179KB), 10 העותקים ברשימת הלשוניות שנסגרו (_ClosedTabEntry, תקרה 10). כל מחלקה של האפליקציה מתחת ל-200KB.
- מסלולי החזקה (getRetainingPath):
  -   RETAIN _TwoByteString@dart:core (user global): _TwoByteString <- ReaderLocationTracker._lastSignature@3349013836 <- Context.0[0] <- _Closure <- _BroadcastSubscription._onData@5048458 <- _BroadcastSubscription._next@5048458 <- _BroadcastSubscription._next@5048458 <- _BroadcastSubscription._next@5048458 <- _BroadcastSubscription._next@5048458 <- _BroadcastSubscription._next@5048458 <- _BroadcastSubscription._next@504
  -   RETAIN Link@links.dart (user global): Link <- _ImmutableList.127[127] <- _Map{key} <- _LinksByLineMap._memo@3073494773 <- TextBookLoaded.linksByLine <- Context.1[1] <- _Closure <- ListenableBuilder.builder <- ExcludeFocus.child <- StatelessElement._widget@69042623 <- SingleChildRenderObjectElement._child@69042623 <- SingleChildRenderObjectElement._child@69042623 <- StatefulElement._child@69042623 <- SingleChildRend
  -   RETAIN _List@dart:core (class table): 
  -   RETAIN _OneByteString@dart:core (class table): 
  -   RETAIN ReadingAnchor@reading_position.dart (user global): ReadingAnchor <- Context.5[5] <- Context.parent_ <- Context.parent_ <- _Closure <- ReaderItemBox.onUnmount <- _Record.item <- _Map{key} <- _CombinedViewState._readerItems@3211284802 <- StatefulElement._state@69042623 <- StatefulElement._child@69042623 <- SingleChildStatefulElement._child@69042623 <- SingleChildStatefulElement._child@69042623 <- _BlocListener
  -   RETAIN TextBook@books.dart (user global): TextBook <- _GrowableList.4[4] <- Category.books <- _GrowableList.0[0] <- Category.subCategories <- _GrowableList.15[15] <- Library.subCategories <- DataRepository._lastSuccessfulLibrary@1709154452 <- LibraryBloc._repository@262342424 <- Context.0[0] <- _Closure <- _ForwardingStreamSubscription._onData@5048458 <- _Closure <- _ForwardingStreamSubscription._onDone@5048458 <- 
  -   RETAIN Bookmark@bookmark.dart (user global): Bookmark <- _GrowableList.64[64] <- HistoryLoaded.history <- HistoryBloc._state@270502097 <- _CreateInheritedProviderState._value@257291839 <- _InheritedProviderScopeElement._delegateState@257291839 <- _List.9[9] <- _CompressedNode.keyValuePairs <- _List.18[18] <- _FullNode.descendants <- PersistentHashMap._root@681137193 <- StatefulElement._inheritedElements@69042623 <-
- מחלקות שגדלו במחזורים: Bookmark/TextBook/ReadingAnchor = ההיסטוריה (HistoryBloc._maxHistorySize = 200), BookOpenAttempt (recent_book_opens, capacity), _ClosedTabEntry (10), Breadcrumb של Sentry. כולן עם תקרה.
- RSS נייטיבי: גדל ‎+24.5MB למחזור עד מחזור 14 ואז שטוח (RssAnon ‏1254-1308MB). malloc_trim(0) דרך gdb: אחרי סגירת 17 לשוניות שוחררו 142MB, במחזור 16 רק 52MB. כלומר רוב הגידול הוא זיכרון נייטיבי בשימוש או מפוצל, לא free ש-glibc שומר.
- לפי סוג (תהליך נפרד לכל אחד): PDF ‏+237MB בפתיחה הראשונה ואז ‎+15.6MB למחזור (2 קבצים); צורת הדף ‎+8.4; טקסט ‎+6.5 עם ירידות. ה-PDF הוא החשוד העיקרי.
- RssFile (‏~590MB) הוא בעיקר דפים ממופים של אינדקס החיפוש (324MB, ‏index/library, נבנה על המכונה הזו בריצות קודמות), ספריות (libLLVM, libapp, WPE) ו-seforim.db ‏(56MB). זה זיכרון שהמערכת יכולה לפנות.

## למה אין commit
- אין דליפה ב-Dart לתקן. המועמד לחיסכון שגדול מ-20MB לעשר לשוניות הוא malloc_trim בלינוקס, והמקום שלו (lib/core/sqlite_memory_release.dart, שכבר מפנה את SQLite ברקע) נמצא בקבצים של PR #3036 הפתוח (perf-avoid-files.md). גם לא ברור שזה עוזר למשתמשי Windows, הרוב.
- כפילות מחרוזות ב-Link (path2/connectionType/targetFileType חדשות לכל שורה ב-_linkFromRow): לפי חישוב כ-110 בתים לקישור, כ-9MB ל-83,522 הקישורים של 18 הלשוניות, כלומר כ-5MB לעשר לשוניות. מתחת לסף, והקובץ נמצא ב-PR #7939 שלנו.

## מוצע לתור
ROW: pdfmem30 bug (Linux profile, dev bcaafd11b: פתיחה וסגירה של שני PDF משאירות +237MB RssAnon אחרי הפעם הראשונה ו-+15.6MB לכל מחזור אחר כך, ה-heap של Dart שטוח. למדוד ב-heaptrack (לינוקס) או ETW/VMMap (Windows) מי מחזיק: מטמון המסמכים של pdfrx/pdfium, raster cache, PdfrxEngineWorker. דליפה אמיתית = בדיקה שנכשלת בספירת מסמכים פתוחים של pdfium.)

## שחזור
wip/fix-perf30-mem @ b928b0559: mem30_test.dart, gen_pdfs.js, analyze.py, full_log.txt, full_heap.jsonl, full_trim.txt, full_rss_split.txt; ותוצאות ה-variants (variant_*_log.txt, variant_*_heap.jsonl, variants.sh) ב-1447113c7.
