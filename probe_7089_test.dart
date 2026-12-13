import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria/widgets/misc/app_popup_menu.dart';

class _MenuLog {
  final selections = <String>[];
  int closed = 0;
}

Future<_MenuLog> _pumpMenu(
  WidgetTester tester, {
  TextDirection direction = TextDirection.rtl,
  Alignment alignment = Alignment.center,
  bool withDivider = false,
  String submenuLabel = 'אפשרויות',
  List<PopupMenuEntry<String>>? children,
}) async {
  final log = _MenuLog();
  final metrics = AppMenuMetrics.create(compactMenus: false);
  await tester.pumpWidget(
    MaterialApp(
      home: Directionality(
        textDirection: direction,
        child: Scaffold(
          body: Align(
            alignment: alignment,
            child: SizedBox(
              width: 80,
              height: 36,
              child: AppPopupMenuButton<String>(
                itemBuilder: (context) => [
                  buildAppSubmenuPopupMenuItem<String>(
                    context: context,
                    metrics: metrics,
                    label: submenuLabel,
                    menuChildren:
                        children ??
                        [
                          buildAppPopupMenuItem<String>(
                            context,
                            const AppMenuEntry(
                              value: 'child',
                              label: 'פעולה פנימית',
                            ),
                            metrics,
                            null,
                          ),
                          if (withDivider) const PopupMenuDivider(),
                          buildAppPopupMenuItem<String>(
                            context,
                            const AppMenuEntry(
                              value: 'disabled',
                              label: 'פעולה מושבתת',
                              enabled: false,
                            ),
                            metrics,
                            null,
                          ),
                        ],
                    onSelected: log.selections.add,
                  ),
                  buildAppPopupMenuItem<String>(
                    context,
                    const AppMenuEntry(value: 'sibling', label: 'פעולה אחרת'),
                    metrics,
                    null,
                  ),
                ],
                onSelected: log.selections.add,
                onMenuClosed: () => log.closed++,
                child: const Center(child: Text('פתח')),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('פתח'));
  await tester.pumpAndSettle();
  return log;
}

Future<TestGesture> _mouseOver(
  WidgetTester tester,
  Finder target,
) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer(location: Offset.zero);
  addTearDown(mouse.removePointer);
  await mouse.moveTo(tester.getCenter(target));
  await tester.pump();
  return mouse;
}

bool _arrowPointsRight(WidgetTester tester) {
  final arrowFinder = find.byWidgetPredicate(
    (widget) =>
        widget is Icon &&
        (widget.icon == FluentIcons.chevron_left_16_regular ||
            widget.icon == FluentIcons.chevron_right_16_regular),
  );
  expect(arrowFinder, findsOneWidget);
  final icon = tester.widget<Icon>(arrowFinder);
  final direction =
      icon.textDirection ?? Directionality.of(tester.element(arrowFinder));
  final glyphPointsRight = icon.icon == FluentIcons.chevron_right_16_regular;
  final isMirrored =
      icon.icon!.matchTextDirection && direction == TextDirection.rtl;
  return glyphPointsRight != isMirrored;
}

void _expectArrowPointsToChild(WidgetTester tester) {
  final parent = tester.getRect(find.text('אפשרויות'));
  final child = tester.getRect(find.text('פעולה פנימית'));
  expect(
    _arrowPointsRight(tester),
    child.center.dx > parent.center.dx,
    reason: 'כיוון החץ המצויר, לאחר שיקוף RTL, חייב להצביע אל הילד',
  );
}

Finder _submenuButton(String label) =>
    find.ancestor(of: find.text(label), matching: find.byType(SubmenuButton));

bool _hl(WidgetTester tester, String label) {
  final ink = tester.widget<InkWell>(
    find.descendant(of: _submenuButton(label), matching: find.byType(InkWell)).first,
  );
  return (ink.overlayColor?.resolve(ink.statesController!.value)?.a ?? 0) > 0;
}

String _st(WidgetTester tester, String label) {
  final ink = tester.widget<InkWell>(
    find.descendant(of: _submenuButton(label), matching: find.byType(InkWell)).first,
  );
  final f = tester.widget<SubmenuButton>(_submenuButton(label)).focusNode!;
  return 'hl=${_hl(tester, label)} states=${ink.statesController!.value} focus=${f.hasFocus} primary=${FocusManager.instance.primaryFocus}';
}

void main() {
  const label = 'פעולות נוספות';
  setUp(() {
    final manager = FocusManager.instance;
    final previous = manager.highlightStrategy;
    manager.highlightStrategy = FocusHighlightStrategy.alwaysTraditional;
    addTearDown(() => manager.highlightStrategy = previous);
  });
  final outside = const Offset(5, 5);
  for (final direction in TextDirection.values) {
    for (final scenario in ['row->outside', 'row-open->outside', 'row-open->child->outside', 'row-open->child->row->outside', 'row-open->child->sibling', 'row->sibling', 'row-click->outside', 'row-click->child->outside']) {
      testWidgets('$scenario $direction', (tester) async {
        await _pumpMenu(tester, direction: direction, submenuLabel: label);
        final mouse = await _mouseOver(tester, find.text(label));
        final child = find.text('פעולה פנימית');
        if (scenario.contains('open')) {
          await tester.pump(const Duration(milliseconds: 600));
          await tester.pumpAndSettle();
        }
        if (scenario.contains('click')) {
          await mouse.down(tester.getCenter(find.text(label)));
          await mouse.up();
          await tester.pumpAndSettle();
        }
        debugPrint('PROBE $scenario $direction after-row: ${_st(tester, label)} child=${child.evaluate().length}');
        if (scenario.contains('child')) {
          await mouse.moveTo(tester.getCenter(child));
          await tester.pumpAndSettle();
        }
        if (scenario.contains('child->row')) {
          await mouse.moveTo(tester.getCenter(find.text(label)));
          await tester.pumpAndSettle();
        }
        if (scenario.endsWith('outside')) {
          await mouse.moveTo(outside);
        } else {
          await mouse.moveTo(tester.getCenter(find.text('פעולה אחרת')));
        }
        await tester.pump(const Duration(milliseconds: 600));
        await tester.pumpAndSettle();
        debugPrint('PROBE $scenario $direction END: ${_st(tester, label)} child=${child.evaluate().length}');
      });
    }
  }
}
