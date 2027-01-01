// bar8397: מדידה בלבד (לא לקומיט).
// תווית לכל יעד כשהתוויות נכנסות, ורק ליעד הנבחר כשהתווית הארוכה לא נכנסת
// ברוחב של יעד. הגופנים אמיתיים (Rubik כגופן הממשק), כי ההחלטה נמדדת.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/l10n/settings_language.dart';
import 'package:otzaria/settings/l10n/settings_text_scope.dart';
import 'package:otzaria/theme/theme_exports.dart';

import '../../helpers/memory_settings_cache.dart';
import '../../support/golden_fonts.dart';
import 'small_screens_fixture.dart';

Future<void> _loadFonts() async {
  await loadGoldenFonts();
  // הפלטפורמה בבדיקה היא Android, וערכת הנושא מבקשת Roboto: אותו גופן ממשק.
  final roboto = FontLoader('Roboto')
    ..addFont(rootBundle.load('fonts/Rubik-VariableFont_wght.ttf'));
  await roboto.load();
}

Future<NavigationBar?> _pumpBar(
  WidgetTester tester, {
  required SettingsLanguage language,
  double textScale = 1,
  Size size = const Size(320, 568),
  Set<String> pinnedTools = const {},
  SmallScreen screen = SmallScreen.home,
}) async {
  await Settings.init(cacheProvider: MemorySettingsCache());
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final wrap = smallScreenProviders(
    tester,
    screen: screen,
    size: size,
    compactMenuMode: false,
    pinnedTools: pinnedTools,
  );
  final cs = AppThemeData.createColorScheme(
    AppSeedColors.defaultLight,
    Brightness.light,
  );
  await tester.pumpWidget(
    wrap(
      MaterialApp(
        localizationsDelegates: const [
          GlobalCupertinoLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('he', 'IL')],
        locale: const Locale('he', 'IL'),
        theme: AppThemeData.light(cs, compactMenuMode: false),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: SettingsTextScope(language: language, child: child!),
        ),
        home: const MainWindowScreen(),
      ),
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  expect(tester.takeException(), isNull);
  final found = find.byType(NavigationBar);
  return found.evaluate().isEmpty ? null : tester.widget<NavigationBar>(found);
}

/// הפסקה של כל תווית בסרגל (בלי האייקונים, שגם הם RichText של גליף).

String _f(double v) => v.toStringAsFixed(2);

void main() {
  setUpAll(_loadFonts);
  final rows = <String>[
    'lang\tpinned\twidth\tscale\tscreen\tbehavior\tbarH\tdest\tselected\tdestTop\tdestH\ticonTop\ticonH\ticonBottom\tlabelTop\tlabelH\tlabelBaseline\tlabelLines\tellipsis\tlabelOpacity\tlabel\tlabelW\tlabelFullW\tdestW',
  ];
  final summary = <String>[
    'lang\tpinned\twidth\tscale\tscreen\tbehavior\tbarH\tn\ticonTops\ticonHs\tlabelHs(shown)\tbaselines(shown)\tmaxLines\tellipsized',
  ];
  tearDownAll(() {
    File('${Platform.environment['PROBE_OUT']}.rows.tsv').writeAsStringSync('${rows.join('\n')}\n');
    File('${Platform.environment['PROBE_OUT']}.sum.tsv').writeAsStringSync('${summary.join('\n')}\n');
  });

  for (final language in [SettingsLanguage.hebrew, SettingsLanguage.english]) {
    for (final pinned in [<String>{}, {'builtin.calendar', 'builtin.measurements', 'builtin.notes', 'builtin.aramaic_dictionary', 'builtin.biographies'}]) {
      for (final width in [320.0, 360.0, 420.0, 432.0, 480.0, 599.0, 600.0, 900.0]) {
        for (final scale in [1.0, 1.3, 2.0]) {
         for (final screen in SmallScreen.values) {
          final tag = '${language.name}\t${pinned.length}\t${width.toInt()}\t$scale\t${screen.name}';
          testWidgets('measure $tag', (tester) async {
            final bar0 = await _pumpBar(tester, language: language, textScale: scale, size: Size(width, 900), pinnedTools: pinned, screen: screen);
            if (bar0 == null) {
              summary.add('$tag\tno bottom bar (side rail)');
              return;
            }
            final bar = bar0;
            final barBox = tester.renderObject<RenderBox>(find.byType(NavigationBar));
            final barTop = barBox.localToGlobal(Offset.zero).dy;
            final dests = find.descendant(of: find.byType(NavigationBar), matching: find.byType(NavigationDestination)).evaluate().toList();
            final iconTops = <String>{}, iconHs = <String>{}, labelHs = <String>{}, baselines = <String>{};
            var maxLines = 0, ellipsized = 0;
            for (var i = 0; i < dests.length; i++) {
              final d = dests[i];
              final dBox = d.renderObject! as RenderBox;
              final dTop = dBox.localToGlobal(Offset.zero).dy - barTop;
              final texts = find.descendant(of: find.byElementPredicate((e) => e == d), matching: find.byType(RichText)).evaluate().toList();
              RenderParagraph? label, icon;
              for (final t in texts) {
                final p = t.renderObject! as RenderParagraph;
                if (p.size.isEmpty) continue;
                final s = p.text.toPlainText();
                if (RegExp('[A-Za-z\u05D0-\u05EA]').hasMatch(s)) {
                  label ??= p;
                } else {
                  icon ??= p;
                }
              }
              double? iTop, iH, lTop, lH, lBase;
              int lines = 0;
              bool ell = false;
              double op = 1;
              if (icon != null) {
                iTop = icon.localToGlobal(Offset.zero).dy - barTop;
                iH = icon.size.height;
              }
              if (label != null) {
                lTop = label.localToGlobal(Offset.zero).dy - barTop;
                lH = label.size.height;
                lBase = lTop + label.computeDistanceToActualBaseline(TextBaseline.alphabetic)!;
                lines = label.getBoxesForSelection(TextSelection(baseOffset: 0, extentOffset: label.text.toPlainText().length)).map((b) => b.top.round()).toSet().length;
                ell = label.didExceedMaxLines;
                RenderObject? r = label;
                while (r != null && r != dBox) {
                  if (r is RenderOpacity) op *= r.opacity;
                  if (r is RenderAnimatedOpacity) op *= r.opacity.value;
                  r = r.parent;
                }
              }
              final selected = i == bar.selectedIndex;
              final shown = label != null && op > 0.5;
              if (iTop != null) { iconTops.add(_f(iTop)); iconHs.add(_f(iH!)); }
              if (shown) {
                labelHs.add(_f(lH!)); baselines.add(_f(lBase!));
                if (lines > maxLines) maxLines = lines;
                if (ell) ellipsized++;
              }
              rows.add('$tag\t${bar.labelBehavior?.name}\t${_f(barBox.size.height)}\t$i\t$selected\t${_f(dTop)}\t${_f(dBox.size.height)}\t${iTop == null ? '' : _f(iTop)}\t${iH == null ? '' : _f(iH)}\t${iTop == null ? '' : _f(iTop + iH!)}\t${lTop == null ? '' : _f(lTop)}\t${lH == null ? '' : _f(lH)}\t${lBase == null ? '' : _f(lBase)}\t$lines\t$ell\t${_f(op)}\t${label?.text.toPlainText() ?? ''}\t${label == null ? '' : _f(label.size.width)}\t${label == null ? '' : _f(label.getMaxIntrinsicWidth(double.infinity))}\t${_f(dBox.size.width)}');
            }
            summary.add('$tag\t${bar.labelBehavior?.name}\t${_f(barBox.size.height)}\t${dests.length}\t${iconTops.join(',')}\t${iconHs.join(',')}\t${labelHs.join(',')}\t${baselines.join(',')}\t$maxLines\t$ellipsized');
          });
         }
        }
      }
    }
  }
}
