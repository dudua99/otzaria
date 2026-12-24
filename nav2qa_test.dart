// QA of btn-nav2: side panes open/close/drag, weak interleaved.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart'
    show UpdateTextMaxWidth;
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_display/models/text_display_profile.dart';
import 'package:otzaria/text_display/models/text_display_slot.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/text_book/view/toc_navigator_screen.dart';
import 'package:otzaria/widgets/controls/app_icon_button.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';

import '../support/action_probe.dart';

TextBookLoaded? _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

Finder _never() => find.byKey(const ValueKey('never'));

Future<void> _warmed(ProbeContext c) => c.waitFor(
  () {
    final s = _loaded(c);
    if (s == null || s.content.isEmpty) return false;
    final flags = s.loadedLineFlags;
    return flags == null || !flags.contains(false);
  },
  'whole book warmed',
  timeout: const Duration(seconds: 240),
);

/// QA_REOPEN=0 (weak runs): keep the same warmed book open between samples.
final _reopen = Platform.environment['QA_REOPEN'] != '0';

Future<void> _book(ProbeContext c, String title) async {
  final open = _loaded(c);
  if (!_reopen && open != null && open.book.title == title) {
    await _warmed(c);
    return;
  }
  await c.closeAllTabs();
  await c.openBook(title);
  await c.waitFor(() => _loaded(c) != null, 'book loaded');
  await c.settle();
  await _warmed(c);
  await c.settle();
}

Future<void> _nav(ProbeContext c, bool open) async {
  final s = _loaded(c);
  if (s != null && s.showLeftPane != open) {
    await c.tap(find.byType(NavPanelToggleButton));
  }
  await c.waitFor(() => _loaded(c)?.showLeftPane == open, 'nav $open');
  await c.settle();
}

Finder _commClose() => find.descendant(
  of: find.byType(TabbedCommentaryPanel),
  matching: find.byTooltip('סגור חלונית'),
);

bool _commShown() =>
    (c0!.tabs.state.currentTab as TextBookTab?)?.commentaryPaneOpen == true &&
    find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty;

ProbeContext? c0;

Future<void> _closeComm(ProbeContext c) async {
  c.tester
      .widget<AppIconButton>(
        find
            .ancestor(of: _commClose(), matching: find.byType(AppIconButton))
            .first,
      )
      .onPressed!();
}

Future<void> _comm(ProbeContext c, bool open) async {
  c0 = c;
  if (_commShown() != open) {
    if (open) {
      await c.tap(find.byTooltip('הצג מפרשים'));
    } else {
      await _closeComm(c);
    }
  }
  await c.waitFor(() => _commShown() == open, 'comm $open');
  await c.settle();
}

final _pixDir = Platform.environment['PIX_DIR'] ?? '/tmp/pix';
int _shotNo = 0;

/// Writes the app's frame as raw RGBA (w, h in the name) — compared by pixel
/// count only.
Future<void> _shot(ProbeContext c, String name) async {
  await c.settle();
  await Future<void>.delayed(const Duration(milliseconds: 800));
  await c.settle();
  await WidgetsBinding.instance.endOfFrame;
  final rv = RendererBinding.instance.renderViews.first;
  // ignore: invalid_use_of_protected_member
  final layer = rv.layer! as OffsetLayer;
  final image = await layer.toImage(Offset.zero & rv.size);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
  Directory(_pixDir).createSync(recursive: true);
  final n = (_shotNo++).toString().padLeft(2, '0');
  File('$_pixDir/$n-$name-${image.width}x${image.height}.rgba')
      .writeAsBytesSync(bytes!.buffer.asUint8List());
  probeLog('shot $n-$name');
}

Future<void> _drag(ProbeContext c, double total) async {
  final handle = c.tester.widget<ResizableDragHandle>(
    find
        .descendant(
          of: find.byType(AdaptiveSidePane),
          matching: find.byType(ResizableDragHandle),
        )
        .first,
  );
  handle.onDragStart?.call();
  final step = total / 10;
  for (var i = 0; i < 10; i++) {
    handle.onDragDelta?.call(step);
    await Future<void>.delayed(const Duration(milliseconds: 16));
  }
  handle.onDragEnd?.call();
  await c.settle();
}

SettingsBloc _settings(ProbeContext c) => c.appContext.read<SettingsBloc>();

Future<void> _maxWidth(ProbeContext c, double v) async {
  _settings(c).add(UpdateTextMaxWidth(v));
  await c.waitFor(() => _settings(c).state.textMaxWidth == v, 'width $v');
  await c.settle();
}

