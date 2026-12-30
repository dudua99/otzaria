// מדידה זמנית (fs0x0, לא ל-PR): מסך מלא ואז מזעור ב-Windows האמיתי.
// האם ה-view של Flutter מקבל 0×0, כמה פעמים העץ נבנה, וכמה פעמים הצפיפות
// התהפכה (= theme.changed לתוספים, AppDensityListener).
// הרצה: flutter test integration_test/fs0x0_probe_windows_test.dart -d windows
import 'dart:ffi' hide Size;
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:window_manager/window_manager.dart';

final _user32 = DynamicLibrary.open('user32.dll');
final _findWindow = _user32
    .lookupFunction<
      IntPtr Function(Pointer<Utf16>, Pointer<Utf16>),
      int Function(Pointer<Utf16>, Pointer<Utf16>)
    >('FindWindowW');
final _showWindow = _user32
    .lookupFunction<Int32 Function(IntPtr, Int32), int Function(int, int)>(
      'ShowWindow',
    );
final _postMessage = _user32
    .lookupFunction<
      Int32 Function(IntPtr, Uint32, IntPtr, IntPtr),
      int Function(int, int, int, int)
    >('PostMessageW');
final _isIconic = _user32
    .lookupFunction<Int32 Function(IntPtr), int Function(int)>('IsIconic');
final _keybd = _user32
    .lookupFunction<
      Void Function(Uint8, Uint8, Uint32, IntPtr),
      void Function(int, int, int, int)
    >('keybd_event');
final _setForeground = _user32
    .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
      'SetForegroundWindow',
    );

final _findWindowEx = _user32
    .lookupFunction<
      IntPtr Function(IntPtr, IntPtr, Pointer<Utf16>, Pointer<Utf16>),
      int Function(int, int, Pointer<Utf16>, Pointer<Utf16>)
    >('FindWindowExW');
final _getClientRect = _user32
    .lookupFunction<
      Int32 Function(IntPtr, Pointer<Int32>),
      int Function(int, Pointer<Int32>)
    >('GetClientRect');

String _client(int hwnd) => using((arena) {
  final r = arena<Int32>(4);
  _getClientRect(hwnd, r);
  return '${r[2] - r[0]}x${r[3] - r[1]}';
});

const _swMinimize = 6;
const _swRestore = 9;
const _wmSysCommand = 0x0112;
const _scMinimize = 0xF020;
const _scRestore = 0xF120;

int _hwnd() => using((arena) {
  final cls = 'FLUTTER_RUNNER_WIN32_WINDOW'.toNativeUtf16(allocator: arena);
  return _findWindow(cls, nullptr);
});

// ignore: avoid_print
void _log(String line) => print('FS0X0 $line');

class _Observer with WidgetsBindingObserver {
  final sizes = <String>[];
  final lifecycle = <String>[];

  String _now() {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    return '${view.physicalSize.width.toInt()}x${view.physicalSize.height.toInt()}';
  }

  @override
  void didChangeMetrics() {
    final now = _now();
    if (sizes.isEmpty || sizes.last != now) sizes.add(now);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) =>
      lifecycle.add(state.name);
}

class _Counters {
  int builder = 0; // SmallWindowBuilder.builder (= ערכת הנושא / MaterialApp)
  int density = 0; // AppDensityListener.onChanged (= theme.changed לתוספים)
  int sizeBuilds = 0; // ווידג'ט שתלוי ב-MediaQuery.sizeOf
  int init = 0; // initState של 200 ילדים
  int dispose = 0;
  final seen = <String>[]; // הגדלים שהתוכן נבנה בהם

  String snapshot() =>
      'builder=$builder densityEvents=$density sizeBuilds=$sizeBuilds '
      'init=$init dispose=$dispose seen=${seen.join(',')}';
}

final _c = _Counters();

class _Leaf extends StatefulWidget {
  const _Leaf();
  @override
  State<_Leaf> createState() => _LeafState();
}

class _LeafState extends State<_Leaf> {
  @override
  void initState() {
    super.initState();
    _c.init++;
  }

  @override
  void dispose() {
    _c.dispose++;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox(width: 4, height: 4);
}

class _Content extends StatelessWidget {
  const _Content();
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    _c.sizeBuilds++;
    final label = '${size.width.toInt()}x${size.height.toInt()}';
    if (_c.seen.isEmpty || _c.seen.last != label) _c.seen.add(label);
    final compact = AppDensity.of(context).isCompact;
    // כמו main_window_screen: פריסה אחרת לחלון קטן, בלי מפתח יציב.
    final leaves = List.generate(200, (_) => const _Leaf());
    return compact
        ? Column(children: [Wrap(children: leaves)])
        : Row(
            children: [Expanded(child: Wrap(children: leaves))],
          );
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  Future<void> wait(int ms) => Future<void>.delayed(Duration(milliseconds: ms));

