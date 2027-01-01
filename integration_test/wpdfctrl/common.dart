// זמני (pdfctrlc0101, לא ל-PR): עזרים משותפים ל-harness שרץ בתוך האפליקציה האמיתית
// ב-Windows (flutter build windows --debug -t ...). בלי WidgetTester: ה-binding
// האמיתי, כך שחלון שני, מקלדת ו-IME אמיתיים עובדים.
import 'dart:async';
import 'dart:ffi' hide Size;
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart' show find, Finder;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';
import 'package:otzaria/main.dart' as app;

const outDir = String.fromEnvironment('OUT_DIR');
const shotScript = String.fromEnvironment('SHOT_PS1');
const phase = String.fromEnvironment('PHASE', defaultValue: 'dev');

void note(String s) {
  // ignore: avoid_print
  print('[W] $s');
  File('$outDir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> wait(Duration d) => Future<void>.delayed(d);

Future<bool> waitUntil(
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (true) {
    try {
      if (ok()) return true;
    } catch (_) {}
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await wait(const Duration(milliseconds: 100));
  }
}

int _pointer = 500;

/// לחיצה דרך מערכת המחוות האמיתית, בחלון של הרכיב.
Future<void> tapFinder(Finder f) async {
  final el = f.evaluate().last;
  final box = el.renderObject! as RenderBox;
  final center = box.localToGlobal(box.size.center(Offset.zero));
  final viewId = View.of(el).viewId;
  final p = _pointer++;
  GestureBinding.instance.handlePointerEvent(
    PointerDownEvent(
      pointer: p,
      position: center,
      viewId: viewId,
      kind: PointerDeviceKind.mouse,
      buttons: kPrimaryButton,
    ),
  );
  await wait(const Duration(milliseconds: 80));
  GestureBinding.instance.handlePointerEvent(
    PointerUpEvent(
      pointer: p,
      position: center,
      viewId: viewId,
      kind: PointerDeviceKind.mouse,
    ),
  );
}

String plain(String s) =>
    s.replaceAll(RegExp(r'[\s\u00a0\u200f\u200e]+'), ' ').trim();

List<String> texts([Finder? within]) {
  final out = <String>[];
  final f = within == null
      ? find.byType(RichText)
      : find.descendant(of: within, matching: find.byType(RichText));
  for (final e in f.evaluate()) {
    final r = e.renderObject;
    if (r is RenderParagraph && r.attached) {
      final t = plain(r.text.toPlainText());
      if (t.isNotEmpty && !out.contains(t)) out.add(t);
    }
  }
  return out;
}

List<String> snackTexts() => [
  for (final s in find.byType(SnackBar).evaluate())
    ...texts(find.byWidget(s.widget)),
];

String errorsPath() =>
    '${Platform.environment['APPDATA']}\\otzaria\\logs\\errors.txt';

int errorsLen() {
  final f = File(errorsPath());
  return f.existsSync() ? f.lengthSync() : 0;
}

String errorsSince(int pos) {
  final f = File(errorsPath());
  if (!f.existsSync()) return '';
  final b = f.readAsBytesSync();
  if (b.length <= pos) return '';
  return String.fromCharCodes(b.sublist(pos));
}

/// צילום מיד (הודעה של 3 שניות עוד על המסך).
Future<void> quickShot(String name) async {
  WidgetsBinding.instance.scheduleForcedFrame();
  await wait(const Duration(milliseconds: 100));
  final r = await Process.run('powershell', [
    '-NoProfile',
    '-ExecutionPolicy',
    'Bypass',
    '-File',
    shotScript,
    '$outDir\\$name.png',
  ]);
  note('quickShot $name: ${'${r.stdout}${r.stderr}'.trim()}');
}

Future<void> shot(String name) async {
  for (var i = 0; i < 6; i++) {
    WidgetsBinding.instance.scheduleForcedFrame();
    await wait(const Duration(milliseconds: 250));
  }
  final r = await Process.run('powershell', [
    '-NoProfile',
    '-ExecutionPolicy',
    'Bypass',
    '-File',
    shotScript,
    '$outDir\\$name.png',
  ]);
  note('shot $name: ${'${r.stdout}${r.stderr}'.trim()}');
}

// ---------- Win32: חלון קדמי, מקשים, הקלדת Unicode אמיתית ----------
final _u = DynamicLibrary.open('user32.dll');
final _findWindowEx = _u
    .lookupFunction<
      IntPtr Function(IntPtr, IntPtr, Pointer<Utf16>, Pointer<Utf16>),
      int Function(int, int, Pointer<Utf16>, Pointer<Utf16>)
    >('FindWindowExW');
final _setForeground = _u
    .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
      'SetForegroundWindow',
    );
final _key = _u
    .lookupFunction<
      Void Function(Uint8, Uint8, Uint32, IntPtr),
      void Function(int, int, int, int)
    >('keybd_event');
final _sendInput = _u
    .lookupFunction<
      Uint32 Function(Uint32, Pointer<Uint8>, Int32),
      int Function(int, Pointer<Uint8>, int)
    >('SendInput');

/// כל חלונות ה-runner של התהליך (הראשי ראשון לפי סדר ה-Z אינו מובטח).
List<int> runnerWindows() {
  final cls = 'FLUTTER_RUNNER_WIN32_WINDOW'.toNativeUtf16();
  final out = <int>[];
  try {
    var h = 0;
    while (true) {
      h = _findWindowEx(0, h, cls, nullptr);
      if (h == 0) break;
      out.add(h);
    }
  } finally {
    calloc.free(cls);
  }
  return out;
}

Future<void> foreground(int hwnd) async {
  _key(0x12, 0, 0, 0);
  _setForeground(hwnd);
  _key(0x12, 0, 2, 0);
  await wait(const Duration(milliseconds: 400));
}

Future<void> tapKey(int vk, {bool ctrl = false, bool shift = false}) async {
  if (ctrl) _key(0x11, 0, 0, 0);
  if (shift) _key(0x10, 0, 0, 0);
  _key(vk, 0, 0, 0);
  _key(vk, 0, 2, 0);
  if (shift) _key(0x10, 0, 2, 0);
  if (ctrl) _key(0x11, 0, 2, 0);
  await wait(const Duration(milliseconds: 250));
}

/// הקלדה אמיתית: SendInput עם KEYEVENTF_UNICODE, תו אחר תו (WM_CHAR).
Future<void> typeUnicode(String s) async {
  final p = calloc<Uint8>(80);
  try {
    for (final cu in s.codeUnits) {
      for (var k = 0; k < 80; k++) {
        p[k] = 0;
      }
      for (var k = 0; k < 2; k++) {
        final base = p + k * 40;
        base.cast<Uint32>().value = 1; // INPUT_KEYBOARD
        (base + 10).cast<Uint16>().value = cu; // wScan
        (base + 12).cast<Uint32>().value = k == 0 ? 4 : 6; // UNICODE|KEYUP
      }
      _sendInput(2, p, 40);
      await wait(const Duration(milliseconds: 40));
    }
  } finally {
    calloc.free(p);
  }
}

/// מפעיל את האפליקציה ומחכה ל-App; מחזיר את ה-context שלו.
Future<BuildContext> startApp() async {
  app.main(const <String>[]);
  await waitUntil(() => find.byType(App).evaluate().isNotEmpty);
  final prevOnError = FlutterError.onError;
  FlutterError.onError = (d) {
    note('FLUTTER ERROR ${d.exceptionAsString()}');
    prevOnError?.call(d);
  };
  WidgetsApp.debugAllowBannerOverride = false;
  note('phase=$phase windows=${runnerWindows().length}');
  return find.byType(App).evaluate().first;
}

void finish(String status, [int code = 0]) {
  note('finished $status');
  File('$outDir/finished.txt').writeAsStringSync(status);
  exit(code);
}

void runGuarded(Future<void> Function() body) {
  unawaited(
    body().catchError((Object e, StackTrace st) {
      note('EXCEPTION $e\n$st');
      finish('fail', 9);
    }),
  );
}

/// מצב התחלה אחיד: בלי סיור, ממשק עברי, בלי אינדוקס אוטומטי, ערכה בהירה.
Future<void> prepare(BuildContext ctx) async {
  await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
  await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
  await Settings.setValue<String>(
    SettingsRepository.keySettingsLanguage,
    'he',
  );
  final settings = ctx.read<SettingsBloc>();
  await wait(const Duration(seconds: 8));
  final skip = find.text('דלג — אגלה לבד');
  if (skip.evaluate().isNotEmpty) {
    await tapFinder(skip.first);
    await wait(const Duration(seconds: 2));
  }
  settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
  settings.add(const UpdateSettingsLanguageCode('he'));
  settings.add(const UpdateThemeMode(ThemeMode.light));
  await windowManager.setSize(const Size(1000, 720));
  await windowManager.setPosition(Offset.zero);
  await wait(const Duration(seconds: 3));
  note(
    'prepared: dialogs=${find.byType(Dialog).evaluate().length} '
    'texts=${texts().take(40).toList()}',
  );
}

final _mapVk = _u
    .lookupFunction<Uint32 Function(Uint32, Uint32), int Function(int, int)>(
      'MapVirtualKeyW',
    );

void _oneKey(int vk, bool up) {
  final p = calloc<Uint8>(40);
  try {
    p.cast<Uint32>().value = 1; // INPUT_KEYBOARD
    (p + 8).cast<Uint16>().value = vk;
    (p + 10).cast<Uint16>().value = _mapVk(vk, 0); // MAPVK_VK_TO_VSC
    (p + 12).cast<Uint32>().value = up ? 2 : 0; // KEYEVENTF_KEYUP
    final n = _sendInput(1, p, 40);
    if (n != 1) note('SendInput vk=$vk up=$up returned $n');
  } finally {
    calloc.free(p);
  }
}

/// מקש אמיתי דרך SendInput עם קוד הסריקה (MapVirtualKeyW), כמו מקלדת.
Future<void> pressKey(int vk, {bool ctrl = false}) async {
  const gap = Duration(milliseconds: 40);
  if (ctrl) {
    _oneKey(0x11, false);
    await wait(gap);
  }
  _oneKey(vk, false);
  await wait(gap);
  _oneKey(vk, true);
  await wait(gap);
  if (ctrl) _oneKey(0x11, true);
  await wait(const Duration(milliseconds: 400));
}

/// כל אירוע מקלדת ש-Flutter קיבל, ללוג.
void logKeys() {
  HardwareKeyboard.instance.addHandler((e) {
    note(
      'KEY ${e.runtimeType} logical=${e.logicalKey.debugName} '
      'physical=${e.physicalKey.debugName} '
      'ctrl=${HardwareKeyboard.instance.isControlPressed}',
    );
    return false;
  });
}

String focusInfo() {
  final f = FocusManager.instance.primaryFocus;
  final chain = <String>[];
  var n = f;
  while (n != null && chain.length < 6) {
    chain.add(n.debugLabel ?? n.runtimeType.toString());
    n = n.parent;
  }
  final ctx = f?.context;
  final editable =
      ctx != null &&
      (ctx.widget is EditableText ||
          ctx.findAncestorWidgetOfExactType<EditableText>() != null);
  return 'focus=${chain.join(' < ')} editable=$editable';
}
