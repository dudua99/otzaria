// מדידה זמנית (wincontrast30, לא ל-PR): האפליקציה האמיתית ב-Windows האמיתי,
// החלפת ערכת ניגודיות בזמן ריצה ב-SPI_SETHIGHCONTRAST.
import 'dart:ffi';
import 'dart:ui' as ui;

import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/theme/windows_contrast_theme.dart';

import 'package:otzaria/theme/app_theme_data.dart';

final _user32 = DynamicLibrary.open('user32.dll');
final _spi = _user32
    .lookupFunction<
      Int32 Function(Uint32, Uint32, Pointer<Void>, Uint32),
      int Function(int, int, Pointer<Void>, int)
    >('SystemParametersInfoW');

// ignore: avoid_print
void _log(String line) => print('WINC $line');

const _spiGetHighContrast = 0x0042;
const _spiSetHighContrast = 0x0043;

/// HIGHCONTRASTW: cbSize(4) dwFlags(4) [pad 0 on x64 -> 8] lpszDefaultScheme(8)
String _getHc() => using((a) {
  final p = a<Uint8>(16);
  p.cast<Uint32>()[0] = 16;
  final ok = _spi(_spiGetHighContrast, 16, p.cast(), 0);
  final flags = p.cast<Uint32>()[1];
  final scheme = Pointer<Utf16>.fromAddress(p.cast<IntPtr>()[1]);
  final name = scheme.address == 0 ? '' : scheme.toDartString();
  return 'ok=$ok on=${flags & 1} scheme="$name"';
});

int _setHc(bool on, String scheme) => using((a) {
  final p = a<Uint8>(16);
  final s = scheme.toNativeUtf16(allocator: a);
  p.cast<Uint32>()[0] = 16;
  p.cast<Uint32>()[1] = on ? 1 : 0;
  p.cast<IntPtr>()[1] = s.address;
  return _spi(_spiSetHighContrast, 16, p.cast(), 3);
});

String _hex(Color c) => c.toARGB32().toRadixString(16).padLeft(8, '0');

String _colors(WindowsSystemColors c) =>
    'window=${_hex(c.window)} text=${_hex(c.windowText)} '
    'hot=${_hex(c.hotlight)} gray=${_hex(c.grayText)} '
    'hl=${_hex(c.highlight)} hlText=${_hex(c.highlightText)} '
    'btn=${_hex(c.buttonFace)} btnText=${_hex(c.buttonText)}';

Future<String> _histogram(WidgetTester tester) async {
  final view = tester.binding.renderViews.first;
  final layer = view.debugLayer! as OffsetLayer;
  final size = view.size;
  final image = await layer.toImage(Offset.zero & size, pixelRatio: 0.5);
  final bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
  final counts = <int, int>{};
  final data = bytes.buffer.asUint8List();
  for (var i = 0; i + 3 < data.length; i += 4) {
    final key = (data[i] << 16) | (data[i + 1] << 8) | data[i + 2];
    counts[key] = (counts[key] ?? 0) + 1;
  }
  final total = data.length ~/ 4;
  final top = counts.entries.toList()..sort((a, b) => b.value - a.value);
  return top
      .take(4)
      .map(
        (e) =>
            '#${e.key.toRadixString(16).padLeft(6, '0')}:${(100 * e.value / total).toStringAsFixed(1)}%',
      )
      .join(' ');
}

Future<void> _waitFor(
  WidgetTester tester,
  bool Function() done,
  String what,
) async {
  final sw = Stopwatch()..start();
  while (!done() && sw.elapsed < const Duration(seconds: 20)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  _log('wait "$what" done=${done()} after ${sw.elapsedMilliseconds}ms');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('contrast themes live', (tester) async {
    _log('start ${_getHc()}');
    // כמו ב-lib/app.dart: ערכת האפליקציה, ערכת הניגודיות לפי הדגל, ובנייה
    // מחדש ב-revision.
    await tester.pumpWidget(
      ListenableBuilder(
        listenable: WindowsContrastTheme.revision,
        builder: (context, _) => MaterialApp(
          theme: AppThemeData.light(
            AppThemeData.createColorScheme(
              const Color(0xFF6750A4),
              Brightness.light,
            ),
            compactMenuMode: false,
          ),
          highContrastTheme: WindowsContrastTheme.themeFor(
            context,
            compactMenuMode: false,
          ),
          highContrastDarkTheme: WindowsContrastTheme.themeFor(
            context,
            compactMenuMode: false,
          ),
          home: Builder(
            builder: (context) => ColoredBox(
              color: Theme.of(context).colorScheme.surface,
              child: Center(
                child: Text(
                  'אוצריא ' * 40,
                  style: TextStyle(
                    fontSize: 40,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    ThemeData theme() =>
        Theme.of(tester.element(find.byType(Navigator).first));
    bool flag() => WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .highContrast;

    // עלות הקריאה
    final sw = Stopwatch()..start();
    for (var i = 0; i < 1000; i++) {
      WindowsSystemColors.read();
    }
    _log('read x1000 = ${sw.elapsedMicroseconds}us');

    final appScheme = theme().colorScheme;
    _log(
      'off: flag=${flag()} surface=${_hex(appScheme.surface)} '
      'onSurface=${_hex(appScheme.onSurface)} rev=${WindowsContrastTheme.revision.value} '
      'pixels ${await _histogram(tester)}',
    );

    for (final scheme in [
      'High Contrast Black',
      'High Contrast White',
      'High Contrast #1',
      'High Contrast #2',
    ]) {
      final rev = WindowsContrastTheme.revision.value;
      final before = theme().colorScheme.surface;
      final r = _setHc(true, scheme);
      _log('set "$scheme" ret=$r -> ${_getHc()}');
      await _waitFor(
        tester,
        () =>
            flag() &&
            theme().colorScheme.surface == WindowsSystemColors.read().window &&
            (theme().colorScheme.surface != before ||
                WindowsContrastTheme.revision.value != rev),
        scheme,
      );
      await tester.pump(const Duration(milliseconds: 500));
      final cs = theme().colorScheme;
      _log(
        'on "$scheme": flag=${flag()} rev ${rev}->${WindowsContrastTheme.revision.value} '
        'sys {${_colors(WindowsSystemColors.read())}} '
        'theme surface=${_hex(cs.surface)} onSurface=${_hex(cs.onSurface)} '
        'primary=${_hex(cs.primary)} brightness=${cs.brightness.name} '
        'pixels ${await _histogram(tester)}',
      );
    }

    final r = _setHc(false, '');
    _log('set off ret=$r -> ${_getHc()}');
    await _waitFor(tester, () => !flag(), 'off');
    await tester.pump(const Duration(seconds: 1));
    final back = theme().colorScheme;
    _log(
      'back off: flag=${flag()} sameAsBefore=${back == appScheme} '
      'surface=${_hex(back.surface)} pixels ${await _histogram(tester)}',
    );
  });
}
