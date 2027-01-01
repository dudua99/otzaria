// זמני (pdfctrlc0101, לא ל-PR): Ctrl+F, Ctrl+C ו-Ctrl+P ב-PDF על Windows
// אמיתי, אחרי בחירה בגרירת עכבר אמיתית. המקשים נשלחים ב-SendInput עם קוד
// סריקה, כמו מקלדת. Ctrl+F קודם, כביקורת שהכלי עצמו עובד.
import 'dart:async';
import 'dart:ffi' hide Size;
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' show find;
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/printing/view/printing_screen.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';

import 'common.dart';

const _pdf = String.fromEnvironment('PDF');
const _target = 57;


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

Future<void> _realClick(Offset g, double dpr, {bool right = false}) async {
  final p = _viewOrigin() + g * dpr;
  _setCursorPos(p.dx.round(), p.dy.round());
  await wait(const Duration(milliseconds: 300));
  _mouseEvent(right ? 0x0008 : 0x0002, 0, 0, 0, 0);
  await wait(const Duration(milliseconds: 100));
  _mouseEvent(right ? 0x0010 : 0x0004, 0, 0, 0, 0);
  await wait(const Duration(milliseconds: 500));
}

void main() => runGuarded(() async {
  await startApp();
  logKeys();
  final win = AppWindowKeys.registered.firstWhere(
    (w) => w.id == AppWindowId.primary,
  );
  BuildContext c() => win.navigator.currentContext!;
  await prepare(c());
  final tabs = c().read<TabsBloc>();
  final err0 = errorsLen();
  note('pdf=$_pdf exists=${File(_pdf).existsSync()}');

  tabs.add(CloseAllTabs());
  await wait(const Duration(seconds: 2));
  tabs.add(
    AddTab(
      PdfBookTab(
        book: PdfBook(title: 'בדיקת מקשים', path: _pdf),
        pageNumber: 1,
      ),
    ),
  );
  PdfBookTab? findTab() {
    for (final t in tabs.state.tabs) {
      if (t is PdfBookTab && t.book.path == _pdf) return t;
    }
    return null;
  }

  await waitUntil(() => findTab() != null);
  final t = findTab()!;
  final ctl = t.pdfViewerController;
  await waitUntil(
    () => ctl.isReady && ctl.pageCount == 120 && ctl.pageNumber != null,
    timeout: const Duration(minutes: 2),
  );
  await wait(const Duration(seconds: 3));
  t.jumpToPage(_target);
  await waitUntil(
    () => ctl.pageNumber == _target,
    timeout: const Duration(seconds: 30),
    throwOnTimeout: false,
  );
  await wait(const Duration(seconds: 4));
  final view = View.of(c());
  final dpr = view.devicePixelRatio;
  // המיקום מחושב מחדש בכל פעם: פתיחת החלונית בצד משנה את הפריסה.
  Offset docPt(double x, double yTop) {
    final page = ctl.document.pages[_target - 1];
    final rect = ctl.layout.pageLayouts[_target - 1];
    final s = rect.width / page.width;
    return ctl.documentToGlobal(rect.topLeft + Offset(x * s, yTop * s)) ??
        Offset.zero;
  }

  Offset from() => docPt(74, 82);
  Offset to() => docPt(300, 82);
  Offset blank() => docPt(300, 400);
  note('page=${ctl.pageNumber} from=${from()} to=${to()} blank=${blank()} dpr=$dpr');

  await foreground(runnerWindows().first);
  await _realClick(blank(), dpr);
  await wait(const Duration(seconds: 1));
  note('0 after click on the page: ${focusInfo()}');
  await shot('0_page');

  // ---------- 1: Ctrl+F (ביקורת: מקש שבוודאי עובד) ----------
  note('1 sending Ctrl+F');
  await pressKey(0x46, ctrl: true);
  await wait(const Duration(seconds: 2));
  note('1 RESULT ctrl_f ${focusInfo()}');
  await shot('1_after_ctrl_f');
  await pressKey(0x1B);
  await wait(const Duration(seconds: 1));
  await _realClick(blank(), dpr);
  await wait(const Duration(seconds: 1));
  note('1 after Esc + click: ${focusInfo()}');

  // ---------- 2: בחירה בגרירה אמיתית ----------
  Future<bool> select(String label) async {
    if (ctl.pageNumber != _target) {
      note('$label page=${ctl.pageNumber}, back to $_target');
      t.jumpToPage(_target);
      await wait(const Duration(seconds: 3));
    }
    if (!ctl.textSelectionDelegate.hasSelectedText) {
      await _realDrag(from(), to(), dpr);
    }
    final has = ctl.textSelectionDelegate.hasSelectedText;
    final sel = has ? await ctl.textSelectionDelegate.getSelectedText() : '';
    note('$label selection has=$has text="${plain(sel)}" ${focusInfo()}');
    return has;
  }

  await select('2');
  await shot('2_selection');

  // ---------- 3: Ctrl+C בדרך הישנה (keybd_event, קוד סריקה 0) ----------
  await Clipboard.setData(const ClipboardData(text: 'empty'));
  note('3 sending Ctrl+C with keybd_event scan=0 (the old harness)');
  await tapKey(0x43, ctrl: true);
  await wait(const Duration(seconds: 1));
  var clip = await Clipboard.getData(Clipboard.kTextPlain);
  note(
    '3 RESULT ctrl_c_scan0 clipboard="${plain(clip?.text ?? '')}" '
    'has=${ctl.textSelectionDelegate.hasSelectedText}',
  );

  // ---------- 4: Ctrl+C עם קוד סריקה (SendInput) ----------
  await select('4');
  await Clipboard.setData(const ClipboardData(text: 'empty'));
  note('4 sending Ctrl+C with SendInput + scan codes');
  await pressKey(0x43, ctrl: true);
  await wait(const Duration(seconds: 1));
  clip = await Clipboard.getData(Clipboard.kTextPlain);
  note(
    '4 RESULT ctrl_c clipboard="${plain(clip?.text ?? '')}" '
    'has=${ctl.textSelectionDelegate.hasSelectedText} ${focusInfo()}',
  );
  await shot('4_after_ctrl_c');

  // ---------- 5: שוב, בלי שום לחיצה בין הבחירה למקש ----------
  await _realClick(blank(), dpr);
  await wait(const Duration(seconds: 1));
  await select('5');
  await Clipboard.setData(const ClipboardData(text: 'empty'));
  await pressKey(0x43, ctrl: true);
  await wait(const Duration(seconds: 1));
  clip = await Clipboard.getData(Clipboard.kTextPlain);
  note('5 RESULT ctrl_c_again clipboard="${plain(clip?.text ?? '')}"');

  // ---------- 6: Ctrl+P אחרי בחירה ----------
  await select('6');
  final sw = Stopwatch()..start();
  note('6 sending Ctrl+P');
  await pressKey(0x50, ctrl: true);
  final opened = await waitUntil(
    () => find.byType(PrintingScreen).evaluate().isNotEmpty,
    timeout: const Duration(seconds: 30),
    throwOnTimeout: false,
  );
  note(
    '6 RESULT ctrl_p printing_screen=$opened after ${sw.elapsedMilliseconds} ms',
  );
  await wait(const Duration(seconds: 4));
  await shot('6_after_ctrl_p');
  if (opened) {
    final cancel = find.text('ביטול');
    if (cancel.evaluate().isNotEmpty) await tapFinder(cancel.last);
    final closed = await waitUntil(
      () => find.byType(PrintingScreen).evaluate().isEmpty,
      timeout: const Duration(seconds: 20),
      throwOnTimeout: false,
    );
    await wait(const Duration(seconds: 3));
    note(
      '6 after cancel closed=$closed ready=${ctl.isReady} '
      'page=${ctl.isReady ? ctl.pageNumber : null}',
    );
    await shot('6_after_cancel');
  }
  note('RESULT errors="${errorsSince(err0).trim()}"');
  finish('ok');
});