Future<void> _pixBook(ProbeContext c, String title, String tag) async {
  for (final w in const [0.0, 700.0]) {
    await _maxWidth(c, w);
    await _book(c, title);
    await _comm(c, false);
    await _nav(c, false);
    final t = '$tag-w${w.toInt()}';
    await _shot(c, '$t-closed');
    await _nav(c, true);
    await _shot(c, '$t-open');
    await _drag(c, 80);
    await _shot(c, '$t-drag1');
    await _drag(c, -200);
    await _shot(c, '$t-drag2');
    // the width setting changed while the pane is open
    await _maxWidth(c, w == 0 ? 700 : 0);
    await _shot(c, '$t-setting-open');
    await _nav(c, false);
    await _shot(c, '$t-setting-closed');
    await _maxWidth(c, w);
    await _shot(c, '$t-closed2');
    // split view: commentary + nav pane
    await _comm(c, true);
    await _shot(c, '$t-comm');
    await _nav(c, true);
    await _shot(c, '$t-comm-nav');
    await _drag(c, 120);
    await _shot(c, '$t-comm-nav-drag');
    await _nav(c, false);
    await _shot(c, '$t-comm-navclosed');
    await _comm(c, false);
    await _shot(c, '$t-final');
  }
  await _maxWidth(c, 0);
}

/// Stale lines: change things while the pane is open, close it, and compare
/// with a fresh reader that got the same changes with the pane closed.
Future<void> _stale(ProbeContext c, bool paneOpen, String tag) async {
  await _maxWidth(c, 0);
  await _book(c, 'בראשית');
  await _comm(c, false);
  await _nav(c, paneOpen);
  final bloc = (c.tabs.state.currentTab! as TextBookTab).bloc;
  final line = _loaded(c)!.visibleIndices.skip(2).first;
  bloc.add(const UpdateFontSize(30));
  await c.settle();
  bloc.add(
    const ApplyDisplayPatch(
      target: TextTarget.body,
      patch: TextDisplayPatch(nikud: MarkVisibility.hide),
    ),
  );
  await c.settle();
  bloc.add(const ApplyMarkHighlight(highlightText: 'הארץ'));
  await c.settle();
  bloc.add(UpdateCommentators(const ['רש"י על בראשית']));
  await c.settle();
  bloc.add(HighlightLine(line));
  await c.settle();
  await _nav(c, false);
  await _shot(c, '$tag-after');
  // undo for the next steps
  bloc.add(
    const ApplyDisplayPatch(
      target: TextTarget.body,
      patch: TextDisplayPatch(nikud: MarkVisibility.show),
    ),
  );
  await c.settle();
}

final _pix = ProbeAction(
  'pix',
  setup: (c) async {
    await _pixBook(c, 'בראשית', 'gen');
    await _pixBook(c, 'ברכות', 'ber');
    await _pixBook(c, 'שולחן ערוך, אורח חיים', 'oc');
    await _stale(c, true, 'stale-pane');
    await _stale(c, false, 'stale-fresh');
  },
  act: (c) async {},
  expect: (c) => find.byType(NavPanelToggleButton),
);

final actions = <ProbeAction>[
  _pix,
  ProbeAction(
    'open nav panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _comm(c, false);
      await _nav(c, false);
    },
    act: (c) => c.tap(find.byType(NavPanelToggleButton)),
    expect: (c) => find.byType(TocViewer),
  ),
  ProbeAction(
    'close nav panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _comm(c, false);
      await _nav(c, true);
    },
    act: (c) => c.tap(find.byType(NavPanelToggleButton)),
    expect: (c) =>
        _loaded(c)?.showLeftPane == false &&
            find.byType(TocViewer).evaluate().isEmpty
        ? find.byType(NavPanelToggleButton)
        : _never(),
  ),
  ProbeAction(
    'drag nav panel edge',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _comm(c, false);
      await _nav(c, true);
    },
    act: (c) async {
      final handle = c.tester.widget<ResizableDragHandle>(
        find
            .descendant(
              of: find.byType(AdaptiveSidePane),
              matching: find.byType(ResizableDragHandle),
            )
            .first,
      );
      handle.onDragStart?.call();
      for (var i = 0; i < 40; i++) {
        handle.onDragDelta?.call(i < 20 ? 6.0 : -6.0);
        await Future<void>.delayed(const Duration(milliseconds: 16));
      }
      handle.onDragEnd?.call();
    },
    expect: (c) => find.byType(TocViewer),
  ),
  ProbeAction(
    'open commentary panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _nav(c, false);
      await _comm(c, false);
    },
    act: (c) => c.tap(find.byTooltip('הצג מפרשים')),
    expect: (c) => find.byType(TabbedCommentaryPanel),
  ),
  ProbeAction(
    'close commentary panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _nav(c, false);
      await _comm(c, true);
    },
    act: _closeComm,
    expect: (c) => !_commShown() ? find.byType(NavPanelToggleButton) : _never(),
  ),
];

void main() => runActionProbe(actions);
