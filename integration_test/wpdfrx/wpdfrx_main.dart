// זמני (winpdfrx0101, לא ל-PR): PR #8741 (pdfrx 3.9.1) מול dev באפליקציה
// האמיתית ב-Windows: עמוד שמור אחרי הפעלה מחדש, רענון ספרייה, בחירה בעכבר
// אמיתית (SendInput), ומסך ההדפסה עד התצוגה המקדימה.
// שלב A (אין phaseA.txt): פותח PDF של 120 עמודים, עובר לעמוד 57, סוגר את
// החלון כרגיל. שלב B: כל השאר.
import 'dart:async';
import 'dart:ffi' hide Size;
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' show find;
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/printing/view/printing_screen.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:printing/printing.dart';
import 'package:window_manager/window_manager.dart';

import 'common.dart';

const _pdf = String.fromEnvironment('PDF');
const _target = 57;

File get _phaseA => File('$outDir/phaseA.txt');

// ---------- עכבר אמיתי ----------
final _u32 = DynamicLibrary.open('user32.dll');
final _setCursorPos = _u32
    .lookupFunction<Int32 Function(Int32, Int32), int Function(int, int)>(
      'SetCursorPos',
    );
final _mouseEvent = _u32
    .lookupFunction<
      Void Function(Uint32, Uint32, Uint32, Uint32, IntPtr),
      void Function(int, int, int, int, int)
    >('mouse_event');
final _findWindowExW = _u32
    .lookupFunction<
      IntPtr Function(IntPtr, IntPtr, Pointer<Utf16>, Pointer<Utf16>),
      int Function(int, int, Pointer<Utf16>, Pointer<Utf16>)
    >('FindWindowExW');
final _clientToScreen = _u32
    .lookupFunction<
      Int32 Function(IntPtr, Pointer<Int32>),
      int Function(int, Pointer<Int32>)
    >('ClientToScreen');

/// ראשית אזור הלקוח של ה-FLUTTERVIEW בחלון הראשי, בפיקסלים של המסך.
Offset _viewOrigin() {
  final runner = runnerWindows().first;
  final cls = 'FLUTTERVIEW'.toNativeUtf16();
  final pt = calloc<Int32>(2);
  try {
    final view = _findWindowExW(runner, 0, cls, nullptr);
    _clientToScreen(view == 0 ? runner : view, pt);
    return Offset(pt[0].toDouble(), pt[1].toDouble());
  } finally {
    calloc.free(cls);
    calloc.free(pt);
  }
}

Future<void> _realDrag(Offset fromGlobal, Offset toGlobal, double dpr) async {
  final o = _viewOrigin();
  Offset scr(Offset g) => o + g * dpr;
  final a = scr(fromGlobal), b = scr(toGlobal);
  note('real drag screen $a -> $b (origin $o dpr $dpr)');
  _setCursorPos(a.dx.round(), a.dy.round());
  await wait(const Duration(milliseconds: 300));
  _mouseEvent(0x0002, 0, 0, 0, 0); // LEFTDOWN
  await wait(const Duration(milliseconds: 150));
  for (var i = 1; i <= 20; i++) {
    final p = Offset.lerp(a, b, i / 20)!;
    _setCursorPos(p.dx.round(), p.dy.round());
    await wait(const Duration(milliseconds: 30));
  }
  await wait(const Duration(milliseconds: 200));
  _mouseEvent(0x0004, 0, 0, 0, 0); // LEFTUP
  await wait(const Duration(milliseconds: 800));
}

typedef _EnumProc = Int32 Function(IntPtr, IntPtr);
final _enumWindows = _u32
    .lookupFunction<
      Int32 Function(Pointer<NativeFunction<_EnumProc>>, IntPtr),
      int Function(Pointer<NativeFunction<_EnumProc>>, int)
    >('EnumWindows');
final _getPid = _u32
    .lookupFunction<
      Uint32 Function(IntPtr, Pointer<Uint32>),
      int Function(int, Pointer<Uint32>)
    >('GetWindowThreadProcessId');
final _isVisible = _u32
    .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
      'IsWindowVisible',
    );
