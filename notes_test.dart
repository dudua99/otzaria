// btn-notes (scout, local): first actions of the area.
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/personal_notes/view/personal_notes_screen.dart';
import 'package:otzaria/printing/view/printing_screen.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';

import '../support/action_probe.dart';
import 'examples_test.dart' as ex;

void main() {
  runActionProbe([
    ProbeAction(
      'notes manager open',
      setup: (c) async {
        await c.closeAllTabs();
        await c.tap(ex.nav('כלים'));
        await c.settle();
      },
      act: (c) => c.tap(
        find.descendant(
          of: find.byType(ToolTile),
          matching: find.text('הערות אישיות'),
        ),
      ),
      expect: (c) => find.byType(PersonalNotesManagerScreen),
      reset: (c) async {
        await c.tap(ex.nav('ספרייה'));
        await c.settle();
      },
    ),
    ProbeAction(
      'print dialog open',
      setup: (c) => ex.book(c),
      act: (c) => c.tap(find.byTooltip('הדפסה').first),
      expect: (c) => find.byType(PrintingScreen),
      reset: (c) => ex.closeDialog(c, find.byType(PrintingScreen)),
    ),
  ]);
}
