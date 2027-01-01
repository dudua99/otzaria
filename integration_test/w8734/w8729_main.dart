// זמני (win8734, לא ל-PR): #8729 מילה בשדה "מעבר לתאריך" של לוח השנה,
// הקלדה אמיתית (SendInput Unicode) באפליקציה האמיתית ב-Windows.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart' show find;
import 'package:otzaria/tools/calendar/widgets/calendar_top_bar.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/core/messages/tools_messages.dart';
import 'package:otzaria/core/ui_snack.dart';

import 'common.dart';

const _inputs = [
  'אחד ניסן',
  'חג ניסן',
  'זה ניסן',
  'בא ניסן',
  'טוב אדר',
  'אב אב',
  'ו ניסן הבא',
  'ו ניסן הזה',
  'ו ניסן זה',
  // ביקורת: צריכים לעבוד כמו קודם
  'ט"ו ניסן',
  'ח"י אלול',
  'חי אלול',
  'כ"ה אדר ב תשפ"ד',
  'ו ניסן תש"ף',
  'ו ניסן פו',
];

String _sel() {
  final bar = find.byType(CalendarTopBar);
  if (bar.evaluate().isEmpty) return 'no-bar';
  final j =
      (bar.evaluate().first.widget as CalendarTopBar).state.selectedJewishDate;
  return '${j.getJewishDayOfMonth()}/${j.getJewishMonth()}/${j.getJewishYear()}';
}

void main() => runGuarded(() async {
  final ctx = await startApp();
  await prepare(ctx);
  final wins = runnerWindows();
  if (wins.isNotEmpty) await foreground(wins.first);
  openToolTabById(find.byType(Scaffold).evaluate().first, 'builtin.calendar');
  await wait(const Duration(seconds: 6));
  note(
    'calendar bars=${find.byType(CalendarTopBar).evaluate().length} today-selected=${_sel()}',
  );
  var first = true;
  for (final input in _inputs) {
    final open = find.byTooltip('מעבר לתאריך');
    if (open.evaluate().isNotEmpty) {
      await tapFinder(open.first);
      await wait(const Duration(seconds: 1));
    }
    final field = find.descendant(
      of: find.byType(CalendarTopBar),
      matching: find.byType(EditableText),
    );
    if (field.evaluate().isEmpty) {
      note('"$input": NO FIELD');
      continue;
    }
    final w = field.evaluate().first.widget as EditableText;
    await tapFinder(field.first);
    await wait(const Duration(milliseconds: 300));
    await tapKey(0x41, ctrl: true); // Ctrl+A
    await tapKey(0x08); // Backspace
    final before = _sel();
    await typeUnicode(input);
    await wait(const Duration(milliseconds: 500));
    final typed = w.controller.text;
    await tapKey(0x0D); // Enter
    await wait(const Duration(milliseconds: 300));
    // ההודעה היא overlay של UiSnack (3 שניות), לא SnackBar.
    final msg = texts()
        .where(
          (t) =>
              t.contains(ToolsMessages.dateParseFailed) ||
              t.contains(ToolsMessages.dateOutOfRange),
        )
        .toList();
    note(
      'INPUT "$input" typed="${typed == input ? 'ok' : typed}" '
      'selected $before -> ${_sel()} message=$msg',
    );
    if (first || input == 'ו ניסן הבא' || input == 'ו ניסן זה') {
      await quickShot('${phase}_8729_${_inputs.indexOf(input)}');
      first = false;
    }
    UiSnack.hide();
    await wait(const Duration(milliseconds: 800));
  }
  finish('ok');
});
