// android8234: real touches (adb input tap) on the "back" split button of the
// reader bar (ReaderBackButton, the same widget for PDF and text book), on an
// Android emulator. The test prints "[TAP] x y" in physical pixels and waits;
// tool/android8234/tapper.sh performs the tap. Not for the PR.

import 'dart:io';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/book_common/view/reading_history_tooltip.dart';
import 'package:path_provider/path_provider.dart';
import 'package:otzaria/settings/l10n/settings_language.dart';
import 'package:otzaria/settings/l10n/settings_text_scope.dart';
import 'package:otzaria/text_book/view/reading_viewport/line_scroll_controller.dart';
import 'package:otzaria/theme/theme_exports.dart';

final _downs = <Offset>[];
File? _tapFile;

Future<void> _waitFor(
  WidgetTester tester,
  bool Function() done, {
  Duration timeout = const Duration(seconds: 12),
}) async {
  final end = DateTime.now().add(timeout);
  while (!done() && DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  var tapNo = 0;
  var hostAlive = true;
  Offset correction = Offset.zero;
  late double dpr;

  /// Asks the host for a real tap at [logical] and returns where it landed.
  Future<Offset?> realTap(WidgetTester tester, Offset logical) async {
    final before = _downs.length;
    final p = (logical + correction) * dpr;
    tapNo++;
    // print() of an integration test reaches the host only at the end: the
    // host reads this file with `adb shell run-as` (tool/android8234/run.sh).
    _tapFile ??= File('${(await getTemporaryDirectory()).path}/a8234_taps.txt');
    _tapFile!.writeAsStringSync(
      '[TAP] $tapNo ${p.dx.round()} ${p.dy.round()}\n',
      mode: FileMode.append,
      flush: true,
    );
    // ignore: avoid_print
    print('[TAP] $tapNo ${p.dx.round()} ${p.dy.round()}');
    await _waitFor(
      tester,
      () => _downs.length > before,
      timeout: Duration(seconds: hostAlive ? 20 : 1),
    );
    await tester.pump(const Duration(milliseconds: 350));
    hostAlive = _downs.length > before;
    return hostAlive ? _downs[before] : null;
  }

  for (final compact in const [false, true]) {
    for (final direction in TextDirection.values) {
      for (final prefix in const ['pdf', 'reader']) {
        final label =
            '$prefix ${compact ? 'compact' : 'regular'} ${direction.name}';
        testWidgets('real touch: $label', (tester) async {
          dpr = tester.view.devicePixelRatio;
          var backs = 0;
          final seed = AppSeedColors.defaultLight;
          final base = AppThemeData.light(
            AppThemeData.createColorScheme(seed, Brightness.light),
            compactMenuMode: compact,
            variant: AppThemeVariant.ofSeed(seed),
          );
          final lines = LineScrollController(
            initialAnchor: const ReadingAnchor(line: 5),
          );
          addTearDown(lines.dispose);
          for (final line in const [20, 40, 60]) {
            await lines.jumpToLine(line);
          }
          // The text book: ReaderBackButton.lines; PDF: the plain constructor
          // exactly as pdf_book_screen.dart builds it.
          final ReaderBackButton back;
          if (prefix == 'reader') {
            back = ReaderBackButton.lines(
              lines,
              describe: (a) => 'מיקום ${a.line}',
            );
          } else {
            final history = ValueNotifier<int>(0);
            back = ReaderBackButton(
              keyPrefix: prefix,
              history: history,
              place: () => 'עמוד 7',
              onBack: () => backs++,
              previous: (context) =>
                  (labels: const ['עמוד 7', 'עמוד 5', 'עמוד 3'], go: (_) {}),
            );
          }
          // The text book goes back through the controller: count by the anchor.
          var lastLine = lines.captureAnchor()!.line;
          int textBacks() {
            final now = lines.captureAnchor()!.line;
            if (now != lastLine) {
              lastLine = now;
              backs++;
            }
            return backs;
          }

          bool menuOpen() =>
              find.text('עמוד 5').evaluate().isNotEmpty ||
              find.text('מיקום 20').evaluate().isNotEmpty ||
              find.text('מיקום 40').evaluate().isNotEmpty;
          await tester.pumpWidget(
            MaterialApp(
              theme: base,
              home: SettingsTextScope(
                language: SettingsLanguage.hebrew,
                child: Directionality(
                  textDirection: direction,
                  child: Scaffold(
                    body: Listener(
                      behavior: HitTestBehavior.translucent,
                      onPointerDown: (e) {
                        if (e.kind == PointerDeviceKind.touch) {
                          _downs.add(e.position);
                        }
                      },
                      child: Center(
                        child: Builder(
                          builder: (context) => Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              readerHistoryItems(
                                context,
                                back: back,
                                forward: null,
                                onForward: () {},
                              ).first.widget,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          // ignore: avoid_print
          print(
            '[CFG] $label dpr=$dpr touch=${Theme.of(tester.element(find.byType(Row).first)).materialTapTargetSize} '
            'size=${tester.getSize(find.byKey(ValueKey('$prefix-back-location')))}',
          );

          // Calibration once: where does a real tap land in Flutter's coordinates?
          if (tapNo == 0) {
            final probe =
                tester.getCenter(find.byType(Scaffold)) + const Offset(0, 150);
            final landed = await realTap(tester, probe);
            expect(landed, isNotNull, reason: 'the host tapper does not tap');
            correction = probe - landed!;
            // ignore: avoid_print
            print(
              '[CAL] requested=$probe landed=$landed correction=$correction',
            );
          }

          final action = tester.getCenter(
            find.byIcon(FluentIcons.bookmark_24_regular),
          );
          final chevron = tester.getCenter(
            find.byIcon(FluentIcons.chevron_down_16_regular),
          );
          const d = kMinInteractiveDimension / 2 - 2;
          List<Offset> square(Offset c) => [
            for (final dx in const [-d, 0.0, d])
              for (final dy in const [-d, 0.0, d])
                if (dx != 0 || dy != 0) c + Offset(dx, dy),
          ];
          final failures = <String>[];
          for (final (part, center) in [
            ('action', action),
            ('arrow', chevron),
          ]) {
            for (final point in square(center)) {
              final b0 = prefix == 'reader' ? textBacks() : backs;
              final landed = await realTap(tester, point);
              await _waitFor(
                tester,
                () =>
                    (prefix == 'reader' ? textBacks() : backs) > b0 ||
                    menuOpen(),
                timeout: const Duration(seconds: 2),
              );
              await tester.pumpAndSettle();
              final opened = menuOpen();
              final got = (prefix == 'reader' ? textBacks() : backs) > b0
                  ? 'action'
                  : opened
                  ? 'arrow'
                  : 'none';
              // ignore: avoid_print
              print(
                '[HIT] $label part=$part point=$point landed=$landed got=$got',
              );
              if (got != part) failures.add('$part@$point -> $got');
              if (opened) {
                final item = find.text(
                  prefix == 'reader' ? 'מיקום 20' : 'עמוד 5',
                );
                final any = item.evaluate().isNotEmpty
                    ? item
                    : find.textContaining('מיקום');
                Navigator.of(tester.element(any.first)).pop();
                await tester.pumpAndSettle();
              }
              if (prefix == 'reader' && got == 'action') {
                // Keep a place to go back to.
                await lines.goForward();
                await tester.pumpAndSettle();
                textBacks();
              }
            }
          }
          // ignore: avoid_print
          print(
            '[RESULT] $label failures=${failures.length} ${failures.join('; ')}',
          );
          expect(failures, isEmpty);
        });
      }
    }
  }
}