final _className = _u32
    .lookupFunction<
      Int32 Function(IntPtr, Pointer<Utf16>, Int32),
      int Function(int, Pointer<Utf16>, int)
    >('GetClassNameW');
final _windowText = _u32
    .lookupFunction<
      Int32 Function(IntPtr, Pointer<Utf16>, Int32),
      int Function(int, Pointer<Utf16>, int)
    >('GetWindowTextW');
final _postMessage = _u32
    .lookupFunction<
      Int32 Function(IntPtr, Uint32, IntPtr, IntPtr),
      int Function(int, int, int, int)
    >('PostMessageW');

final _found = <int>[];
int _collect(int hwnd, int _) {
  _found.add(hwnd);
  return 1;
}

/// חלונות עליונים גלויים של התהליך: (hwnd, כותרת, מחלקה).
List<(int, String, String)> _ourWindows() {
  _found.clear();
  _enumWindows(Pointer.fromFunction<_EnumProc>(_collect, 0), 0);
  final out = <(int, String, String)>[];
  final p = calloc<Uint32>();
  final buf = calloc<Uint16>(256).cast<Utf16>();
  try {
    for (final h in _found) {
      _getPid(h, p);
      if (p.value != pid || _isVisible(h) == 0) continue;
      _className(h, buf, 256);
      final cls = buf.toDartString();
      _windowText(h, buf, 256);
      out.add((h, buf.toDartString(), cls));
    }
  } finally {
    calloc.free(p);
    calloc.free(buf);
  }
  return out;
}

Future<void> _realClick(Offset g, double dpr, {bool right = false}) async {
  final p = _viewOrigin() + g * dpr;
  _setCursorPos(p.dx.round(), p.dy.round());
  await wait(const Duration(milliseconds: 300));
  _mouseEvent(right ? 0x0008 : 0x0002, 0, 0, 0, 0);
  await wait(const Duration(milliseconds: 100));
  _mouseEvent(right ? 0x0010 : 0x0004, 0, 0, 0, 0);
  await wait(const Duration(milliseconds: 500));
}

Future<void> _syntheticDrag(Offset a, Offset b, int viewId) async {
  const p = 900;
  GestureBinding.instance.handlePointerEvent(
    PointerDownEvent(
      pointer: p,
      position: a,
      viewId: viewId,
      kind: PointerDeviceKind.mouse,
      buttons: kPrimaryButton,
    ),
  );
  for (var i = 1; i <= 20; i++) {
    await wait(const Duration(milliseconds: 30));
    GestureBinding.instance.handlePointerEvent(
      PointerMoveEvent(
        pointer: p,
        position: Offset.lerp(a, b, i / 20)!,
        viewId: viewId,
        kind: PointerDeviceKind.mouse,
        buttons: kPrimaryButton,
      ),
    );
  }
  GestureBinding.instance.handlePointerEvent(
    PointerUpEvent(
      pointer: p,
      position: b,
      viewId: viewId,
      kind: PointerDeviceKind.mouse,
    ),
  );
  await wait(const Duration(milliseconds: 800));
}

