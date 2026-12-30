import 'dart:ffi';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/theme/app_motion.dart';
import 'package:otzaria/theme/system_motion.dart';

// winmotion30 probe (not for the PR): real runner, real Win32 settings.
typedef _SpiNative = Int32 Function(Uint32, Uint32, Pointer<Void>, Uint32);
typedef _SpiDart = int Function(int, int, Pointer<Void>, int);

const _spiSetClientAreaAnimation = 0x1043;
const _spiSetMessageDuration = 0x2017;
const _spifSendChange = 0x2;

// ignore: avoid_print
void _log(String m) => print(m);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final spi = DynamicLibrary.open('user32.dll')
      .lookupFunction<_SpiNative, _SpiDart>('SystemParametersInfoW');
  void set(int action, int value) => _log(
    'PROBE set 0x${action.toRadixString(16)}=$value -> '
    '${spi(action, 0, Pointer<Void>.fromAddress(value), _spifSendChange)}',
  );
  const raw = MethodChannel('otzaria/system_motion');
  Future<void> live(String what) async => _log(
    'PROBE   live read after $what: ${await raw.invokeMethod<Object?>('read')}',
  );
  Future<void> setExternal(int action, int value) async {
    final r = await Process.run('powershell', [
      '-NoProfile',
      '-Command',
      "Add-Type -Name S -Namespace W -MemberDefinition '[DllImport(''user32.dll'')] "
          "public static extern bool SystemParametersInfo(uint a, uint b, IntPtr c, uint d);'; "
          '[W.S]::SystemParametersInfo($action, 0, [IntPtr]$value, 3)',
    ]);
    _log(
      'PROBE external set 0x${action.toRadixString(16)}=$value -> ${r.stdout}'
          .trim(),
    );
  }

  Future<bool> waitFor(bool Function() done) async {
    final clock = Stopwatch()..start();
    while (!done()) {
      if (clock.elapsed > const Duration(seconds: 5)) return false;
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    _log('PROBE   arrived after ${clock.elapsedMilliseconds} ms');
    return true;
  }

  testWidgets('winmotion30 probe', (tester) async {
    expect(Platform.isWindows, isTrue);
    final clock = Stopwatch()..start();
    await SystemMotion.init();
    _log(
      'PROBE init ${clock.elapsedMicroseconds} us: off=${SystemMotion.animationsOff.value} '
      'reducedByPlatform=${AppMotion.reducedByPlatform} '
      'snack3s=${SystemMotion.messageDuration(const Duration(seconds: 3))}',
    );
    final reads = <bool>[];
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => SystemMotionScope(child: child!),
        home: Builder(
          builder: (context) {
            reads.add(MediaQuery.disableAnimationsOf(context));
            return const SizedBox();
          },
        ),
      ),
    );
    _log('PROBE MediaQuery.disableAnimations=${reads.last}');

    set(_spiSetClientAreaAnimation, 0);
    final off = await waitFor(() => SystemMotion.animationsOff.value);
    await tester.pump();
    _log(
      'PROBE animations OFF: arrived=$off reducedByPlatform=${AppMotion.reducedByPlatform} '
      'MediaQuery.disableAnimations=${reads.last}',
    );

    await live('anim off');
    await setExternal(_spiSetMessageDuration, 15);
    await waitFor(
      () =>
          SystemMotion.messageDuration(const Duration(seconds: 3)) !=
          const Duration(seconds: 3),
    );
    _log(
      'PROBE message 15s: snack3s=${SystemMotion.messageDuration(const Duration(seconds: 3))}',
    );

    final offOk = off && AppMotion.reducedByPlatform && reads.last;
    await live('message 15');
    await setExternal(_spiSetClientAreaAnimation, 1);
    final on = await waitFor(() => !SystemMotion.animationsOff.value);
    await tester.pump();
    _log(
      'PROBE animations ON: arrived=$on reducedByPlatform=${AppMotion.reducedByPlatform} '
      'MediaQuery.disableAnimations=${reads.last}',
    );
    final onOk = on && !AppMotion.reducedByPlatform && !reads.last;
    await live('anim on');
    set(_spiSetMessageDuration, 5);
    await waitFor(
      () =>
          SystemMotion.messageDuration(const Duration(seconds: 3)) ==
          const Duration(seconds: 3),
    );
    _log(
      'PROBE message 5s: snack3s=${SystemMotion.messageDuration(const Duration(seconds: 3))}',
    );
    _log('PROBE VERDICT offOk=$offOk onOk=$onOk');
    expect(offOk && onOk, isTrue);
  });
}