  testWidgets('fs0x0: full screen, then minimise', (tester) async {
    expect(Platform.isWindows, isTrue, reason: 'Run with -d windows.');
    await windowManager.ensureInitialized();
    final observer = _Observer();
    WidgetsBinding.instance.addObserver(observer);
    final cs = AppThemeData.createColorScheme(
      AppSeedColors.defaultLight,
      Brightness.light,
    );
    await tester.pumpWidget(
      SmallWindowBuilder(
        builder: (isSmall) {
          _c.builder++;
          return MaterialApp(
            theme: AppThemeData.light(cs, compactMenuMode: isSmall),
            home: AppDensityListener(
              onChanged: (_) => _c.density++,
              child: const _Content(),
            ),
          );
        },
      ),
    );
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.show();
    await windowManager.focus();
    await wait(1500);
    final hwnd = _hwnd();
    final child = _findWindowEx(hwnd, 0, nullptr, nullptr);
    _log('hwnd=$hwnd child=$child');

    void state(String label) {
      _log(
        '$label: view=${observer._now()} iconic=${_isIconic(hwnd)} '
        'topClient=${_client(hwnd)} childClient=${_client(child)} '
        'lifecycle=${SchedulerBinding.instance.lifecycleState?.name} '
        'framesEnabled=${SchedulerBinding.instance.framesEnabled} '
        '${_c.snapshot()} sizes=${observer.sizes.join(',')} '
        'lifecycleEvents=${observer.lifecycle.join(',')}',
      );
    }

    void reset() {
      observer.sizes
        ..clear()
        ..add(observer._now());
      observer.lifecycle.clear();
      _c
        ..builder = 0
        ..density = 0
        ..sizeBuilds = 0
        ..init = 0
        ..dispose = 0
        ..seen.clear();
    }

    Future<void> scenario(
      String name, {
      required bool fullScreen,
      required Future<void> Function() minimise,
      required Future<void> Function() restore,
    }) async {
      if (fullScreen) {
        // כמו fullscreen_helper.dart (F11).
        await windowManager.setTitleBarStyle(
          TitleBarStyle.hidden,
          windowButtonVisibility: false,
        );
        await windowManager.setFullScreen(true);
        await wait(1500);
      }
      _log('--- $name: isFullScreen=${await windowManager.isFullScreen()}');
      state('$name entry (counters since the previous reset)');
      reset();
      state('$name before');
      await minimise();
      await wait(3000);
      state('$name minimised');
      await restore();
      _setForeground(hwnd);
      await wait(3000);
      state('$name restored');
      _log(
        '$name after: isFullScreen=${await windowManager.isFullScreen()} '
        'isMinimized=${await windowManager.isMinimized()}',
      );
      if (fullScreen) {
        await windowManager.setFullScreen(false);
        await wait(1500);
      }
    }

    Future<void> showWindowMin() async => _showWindow(hwnd, _swMinimize);
    Future<void> showWindowRestore() async => _showWindow(hwnd, _swRestore);
    Future<void> sysMin() async =>
        _postMessage(hwnd, _wmSysCommand, _scMinimize, 0);
    Future<void> sysRestore() async =>
        _postMessage(hwnd, _wmSysCommand, _scRestore, 0);
    Future<void> winD() async {
      const lwin = 0x5B, d = 0x44, up = 0x2;
      _keybd(lwin, 0, 0, 0);
      _keybd(d, 0, 0, 0);
      _keybd(d, 0, up, 0);
      _keybd(lwin, 0, up, 0);
    }

    await scenario(
      'windowed ShowWindow(SW_MINIMIZE)',
      fullScreen: false,
      minimise: showWindowMin,
      restore: showWindowRestore,
    );
    await scenario(
      'fullscreen ShowWindow(SW_MINIMIZE)',
      fullScreen: true,
      minimise: showWindowMin,
      restore: showWindowRestore,
    );
    await scenario(
      'fullscreen WM_SYSCOMMAND SC_MINIMIZE (taskbar)',
      fullScreen: true,
      minimise: sysMin,
      restore: sysRestore,
    );
    await scenario(
      'fullscreen Win+D',
      fullScreen: true,
      minimise: winD,
      restore: showWindowRestore,
    );
    await scenario(
      'fullscreen windowManager.minimize()',
      fullScreen: true,
      minimise: windowManager.minimize,
      restore: windowManager.restore,
    );
    // Positive control: a really small window must change the metrics, flip
    // the density once and rebuild the theme (proves the counters work).
    _log('--- control setSize(600x500)');
    reset();
    await windowManager.setSize(const Size(600, 500));
    await wait(2000);
    state('control small');
    await windowManager.setSize(const Size(1280, 800));
    await wait(2000);
    state('control back');
    WidgetsBinding.instance.removeObserver(observer);
    _log('DONE');
  });
}