void main() => runGuarded(() async {
  final isB = _phaseA.existsSync();
  await startApp();
  final win = AppWindowKeys.registered.firstWhere(
    (w) => w.id == AppWindowId.primary,
  );
  BuildContext c() => win.navigator.currentContext!;
  await prepare(c());
  final tabs = c().read<TabsBloc>();
  note(
    'side=$phase stage=${isB ? 'B' : 'A'} pdf=$_pdf '
    'exists=${File(_pdf).existsSync()} size=${File(_pdf).lengthSync()}',
  );
  final err0 = errorsLen();

  PdfBookTab? findTab() {
    for (final t in tabs.state.tabs) {
      if (t is PdfBookTab && t.book.path == _pdf) return t;
    }
    return null;
  }

  Future<PdfBookTab> ready(PdfBookTab t, String label) async {
    final sw = Stopwatch()..start();
    await waitUntil(
      () =>
          t.pdfViewerController.isReady &&
          t.pdfViewerController.pageCount == 120 &&
          t.pdfViewerController.pageNumber != null,
      timeout: const Duration(minutes: 2),
    );
    var docChanges = 0;
    t.documentRef.addListener(() {
      docChanges++;
      note('$label documentRef changed #$docChanges');
    });
    var outlineChanges = 0;
    t.outline.addListener(() {
      outlineChanges++;
      note(
        '$label outline changed #$outlineChanges len=${t.outline.value?.length}',
      );
    });
    note(
      '$label ready after ${sw.elapsedMilliseconds} ms '
      'page=${t.pdfViewerController.pageNumber}',
    );
    return t;
  }

  if (!isB) {
    tabs.add(CloseAllTabs());
    await wait(const Duration(seconds: 2));
    tabs.add(
      AddTab(
        PdfBookTab(
          book: PdfBook(title: 'בדיקת pdfrx', path: _pdf),
          pageNumber: 1,
        ),
      ),
    );
    await waitUntil(() => findTab() != null);
    final t = await ready(findTab()!, 'A');
    await wait(const Duration(seconds: 3));
    t.jumpToPage(_target);
    await waitUntil(
      () => t.pdfViewerController.pageNumber == _target,
      timeout: const Duration(seconds: 30),
      throwOnTimeout: false,
    );
    await wait(const Duration(seconds: 5));
    note(
      'A RESULT page before close=${t.pdfViewerController.pageNumber} '
      'tab.pageNumber=${t.pageNumber} outline=${t.outline.value?.length}',
    );
    await shot('${phase}_A_page$_target');
    note('A errors: ${errorsSince(err0).trim()}');
    _phaseA.writeAsStringSync('${t.pdfViewerController.pageNumber}');
    note('A closing the window normally');
    unawaited(windowManager.close());
    await wait(const Duration(seconds: 40));
    note('A still alive after close, exiting');
    exit(3);
  }

  // ---------- B1: עמוד שמור אחרי הפעלה מחדש ----------
  final restored = await waitUntil(
    () => findTab() != null,
    timeout: const Duration(seconds: 60),
    throwOnTimeout: false,
  );
  note(
    'B tabs=${tabs.state.tabs.map((t) => '${t.runtimeType}:${t.title}').toList()}',
  );
  if (!restored) {
    note('B RESULT saved_page: no restored PDF tab');
    finish('fail-no-tab', 0);
  }
  tabs.add(SetCurrentTab(tabs.state.tabs.indexOf(findTab()!)));
  final t = await ready(findTab()!, 'B');
  final ctl = t.pdfViewerController;
  await wait(const Duration(seconds: 6));
  note(
    'B RESULT saved_page=${ctl.pageNumber} expected=${_phaseA.readAsStringSync()} '
    'tab.pageNumber=${t.pageNumber} outline=${t.outline.value?.length}',
  );
  await shot('${phase}_B1_restored');

  // ---------- B2: רענון ספרייה ומעבר טאבים ----------
  final docBefore = t.documentRef.value;
  c().read<LibraryBloc>().add(const RefreshLibrary());
  await wait(const Duration(seconds: 15));
  note(
    'B RESULT after_refresh page=${ctl.pageNumber} ready=${ctl.isReady} '
    'sameDocRef=${identical(docBefore, t.documentRef.value)}',
  );
  await shot('${phase}_B2_after_refresh');
  tabs.add(
    AddTab(SearchingTab('חיפוש', 'בדיקה', autoRunInitialSearch: false)),
  );
  await wait(const Duration(seconds: 3));
  tabs.add(SetCurrentTab(tabs.state.tabs.indexOf(t)));
  await wait(const Duration(seconds: 5));
  note('B RESULT after_tab_switch page=${ctl.pageNumber} ready=${ctl.isReady}');

  // ---------- B3: בחירה בעכבר ----------
  if (ctl.pageNumber != _target) {
    t.jumpToPage(_target);
    await wait(const Duration(seconds: 4));
  }
  final page = ctl.document.pages[_target - 1];
  final rect = ctl.layout.pageLayouts[_target - 1];
  final s = rect.width / page.width;
  // השורה "Page 57 alpha ..." בגופן 16pt, קו בסיס 88pt מלמעלה, x מ-72pt.
  Offset docPt(double x, double yTop) => rect.topLeft + Offset(x * s, yTop * s);
  final from = ctl.documentToGlobal(docPt(74, 82))!;
  final to = ctl.documentToGlobal(docPt(300, 82))!;
  final view = View.of(c());
  note(
    'B page pts=${page.width}x${page.height} layout=$rect zoom=${ctl.currentZoom} '
    'from=$from to=$to',
  );
  await foreground(runnerWindows().first);
  await _realDrag(from, to, view.devicePixelRatio);
  var how = 'real';
  if (!ctl.textSelectionDelegate.hasSelectedText) {
    note('B no selection after the real drag, trying a synthetic one');
    how = 'synthetic';
    await _syntheticDrag(from, to, view.viewId);
  }
  final has = ctl.textSelectionDelegate.hasSelectedText;
  final sel = has ? await ctl.textSelectionDelegate.getSelectedText() : '';
  note('B RESULT selection how=$how has=$has text="${plain(sel)}"');
  await shot('${phase}_B3_selection');
  await Clipboard.setData(const ClipboardData(text: 'empty'));
  await foreground(runnerWindows().first);
  note('B focus before Ctrl+C: ${FocusManager.instance.primaryFocus}');
  await tapKey(0x43, ctrl: true);
  await wait(const Duration(seconds: 1));
  var clip = await Clipboard.getData(Clipboard.kTextPlain);
  note(
    'B RESULT ctrl_c clipboard="${plain(clip?.text ?? '')}" '
    'has=${ctl.textSelectionDelegate.hasSelectedText}',
  );
  // העתקה מתפריט ההקשר (לחיצה ימנית אמיתית על הבחירה).
  await Clipboard.setData(const ClipboardData(text: 'empty'));
  await _realClick(
    docToGlobalOr(ctl, docPt(150, 82)),
    view.devicePixelRatio,
    right: true,
  );
  await wait(const Duration(seconds: 1));
  note(
    'B context menu texts=${texts().where((t) => t.length < 30).take(60).toList()}',
  );
  await shot('${phase}_B3_context_menu');
  final copyItem = find.text('העתקה');
  if (copyItem.evaluate().isNotEmpty) {
    await tapFinder(copyItem.last);
    await wait(const Duration(seconds: 1));
    clip = await Clipboard.getData(Clipboard.kTextPlain);
    note('B RESULT menu_copy clipboard="${plain(clip?.text ?? '')}"');
  } else {
    note('B RESULT menu_copy: no "העתקה" item');
    await tapKey(0x1B);
  }
  await wait(const Duration(seconds: 1));
  // לחיצה אחת בלי גרירה במקום אחר בעמוד: 3 פעמים, בחירה חדשה בכל פעם.
  for (var i = 1; i <= 3; i++) {
    if (!ctl.textSelectionDelegate.hasSelectedText) {
      await _realDrag(from, to, view.devicePixelRatio);
    }
    final before = ctl.textSelectionDelegate.hasSelectedText;
    await _realClick(
      docToGlobalOr(ctl, docPt(300, 400)),
      view.devicePixelRatio,
    );
    await wait(const Duration(seconds: 1));
    note(
      'B RESULT click_clears #$i before=$before '
      'after=${ctl.textSelectionDelegate.hasSelectedText}',
    );
  }
  await _realClick(docToGlobalOr(ctl, docPt(300, 400)), view.devicePixelRatio);

  // ---------- B4: מסך ההדפסה ----------
  try {
    final printers = await Printing.listPrinters();
    note(
      'B printers=${printers.map((p) => '${p.name}${p.isDefault ? '*' : ''}').toList()}',
    );
  } catch (e) {
    note('B listPrinters failed: $e');
  }
  final printIcon = find.byWidgetPredicate(
    (w) => w is Icon && w.icon == FluentIcons.print_24_regular,
  );
  final sw = Stopwatch()..start();
  final more = find.descendant(
    of: find.byKey(const ValueKey('pdf_actions')),
    matching: find.byWidgetPredicate(
      (w) => w is Icon && w.icon == FluentIcons.more_vertical_24_regular,
    ),
  );
  if (printIcon.evaluate().isNotEmpty) {
    await tapFinder(printIcon.first);
  } else if (more.evaluate().isNotEmpty) {
    note('B print is in the overflow menu');
    await tapFinder(more.first);
    await wait(const Duration(seconds: 2));
    await shot('${phase}_B4_overflow_menu');
    await tapFinder(find.text('הדפס').last);
  } else {
    note('B no print icon and no overflow, Ctrl+P');
    await tapKey(0x50, ctrl: true);
  }
  await waitUntil(
    () => find.byType(PrintingScreen).evaluate().isNotEmpty,
    timeout: const Duration(seconds: 30),
  );
  int previewImages() => find
      .descendant(
        of: find.byType(PrintingScreen),
        matching: find.byType(RawImage),
      )
      .evaluate()
      .where((e) => (e.widget as RawImage).image != null)
      .length;
  final got = await waitUntil(
    () => previewImages() > 0,
    timeout: const Duration(seconds: 90),
    throwOnTimeout: false,
  );
  note(
    'B RESULT print_preview images=${previewImages()} ok=$got '
    'after ${sw.elapsedMilliseconds} ms texts=${texts(find.byType(PrintingScreen)).take(30).toList()}',
  );
  await wait(const Duration(seconds: 3));
  await shot('${phase}_B4_print_preview');
  // הכפתור "הדפסה" פותח את חלון ההדפסה של Windows; סקריפט חיצוני מצלם
  // אותו, בוחר Microsoft Print to PDF ויוצא ב-Esc (לא מדפיס).
  final printBtn = find.text('הדפסה');
  if (printBtn.evaluate().isNotEmpty) {
    final before = _ourWindows().map((w) => w.$1).toSet();
    await tapFinder(printBtn.last);
    (int, String, String)? dlg;
    await waitUntil(
      () {
        for (final w in _ourWindows()) {
          if (!before.contains(w.$1) && w.$3 != 'FLUTTER_RUNNER_WIN32_WINDOW') {
            dlg = w;
            return true;
          }
        }
        return false;
      },
      timeout: const Duration(seconds: 30),
      throwOnTimeout: false,
    );
    note(
      'B RESULT native_dialog=${dlg == null ? 'none' : 'title="${dlg!.$2}" class=${dlg!.$3}'} '
      'all=${_ourWindows().map((w) => '${w.$3}:"${w.$2}"').toList()}',
    );
    if (dlg != null) {
      await wait(const Duration(seconds: 3));
      await shot('${phase}_B4_native_dialog');
      // IDCANCEL: סוגר בלי להדפיס.
      _postMessage(dlg!.$1, 0x0111, 2, 0);
      final closed = await waitUntil(
        () => !_ourWindows().any((w) => w.$1 == dlg!.$1),
        timeout: const Duration(seconds: 10),
        throwOnTimeout: false,
      );
      if (!closed) _postMessage(dlg!.$1, 0x0010, 0, 0);
      note('B native dialog closed by IDCANCEL=$closed');
    }
    await waitUntil(
      () => find.text('הדפסה').evaluate().isNotEmpty,
      timeout: const Duration(seconds: 20),
      throwOnTimeout: false,
    );
    await wait(const Duration(seconds: 2));
    note(
      'B after native dialog: snacks=${snackTexts()} '
      'printScreen=${find.byType(PrintingScreen).evaluate().length}',
    );
    await shot('${phase}_B4_after_native_dialog');
  } else {
    note('B print button not found');
  }
  final cancel = find.text('ביטול');
  if (cancel.evaluate().isNotEmpty) await tapFinder(cancel.last);
  await waitUntil(
    () => find.byType(PrintingScreen).evaluate().isEmpty,
    timeout: const Duration(seconds: 20),
    throwOnTimeout: false,
  );
  await wait(const Duration(seconds: 5));
  note(
    'B RESULT after_print ready=${ctl.isReady} '
    'page=${ctl.isReady ? ctl.pageNumber : null} '
    'printScreen=${find.byType(PrintingScreen).evaluate().length}',
  );
  await shot('${phase}_B5_after_print');
  note('B RESULT errors="${errorsSince(err0).trim()}"');
  finish('ok');
});

Offset docToGlobalOr(PdfViewerController ctl, Offset doc) =>
    ctl.documentToGlobal(doc) ?? Offset.zero;
