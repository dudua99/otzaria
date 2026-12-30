// QA זמני (wincontrast30, לא ל-PR): חלון שני אמיתי (חלון Dart באותו מנוע)
// ומעבר ערכת ניגודיות. נבנה כמו test_driver/multiview_smoke.dart.
import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_driver/driver_extension.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/core/windowing/multiview/multiview_flag.dart';
import 'package:otzaria/core/windowing/multiview/view_window_opener.dart';
import 'package:otzaria/core/windowing/window_opener.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:path/path.dart' as p;

const _out = String.fromEnvironment('WINC_OUT');
const _label = String.fromEnvironment('WINC_LABEL', defaultValue: 'x');

final _user32 = DynamicLibrary.open('user32.dll');
final _spi = _user32
    .lookupFunction<
      Int32 Function(Uint32, Uint32, Pointer<Void>, Uint32),
      int Function(int, int, Pointer<Void>, int)
    >('SystemParametersInfoW');
final _setSysColors = _user32
    .lookupFunction<
      Int32 Function(Int32, Pointer<Int32>, Pointer<Uint32>),
      int Function(int, Pointer<Int32>, Pointer<Uint32>)
    >('SetSysColors');

int _setHc(bool on, String scheme) => using((a) {
  final ptr = a<Uint8>(16);
  final s = scheme.toNativeUtf16(allocator: a);
  ptr.cast<Uint32>()[0] = 16;
  ptr.cast<Uint32>()[1] = on ? 1 : 0;
  ptr.cast<IntPtr>()[1] = s.address;
  return _spi(0x0043, 16, ptr.cast(), 3);
});

int _setYellowOnBlack() => using((a) {
  const values = {
    5: 0x00000000, 8: 0x0000FFFF, 26: 0x00FFFF00, 17: 0x0000C000,
    13: 0x0000FFFF, 14: 0x00000000, 15: 0x00000000, 18: 0x0000FFFF,
  };
  final ids = a<Int32>(values.length);
  final cols = a<Uint32>(values.length);
  var i = 0;
  values.forEach((k, v) {
    ids[i] = k;
    cols[i] = v;
    i++;
  });
  return _setSysColors(values.length, ids, cols);
});

final _log = <String>[];
void _w(String s) {
  _log.add(s);
  // ignore: avoid_print
  print('WINC-MV $s');
}

void main() {
  if (!AppPaths.isPortable) {
    enableFlutterDriverExtension(
      handler: (_) async => jsonEncode({'error': 'portable.marker missing'}),
    );
    return;
  }
  final data = Directory(
    p.join(p.dirname(Platform.resolvedExecutable), 'otzaria_data'),
  );
  if (data.existsSync()) data.deleteSync(recursive: true);
  _setHc(false, '');
  enableFlutterDriverExtension(handler: _handle, enableTextEntryEmulation: false);
  app.main(const []);
}

Future<void> _until(bool Function() done, String what) async {
  final deadline = DateTime.now().add(const Duration(seconds: 60));
  while (!done()) {
    if (DateTime.now().isAfter(deadline)) {
      throw TimeoutException('timed out waiting for $what');
    }
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
}

String _hex(Color c) => c.toARGB32().toRadixString(16).padLeft(8, '0');

String _colorsOf(AppWindowKeys? keys) {
  final ctx = keys?.navigator.currentContext;
  if (ctx == null || !ctx.mounted) return 'no-context';
  final cs = Theme.of(ctx).colorScheme;
  return 'surface=${_hex(cs.surface)} onSurface=${_hex(cs.onSurface)} primary=${_hex(cs.primary)}';
}

Future<void> _pause(int ms) async {
  final end = DateTime.now().add(Duration(milliseconds: ms));
  while (DateTime.now().isBefore(end)) {
    WidgetsBinding.instance.scheduleFrame();
    await WidgetsBinding.instance.endOfFrame;
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
}

Future<void> _shot(int viewId, String name) async {
  try {
    final view = WidgetsBinding.instance.renderViews.firstWhere(
      (v) => v.flutterView.viewId == viewId,
    );
    // ignore: invalid_use_of_protected_member
    final layer = view.layer! as OffsetLayer;
    final image = await layer.toImage(
      Offset.zero & view.size,
      pixelRatio: view.flutterView.devicePixelRatio,
    );
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    await File(p.join(_out, 'mv-$_label-$name.png'))
        .writeAsBytes(bytes!.buffer.asUint8List(), flush: true);
    _w('shot $name ${image.width}x${image.height}');
  } catch (e) {
    _w('shot $name failed $e');
  }
}

Future<String> _handle(String? message) async {
  try {
    Directory(_out).createSync(recursive: true);
    TabsBloc? mainTabs() {
      final c = AppWindowKeys.byId(AppWindowId.primary)?.navigator.currentContext;
      return c != null && c.mounted ? c.read<TabsBloc>() : null;
    }

    await _until(() => mainTabs() != null, 'main window');
    _w('multiview=${MultiViewMode.enabled}');
    final ok = await WindowOpener.current.openEmptyWindow();
    final registry = ViewWindowOpener.instance.registry;
    await _until(
      () => registry.windows.any(
        (w) => w.keys.navigator.currentContext != null,
      ),
      'second window',
    );
    final second = registry.windows.first;
    final mainKeys = AppWindowKeys.byId(AppWindowId.primary);
    await _pause(2000);
    void both(String state) => _w(
      '$state main{${_colorsOf(mainKeys)}} second{${_colorsOf(second.keys)}}',
    );
    _w('opened=$ok windows=${registry.windows.length}');
    both('off');
    await _shot(second.handle.view.viewId, 'second-off');
    _setHc(true, 'High Contrast #2');
    await _pause(4000);
    both('nightsky');
    await _shot(second.handle.view.viewId, 'second-nightsky');
    _setYellowOnBlack();
    await _pause(3000);
    both('yellow');
    await _shot(second.handle.view.viewId, 'second-yellow');
    _setHc(false, '');
    await _pause(3000);
    both('off-again');
    await _shot(second.handle.view.viewId, 'second-offagain');
    File(p.join(_out, 'mv-log-$_label.txt')).writeAsStringSync(_log.join('\n'));
    return jsonEncode({'log': _log});
  } catch (e, st) {
    _w('error $e $st');
    File(p.join(_out, 'mv-log-$_label.txt')).writeAsStringSync(_log.join('\n'));
    return jsonEncode({'error': '$e', 'log': _log});
  }
}
