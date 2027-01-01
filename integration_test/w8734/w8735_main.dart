// זמני (win8734, לא ל-PR): #8735 בלי ספרייה, באפליקציה האמיתית ב-Windows.
// חיפוש "ברכות" בלשונית החיפוש, תיקון קוראים, שמור וזכור, גימטריה 26.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' show find;
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import 'common.dart';

final _bad = RegExp(
  r'שגיאה|נכשל|לא נמצא|Exception|error|Bad state|seforim',
  caseSensitive: false,
);

void _dump(String where) {
  final t = texts();
  note(
    '== $where snackbars=${snackTexts()} '
    'errorIcons=${find.byIcon(Icons.error_outline).evaluate().length}',
  );
  for (final s in t) {
    if (_bad.hasMatch(s)) {
      note('  HIT: ${s.length > 240 ? s.substring(0, 240) : s}');
    }
  }
}

Future<void> _typeInto(String label, String text) async {
  final field = find.byType(EditableText);
  note('$label fields=${field.evaluate().length}');
  if (field.evaluate().isEmpty) return;
  await tapFinder(field.first);
  await wait(const Duration(milliseconds: 600));
  await typeUnicode(text);
  await wait(const Duration(milliseconds: 600));
  final w = field.first.evaluate().first.widget as EditableText;
  note('$label typed="${w.controller.text}" (expected "$text")');
  if (w.controller.text != text) {
    w.controller.text = text;
    w.onChanged?.call(text);
    note('$label FALLBACK: controller set directly');
  }
  await tapKey(0x0D); // Enter
  await wait(const Duration(seconds: 6));
}

void main() => runGuarded(() async {
  final ctx = await startApp();
  await prepare(ctx);
  final lib = await AppPaths.getLibraryPath();
  note('library=$lib');
  final wins = runnerWindows();
  if (wins.isNotEmpty) await foreground(wins.first);
  final err0 = errorsLen();

  // חיפוש
  final rail = find.widgetWithText(NavRailItem, 'חיפוש');
  note('rail חיפוש found=${rail.evaluate().length}');
  if (rail.evaluate().isNotEmpty) await tapFinder(rail.first);
  await wait(const Duration(seconds: 3));
  await _typeInto('search', 'ברכות');
  _dump('search after ברכות');
  await shot('${phase}_8735_1_search');
  final errSearch = errorsSince(err0);
  note(
    'errors.txt new after search: ${errSearch.isEmpty ? '(nothing)' : errSearch.split('\n').take(6).join(' | ')}',
  );

  final tabs = ctx.read<TabsBloc>();
  for (final (id, input) in [
    ('builtin.tikkun_korim', null),
    ('builtin.shamor_zachor', null),
    ('builtin.gematria', '26'),
  ]) {
    tabs.add(CloseAllTabs());
    await wait(const Duration(seconds: 2));
    final scaffoldCtx = find.byType(Scaffold).evaluate().first;
    openToolTabById(scaffoldCtx, id);
    await wait(const Duration(seconds: 6));
    if (input != null) await _typeInto(id, input);
    _dump('tool $id');
    await shot('${phase}_8735_${id.split('.').last}');
  }
  final all = errorsSince(err0);
  note(
    'errors.txt new total: ${all.isEmpty ? '(nothing)' : all.split('\n').take(12).join(' | ')}',
  );
  finish('ok');
});
