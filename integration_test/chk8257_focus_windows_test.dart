// זמני (chk8257, לא ל-PR): המקלדת אחרי הסתרת WebView במצב composition.
// #8257 / #8179: אחרי טאב תוסף הקיצורים לא מגיעים עד לחיצה.
// Otzaria/flutter_inappwebview#92 מחזיר את הפוקוס ל-FLUTTERVIEW ב-pause.
import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

final _u = DynamicLibrary.open('user32.dll');
final _findWindow = _u
    .lookupFunction<
      IntPtr Function(Pointer<Utf16>, Pointer<Utf16>),
      int Function(Pointer<Utf16>, Pointer<Utf16>)
    >('FindWindowW');
final _findWindowEx = _u
    .lookupFunction<
      IntPtr Function(IntPtr, IntPtr, Pointer<Utf16>, Pointer<Utf16>),
      int Function(int, int, Pointer<Utf16>, Pointer<Utf16>)
    >('FindWindowExW');
final _threadOf = _u
    .lookupFunction<
      Uint32 Function(IntPtr, Pointer<Uint32>),
      int Function(int, Pointer<Uint32>)
    >('GetWindowThreadProcessId');
final _guiInfo = _u
    .lookupFunction<
      Int32 Function(Uint32, Pointer<Uint8>),
      int Function(int, Pointer<Uint8>)
    >('GetGUIThreadInfo');
final _className = _u
    .lookupFunction<
      Int32 Function(IntPtr, Pointer<Utf16>, Int32),
      int Function(int, Pointer<Utf16>, int)
    >('GetClassNameW');
final _isVisible = _u.lookupFunction<Int32 Function(IntPtr), int Function(int)>(
  'IsWindowVisible',
);
final _parent = _u.lookupFunction<IntPtr Function(IntPtr), int Function(int)>(
  'GetParent',
);
final _foreground = _u.lookupFunction<IntPtr Function(), int Function()>(
  'GetForegroundWindow',
);
final _setForeground = _u
    .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
      'SetForegroundWindow',
    );
final _showWindow = _u
    .lookupFunction<Int32 Function(IntPtr, Int32), int Function(int, int)>(
      'ShowWindow',
    );
final _setPos = _u
    .lookupFunction<
      Int32 Function(IntPtr, IntPtr, Int32, Int32, Int32, Int32, Uint32),
      int Function(int, int, int, int, int, int, int)
    >('SetWindowPos');
final _windowRect = _u
    .lookupFunction<
      Int32 Function(IntPtr, Pointer<Int32>),
      int Function(int, Pointer<Int32>)
    >('GetWindowRect');
final _setCursor = _u
    .lookupFunction<Int32 Function(Int32, Int32), int Function(int, int)>(
      'SetCursorPos',
    );
final _mouse = _u
    .lookupFunction<
      Void Function(Uint32, Int32, Int32, Uint32, IntPtr),
      void Function(int, int, int, int, int)
    >('mouse_event');
final _key = _u
    .lookupFunction<
      Void Function(Uint8, Uint8, Uint32, IntPtr),
      void Function(int, int, int, int)
    >('keybd_event');

int _find(String cls, {int parent = 0}) {
  final c = cls.toNativeUtf16();
  try {
    return parent == 0
        ? _findWindow(c, nullptr)
        : _findWindowEx(parent, 0, c, nullptr);
  } finally {
    calloc.free(c);
  }
}

String _cls(int h) {
  if (h == 0) return '-';
  final b = calloc<Uint16>(256).cast<Utf16>();
  try {
    _className(h, b, 256);
    return b.toDartString();
  } finally {
    calloc.free(b);
  }
}

/// hwndFocus של ה-thread של החלון (GetFocus נכון רק ל-thread הקורא).
int _focusOf(int window) {
  final tid = _threadOf(window, nullptr);
  final info = calloc<Uint8>(72);
  try {
    info.cast<Uint32>().value = 72;
    if (_guiInfo(tid, info) == 0) return -1;
    return Pointer<IntPtr>.fromAddress(info.address + 16).value;
  } finally {
    calloc.free(info);
  }
}

void _tapKey(int vk, {bool ctrl = false}) {
  if (ctrl) _key(0x11, 0, 0, 0);
  _key(vk, 0, 0, 0);
  _key(vk, 0, 2, 0);
  if (ctrl) _key(0x11, 0, 2, 0);
}

