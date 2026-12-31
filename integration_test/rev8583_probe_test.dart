// בדיקה זמנית (rev8583, לא ל-PR): צבעי המערכת האמיתיים של Windows (GetSysColor)
// בערכות ניגודיות מובנות ובערכה מותאמת שבה הכפתור שונה מהרקע, והצבעים
// שהאפליקציה מציירת מהם. אותו קובץ רץ לפני ואחרי: רק API שיש בשניהם.
import 'dart:ffi' hide Size;
import 'dart:io';
import 'dart:ui' as ui;

import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/theme/app_surfaces.dart';
import 'package:otzaria/theme/windows_contrast_theme.dart';
import 'package:path/path.dart' as p;

const _out = String.fromEnvironment('PROBE_OUT');
const _label = String.fromEnvironment('PROBE_LABEL', defaultValue: 'x');
final _logFile = File(p.join(_out, 'log-$_label.txt'));

void _log(String line) {
  // ignore: avoid_print
  print('PROBE $line');
  _logFile.writeAsStringSync('$line\n', mode: FileMode.append);
}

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

/// COLORREF = 0x00BBGGRR
int _setColors(Map<int, int> values) => using((a) {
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

String _hex(Color? c) => c == null
    ? 'null'
    : c.toARGB32().toRadixString(16).padLeft(8, '0').substring(2) +
          (c.a < 1 ? '@${(c.a * 100).round()}%' : '');

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

String _cr(Color a, Color b) => _contrast(a, b).toStringAsFixed(2);

Color? _paragraph(WidgetTester tester, Finder f) =>
    tester.renderObject<RenderParagraph>(f).text.style?.color;

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  try {
    final view = tester.binding.renderViews.first;
    // ignore: invalid_use_of_protected_member
    final layer = view.layer! as OffsetLayer;
    final image = await layer.toImage(
      Offset.zero & view.size,
      pixelRatio: view.flutterView.devicePixelRatio,
    );
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    await File(
      p.join(_out, '$_label-$name.png'),
    ).writeAsBytes(bytes!.buffer.asUint8List(), flush: true);
    _log('shot $name ${image.width}x${image.height}');
  } catch (e) {
    _log('shot $name FAILED $e');
  }
}

Widget _gallery(ThemeData theme) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: theme,
  home: Scaffold(
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OutlinedButton(onPressed: () {}, child: const Text('כפתור')),
          const Wrap(
            spacing: 8,
            children: [
              TextButton(onPressed: null, child: Text('d-text')),
              FilledButton(onPressed: null, child: Text('d-filled')),
              OutlinedButton(onPressed: null, child: Text('d-outlined')),
              IconButton(onPressed: null, icon: Icon(Icons.add)),
            ],
          ),
          Builder(
            builder: (context) => Container(
              color: Theme.of(context).colorScheme.secondaryContainer,
              padding: const EdgeInsets.all(8),
              child: const OnSelectedRow(
                child: Row(
                  children: [
                    Text('שורה נבחרת'),
                    Icon(Icons.star, key: ValueKey('row-icon')),
                  ],
                ),
              ),
            ),
          ),
          const SelectableText('טקסט לבחירה וקישור'),
        ],
      ),
    ),
  ),
);

Future<void> _measure(WidgetTester tester, String name) async {
  final colors = WindowsSystemColors.read();
  final theme = WindowsContrastTheme.build(colors, compactMenuMode: false);
  await tester.pumpWidget(_gallery(theme));
  await _pumpFor(tester, const Duration(seconds: 1));
  final cs = theme.colorScheme;
  final style = theme.outlinedButtonTheme.style!;
  final buttonBg = style.backgroundColor?.resolve({}) ?? colors.window;
  final buttonFg = _paragraph(tester, find.text('כפתור'))!;
  final selection =
      theme.textSelectionTheme.selectionColor ??
      cs.primary.withValues(alpha: 0.4);
  final selBg = Color.alphaBlend(selection, colors.window);
  final disabled = {
    for (final l in ['d-text', 'd-filled', 'd-outlined'])
      l: _paragraph(tester, find.text(l))!,
  };
  final rowText = _paragraph(tester, find.text('שורה נבחרת'))!;
  _log(
    'SYS $name window=${_hex(colors.window)} text=${_hex(colors.windowText)} '
    'link=${_hex(colors.hotlight)} gray=${_hex(colors.grayText)} '
    'hl=${_hex(colors.highlight)} hlText=${_hex(colors.highlightText)} '
    'face=${_hex(colors.buttonFace)} btnText=${_hex(colors.buttonText)}',
  );
  _log(
    'ROW $name | button ${_hex(buttonFg)} on ${_hex(buttonBg)} ${_cr(buttonFg, buttonBg)} '
    '| selection ${_hex(selection)}: text ${_cr(colors.windowText, selBg)} link ${_cr(colors.hotlight, selBg)} '
    '| disabled ${disabled.entries.map((e) => '${e.key}=${_hex(e.value)} ${_cr(Color.alphaBlend(e.value, colors.window), colors.window)}').join(' ')} '
    '| selected row ${_hex(rowText)} on ${_hex(cs.secondaryContainer)} ${_cr(rowText, cs.secondaryContainer)}',
  );
  await _shot(tester, name);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('rev8583 probe', timeout: Timeout.none, (tester) async {
    Directory(_out).createSync(recursive: true);
    tester.view.physicalSize = const Size(900, 500);
    for (final scheme in const [
      'High Contrast Black',
      'High Contrast White',
      'High Contrast #1',
      'High Contrast #2',
    ]) {
      final r = _setHc(true, scheme);
      await _pumpFor(tester, const Duration(seconds: 3));
      _log('set "$scheme" ret=$r');
      await _measure(tester, scheme.replaceAll(RegExp(r'[^A-Za-z0-9]'), ''));
    }
    // ערכות מותאמות: הכפתור (COLOR_3DFACE=15, BTNTEXT=18) שונה מהרקע (5, 8)
    final customs = {
      'custom-btn-on-window-only': {
        5: 0x00000000,
        8: 0x00FFFFFF,
        26: 0x00FF8080,
        17: 0x00A6A6A6,
        13: 0x0000FFFF,
        14: 0x00000000,
        15: 0x00FFFFFF,
        18: 0x0000FFFF,
      },
      'custom-btn-on-face-only': {
        5: 0x00FFFFFF,
        8: 0x00000000,
        26: 0x00C00000,
        17: 0x00606060,
        13: 0x00800000,
        14: 0x00FFFFFF,
        15: 0x00000000,
        18: 0x00FFFFFF,
      },
    };
    for (final MapEntry(key: name, value: values) in customs.entries) {
      _setHc(true, 'High Contrast Black');
      await _pumpFor(tester, const Duration(seconds: 2));
      final r = _setColors(values);
      await _pumpFor(tester, const Duration(seconds: 2));
      _log('set $name ret=$r');
      await _measure(tester, name);
    }
    _setHc(false, '');
    await _pumpFor(tester, const Duration(seconds: 2));
    _log('done');
  });
}
