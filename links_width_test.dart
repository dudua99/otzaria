// btn-links2 step FIRST: on real lines with many links, is the widest label of
// the "קישורים" submenu always wider than the space a label gets (so the panel
// is at its maximum width anyway)? Reads LINKS_WIDTH_SAMPLE (title \t line \t
// count), writes LINKS_WIDTH_OUT (one row per line). Not a timing scenario.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/text_book/utils/reader_menu_entries.dart';
import 'package:otzaria_context_menu/otzaria_context_menu.dart';

import '../support/action_probe.dart';

const _contextMenuMaxWidth = 320.0; // context_menu_region.dart:80

double _width(String text, TextStyle style, double scale) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.rtl,
    textScaler: TextScaler.linear(scale),
    maxLines: 1,
  )..layout();
  final w = painter.width;
  painter.dispose();
  return w;
}

void main() => runActionProbe([
  ProbeAction(
    'links width table',
    setup: (c) async {
      final sample = File(
        Platform.environment['LINKS_WIDTH_SAMPLE'] ?? '/tmp/w/links-sample.tsv',
      ).readAsLinesSync();
      final out = File(
        Platform.environment['LINKS_WIDTH_OUT'] ?? '/tmp/w/links-width.tsv',
      );
      final context = find.byType(Scaffold).evaluate().first;
      final metrics =
          Theme.of(context).extension<AppMenuMetrics>() ??
          AppMenuMetrics.create(compactMenus: false);
      final style = TextStyle(
        fontFamily: Typography.material2021(
          platform: defaultTargetPlatform,
        ).black.bodyMedium?.fontFamily,
        fontSize: metrics.fontSize,
        fontWeight: metrics.itemFontWeight,
      );
      // "קישורים" is an entry of the main menu: its submenu gets maxWidth 320,
      // a leaf row maxWidth - itemPadding, and the label that minus padding.
      final labelMax = calculateAppMenuLabelMaxWidth(
        metrics,
        maxWidth: _contextMenuMaxWidth - metrics.itemPadding.horizontal,
        hasLeadingIcon: false,
        hasTrailingWidget: false,
      )!;
      final repo = TextBookRepository(fileSystem: FileSystemData.instance);
      final rows = <String>[
        'title\tline\tdb_links\tmenu_links\tlabel_max\tfallback_max_1.0\tresolved_max_1.0\tfallback_max_1.5\tresolved_max_1.5\twidest_fallback\twidest_resolved\tresolve_ms',
      ];
      debugPrint(
        '[lw] metrics font=${style.fontFamily} size=${metrics.fontSize} '
        'weight=${metrics.itemFontWeight} padding=${metrics.itemPadding} '
        'labelMax=$labelMax',
      );
      // Pass 1: links + fallback labels for every line (no label lookups).
      final work = <(List<String>, List<Link>)>[];
      for (final line in sample) {
        final parts = line.split('\t');
        if (parts.length < 3) continue;
        try {
          final book = await c.textBook(parts[0]);
          final index = int.parse(parts[1]);
          final links = await repo.getBookLinksInRange(
            book,
            startIndex: index,
            endIndex: index,
          );
          work.add((
            parts,
            paragraphLinksMenuVisibleLinks([
              for (final l in links)
                if (!LinkTypes.isDependentTextLink(l.connectionType)) l,
            ], null),
          ));
        } catch (e) {
          rows.add('${parts[0]}\t${parts[1]}\t${parts[2]}\terror: $e');
        }
      }
      double maxW(List<String> labels, double scale) => labels.isEmpty
          ? 0
          : labels
                .map((s) => _width(s, style, scale))
                .reduce((a, b) => a > b ? a : b);
      String widest(List<String> labels) {
        var best = '';
        var bestW = -1.0;
        for (final s in labels) {
          final w = _width(s, style, 1.0);
          if (w > bestW) {
            bestW = w;
            best = s;
          }
        }
        return best;
      }

      final pass1 = File('${out.path}.fallback.tsv');
      pass1.writeAsStringSync(
        'title\tline\tdb_links\tmenu_links\tlabel_max\tfallback_max_1.0\tfallback_max_1.5\twidest_fallback\n' +
            [
              for (final (parts, links) in work)
                [
                  parts[0],
                  parts[1],
                  parts[2],
                  links.length,
                  labelMax.toStringAsFixed(1),
                  maxW([for (final l in links) l.fallbackDisplayReference], 1.0)
                      .toStringAsFixed(1),
                  maxW([for (final l in links) l.fallbackDisplayReference], 1.5)
                      .toStringAsFixed(1),
                  widest([for (final l in links) l.fallbackDisplayReference]),
                ].join('\t'),
            ].join('\n') +
            '\n',
      );
      debugPrint('[lw] pass 1 done ${work.length} lines');
      // Pass 2: resolved labels, 4 lookups at a time (the DB worker queue is
      // bounded), largest menus last.
      work.sort((a, b) => b.$2.length.compareTo(a.$2.length));
      var timeouts = 0;
      for (final (parts, menuLinks) in work.where((w) => w.$2.length > 60)) {
        final watch = Stopwatch()..start();
        final resolved = <String>[];
        for (var i = 0; i < menuLinks.length; i += 4) {
          resolved.addAll(
            await Future.wait([
              for (final l in menuLinks.skip(i).take(4))
                l.displayReference.timeout(
                  const Duration(seconds: 3),
                  onTimeout: () {
                    timeouts++;
                    debugPrint('[lw] timeout ${parts[0]} ${parts[1]} ${l.path2}');
                    return l.fallbackDisplayReference;
                  },
                ),
            ]),
          );
        }
        final fallback = [for (final l in menuLinks) l.fallbackDisplayReference];
        rows.add(
          [
            parts[0],
            parts[1],
            parts[2],
            menuLinks.length,
            labelMax.toStringAsFixed(1),
            maxW(fallback, 1.0).toStringAsFixed(1),
            maxW(resolved, 1.0).toStringAsFixed(1),
            maxW(fallback, 1.5).toStringAsFixed(1),
            maxW(resolved, 1.5).toStringAsFixed(1),
            widest(fallback),
            widest(resolved),
            watch.elapsedMilliseconds,
          ].join('\t'),
        );
        if (rows.length % 10 == 0) {
          out.writeAsStringSync('${rows.join('\n')}\n');
          debugPrint('[lw] ${rows.length - 1} lines');
        }
      }
      debugPrint('[lw] timeouts $timeouts');
      out.writeAsStringSync('${rows.join('\n')}\n');
      debugPrint('[lw] done ${rows.length - 1} lines');
    },
    act: (c) async {},
    expect: (c) => find.byType(Scaffold),
  ),
]);