const _html = '''<!doctype html><html><body style="margin:0;background:#cde">
<input id="t" style="width:90%;height:60px;font-size:30px" autofocus>
</body></html>''';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('P8257 focus after hiding a composition-mode WebView', (
    tester,
  ) async {
    if (!Platform.isWindows) return;
    final loaded = Completer<InAppWebViewController>();
    final keys = <String>[];
    bool onKey(KeyEvent e) {
      if (e is KeyDownEvent) keys.add(e.logicalKey.keyLabel);
      return false;
    }

    HardwareKeyboard.instance.addHandler(onKey);
    addTearDown(() => HardwareKeyboard.instance.removeHandler(onKey));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              key: const ValueKey('web'),
              width: 600,
              height: 300,
              child: InAppWebView(
                initialData: InAppWebViewInitialData(data: _html),
                onLoadStop: (c, _) {
                  if (!loaded.isCompleted) loaded.complete(c);
                },
              ),
            ),
          ),
        ),
      ),
    );
    final controller = await loaded.future.timeout(const Duration(minutes: 2));
    await Future<void>.delayed(const Duration(seconds: 2));

    final runner = _find('FLUTTER_RUNNER_WIN32_WINDOW');
    final view = _find('FLUTTERVIEW', parent: runner);
    // ה-runner נוצר מוסתר, והאפליקציה האמיתית מציגה אותו מ-Dart.
    _showWindow(runner, 5);
    _setPos(runner, 0, 40, 40, 1100, 800, 0x0040);
    await Future<void>.delayed(const Duration(seconds: 2));
    await tester.pump();
    _key(0x12, 0, 0, 0);
    _setForeground(runner);
    _key(0x12, 0, 2, 0);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    void log(String step) {
      final f = _focusOf(runner);
      final p = f > 0 ? _parent(f) : 0;
      // ignore: avoid_print
      print(
        'P8257 $step: focus=${_cls(f)} visible=${f > 0 ? _isVisible(f) : -1} '
        'parent=${_cls(p)} parentVisible=${p > 0 ? _isVisible(p) : -1} '
        'isFlutterView=${f == view} foregroundOurs=${_foreground() == runner} '
        'keys=$keys',
      );
    }

    log('start runner=${runner != 0} view=${view != 0}');

    // לחיצה אמיתית בתוך הדף: הפוקוס עובר ל-WebView.
    final rect = calloc<Int32>(4);
    _windowRect(view, rect);
    final dpr = tester.view.devicePixelRatio;
    final center = tester.getCenter(find.byKey(const ValueKey('web')));
    final x = rect[0] + (center.dx * dpr).round();
    final y = rect[1] + ((center.dy - 120) * dpr).round();
    // ignore: avoid_print
    print(
      'P8257 view rect ${rect[0]},${rect[1]}-${rect[2]},${rect[3]} click $x,$y dpr=$dpr',
    );
    calloc.free(rect);
    _setCursor(x, y);
    _mouse(0x0002, 0, 0, 0, 0);
    _mouse(0x0004, 0, 0, 0, 0);
    await Future<void>.delayed(const Duration(seconds: 1));
    _tapKey(0x41); // A
    await Future<void>.delayed(const Duration(milliseconds: 700));
    final typed = await controller.evaluateJavascript(
      source: 'document.getElementById("t").value',
    );
    log('after click in page, typed="$typed"');

    // מה ש-PluginWebViewRuntime עושה לטאב תוסף שעוזבים (nativePause).
    keys.clear();
    await controller.pause();
    for (final ms in [100, 600, 1500]) {
      await Future<void>.delayed(Duration(milliseconds: ms));
      log('after pause +${ms}ms');
    }
    _tapKey(0x77); // F8
    await Future<void>.delayed(const Duration(milliseconds: 700));
    log('after F8');
    _tapKey(0x4B, ctrl: true); // Ctrl+K (#8179)
    await Future<void>.delayed(const Duration(milliseconds: 700));
    log('after Ctrl+K');
    // ignore: avoid_print
    print(
      'P8257 RESULT keysReachedFlutter=${keys.isNotEmpty} '
      'focusOnFlutterView=${_focusOf(runner) == view}',
    );
    await controller.resume();
  });
}
