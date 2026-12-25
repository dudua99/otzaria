// btn-notes (scout, local): actions of the notes area, with 304 notes seeded
// on 152 real books (general notes, no line), once per launch.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/view/personal_notes_screen.dart';
import 'package:otzaria/personal_notes/widgets/personal_notes_sidebar.dart';
import 'package:otzaria/printing/view/printing_screen.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';

import '../support/action_probe.dart';
import 'examples_test.dart' as ex;

const _titles = <String>[
  'משנה יומא',
  'ראש השנה',
  'תלמוד ירושלמי נדרים',
  'תוספתא בכורות',
  'עין יעקב',
  'משנה תורה, הלכות תרומות',
  'שולחן ערוך, חושן משפט',
  'בת עין',
  'תוספתא גיטין (ליברמן)',
  'רמב"ם על משנה כלאים',
  'ברטנורא על משנה הוריות',
  'ר"ש משאנץ על משנה דמאי',
  'רש״ש על משנה נדרים',
  'יכין מגילה',
  'דרך חיים',
  'תוספות רבי עקיבא איגר על משנה זבחים',
  'תוספות יום טוב על משנה מכשירין',
  'פתח עינים על משנה שביעית',
  'עיקר תוספות יום טוב על משנה הוריות',
  'לחם שמים על משנה יבמות',
  'מלאכת שלמה על משנה עירובין',
  'מלאכת שלמה על משנה מדות',
  'הון עשיר על משנה תמיד',
  'בועז על משנה מקואות',
  'מדרש בחדוש על הגדה של פסח',
  'תוספות הרי"ד על תלמוד ירושלמי ברכות',
  'מראה הפנים על תלמוד ירושלמי נזיר',
  'עמודי ירושלים על תלמוד ירושלמי ראש השנה',
  'חידושי רידב"ז על תלמוד ירושלמי שבת',
  'שערי תורת ארץ ישראל על תלמוד ירושלמי בבא בתרא',
  'הגהות יפ"מ על תלמוד ירושלמי ערלה',
  'נועם ירושלמי על מגילה',
  'פני משה על תלמוד ירושלמי נזיר',
  'נוסחת הגר״א על מסכת כלה',
  'תוספות על בבא קמא',
  'חידושי הרמב"ן על עבודה זרה',
  'פסקי הרא"ש על מועד קטן',
  'פסקי תוספות על זבחים',
  'רבנו חננאל על מסכת בבא מציעא',
  'מאירי על שבת',
  'ר"ן על חולין',
  'המאור הקטן על ביצה',
  'מלחמת השם על סנהדרין',
  'הגהות מאלפס ישן על עירובין',
  'רשב״א על בבא מציעא',
  'בן יהוידע על קידושין',
  'שערי תורת בבל על בבא מציעא',
  'חכמת שלמה על שבת',
  'פני יהושע על שבועות',
  'מהר"ם שיף על שבת',
  'מהר"ם על יבמות',
  'מהרש"א - חידושי אגדות על ערכין',
  'מהרש"א - חידושי הלכות על ראש השנה',
  'הגהות יעב"ץ על תמורה',
  'ספר הזהר',
  'יפה ענף על איכה רבה',
  'ספר מקבים א (תרגום כהנא)',
  'צורת בית המקדש',
  'פירושי רד"צ הופמן על שמות',
  'חומת אנך על יהושע',
  'מלבי"ם באור המילות על צפניה',
  'גור אריה על דברים',
  'מצודת ציון על ירמיהו',
  'בעל הטורים על בראשית',
  'אברבנאל על צפניה',
  'רמב"ן על ויקרא',
  'רש"י על צפניה',
  'אור הצפון',
  'שאילת שלום על שאילתות דרב אחאי גאון',
  'הגהות רבי עקיבא איגר על שלחן ערוך יורה דעה',
  'דינא דגרמי',
  'חידושים ומקורים מבעל מנחת חינוך על משנה תורה, הלכות אישות',
  'לחם משנה על משנה תורה, הלכות יסודי התורה',
  'מעשה רקח על הלכות קריאת שמע',
  'מעשה רקח על הלכות בכורות',
  'אור שמח על משנה תורה, הלכות ביאת מקדש',
  'כסף משנה על משנה תורה, הלכות מכירה',
  'כסף משנה על משנה תורה, הלכות טומאת מת',
  'שורשי הים על משנה תורה, הלכות שמיטה ויובל',
  'שורשי הים על משנה תורה, הלכות שביתת יום טוב',
  'אבן האזל על משנה תורה, הלכות שאלה ופיקדון',
  'נחל איתן על משנה תורה, הלכות איסורי ביאה',
  'צפנת פענח על משנה תורה, הלכות שבת',
  'משנה למלך על משנה תורה, הלכות שבועות',
  'יצחק ירנן על משנה תורה, הלכות מאכלות אסורות',
  'ציוני מהר"ן על משנה תורה, הלכות ביכורים ושאר מתנות כהונה שבגבולין',
  'ציוני מהר"ן על משנה תורה, הלכות שביתת יום טוב',
  'שער המלך על משנה תורה, הלכות כלי המקדש והעובדין בו',
  'הגהות מהר"ם פדווא על משנה תורה, הלכות ערכים וחרמין',
  'מקורי הרמב"ם לרש"ש על משנה תורה, הלכות שבועות',
  'קרית ספר על משנה תורה, הלכות תלמוד תורה',
  'קרית ספר על משנה תורה, הלכות בכורות',
  'מלאכת שלמה על משנה תורה, הלכות פרה אדומה',
  'חידושים מהגאון בעל מחנה אפרים על משנה תורה, הלכות מעשר שני ונטע רבעי',
  'השגות הראב"ד על משנה תורה, הלכות ציצית',
  'השגות הראב"ד על משנה תורה, הלכות פרה אדומה',
  'לב שלם על משנה תורה, הלכות תשובה',
  'מגדל עוז על משנה תורה, הלכות עבודה זרה וחוקות הגויים',
  'יד דוד על משנה תורה, הלכות נערה בתולה',
  'קונטרס תשובה מיראה על משנה תורה, הלכות נערה בתולה',
  'בן אריה על משנה תורה, הלכות ביכורים ושאר מתנות כהונה שבגבולין',
  'בן אריה על משנה תורה, הלכות שביתת יום טוב',
  'יד איתן על משנה תורה, הלכות מעשה הקרבנות',
  'שב שמעתתא',
  'משיב דבר חלק א ב',
  'ברוך טעם',
  'פתח הבית על משנה תורה הלכות תמידין ומוספין',
  'דברי יואל על התורה',
  'אספקלריה אותיות נ - ת',
  'בלבבי משכן אבנה - ג',
  'ספר עשרה מאמרות',
  'ארץ צבי (פרומר) א',
  'זכר יהוסף חלק ג',
  'עין יצחק חלק ב',
  'שו״ת מהרש״ם חלק ד',
  'אבן העוזר על ביצה',
  'אמת ליעקב על ברכות',
  'בית מאיר על בכורות',
  'כפי אהרן על ברכות',
  'קרן אורה על מועד קטן',
  'גליוני הש״ס על נזיר',
  'חברותא על ראש השנה',
  'איזהו מקומן על עירובין',
  'גליוני הש״ס על ירושלמי כתובות',
  'בני יהודא',
  'חיל המקדש',
  'מטה אפרים (ארדיט)',
  'פרי חיים',
  'תשובות חד מקמאי',
  'מדרש אלפ״א ביתו״ת',
  'וזה לשונו - שובבי״ם',
  'שו״ת דברי חן',
  'ספר קושיות',
  'חידוד הלכה',
  'עט סופר חלק ג',
  'התעוררות תשובה חלק ג',
  'חידושי מהרי״א על כתובות',
  'מאורי אש',
  'מהרא״ח',
  'כתבי רבי אברהם אזולאי',
  'שופריה דיוסף',
  'ליקוטי מדרשים מן הגניזה (ילקוט מדרשים)',
  'דוגמאות לביאורי אגדות על דרך הפשט',
  'אור המנורה',
  'מקוה טהרה (קויפמן)',
  'מנחת יחיאל חלק א',
  'משפטי שמואל (רבינוביץ) חלק ב',
  'נתינת הדורות על סדר הדורות',
  'חידושי אגדות למהר״ל תמורה',
  'מרומי שדה על מסכת כלאים',
  'מרומי שדה על מסכת בבא קמא',
  'מרדכי על עבודה זרה',
];

bool _seeded = false;

Future<void> _seed() async {
  if (_seeded) return;
  _seeded = true;
  final repo = PersonalNotesRepository();
  for (var i = 0; i < _titles.length; i++) {
    for (var j = 0; j < 2; j++) {
      await repo.createNote(
        bookId: _titles[i],
        lineNumber: null,
        content: 'הערת בדיקה $i-$j על ${_titles[i]}',
        contentPlain: 'הערת בדיקה $i-$j על ${_titles[i]}',
        contentFormat: PersonalNoteContentFormat.plain,
      );
    }
  }
}

bool _seededLocated = false;

/// 60 notes on lines of בראשית (one every 25 lines), for the reader's notes pane.
Future<void> _seedLocated() async {
  if (_seededLocated) return;
  _seededLocated = true;
  final repo = PersonalNotesRepository();
  for (var line = 1; line <= 1500; line += 25) {
    await repo.createNote(
      bookId: 'בראשית',
      lineNumber: line,
      content: 'הערת שורה $line',
      contentPlain: 'הערת שורה $line',
      contentFormat: PersonalNoteContentFormat.plain,
    );
  }
}

TextBookLoaded? _state(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

int _firstVisible = -1;

Future<void> _openNotes(ProbeContext c) => c.tap(
  find.descendant(
    of: find.byType(ToolTile),
    matching: find.text('הערות אישיות'),
  ),
);

void main() {
  runActionProbe([
    ProbeAction(
      'notes manager open',
      setup: (c) async {
        await _seed();
        await c.closeAllTabs();
        await c.tap(ex.nav('כלים'));
        await c.settle();
      },
      act: _openNotes,
      expect: (c) => find.textContaining('הערת בדיקה', findRichText: true),
      reset: (c) async {
        await c.tap(ex.nav('ספרייה'));
        await c.settle();
      },
    ),
    ProbeAction(
      'notes search typing',
      setup: (c) async {
        await _seed();
        await c.closeAllTabs();
        await c.tap(ex.nav('כלים'));
        await c.settle();
        await _openNotes(c);
        await c.settle();
      },
      act: (c) => c.enterText(
        find.descendant(
          of: find.byType(PersonalNotesManagerScreen),
          matching: find.byType(TextField),
        ).first,
        'בדיקה 7',
      ),
      expect: (c) => find.textContaining('הערת בדיקה 7-0', findRichText: true),
      reset: (c) async {
        await c.tap(ex.nav('ספרייה'));
        await c.settle();
      },
    ),
    ProbeAction(
      'notes pane scroll',
      setup: (c) async {
        await _seedLocated();
        await ex.book(c);
        await c.waitFor(
          () => find.byTooltip('הצג מפרשים').evaluate().isNotEmpty,
          'reader toolbar',
        );
        await c.settle();
        if (find.byType(PersonalNotesSidebar).evaluate().isEmpty) {
          await c.tap(find.byTooltip('הצג מפרשים'));
          await c.settle();
          await c.waitFor(
            () => find.text('הערות').evaluate().isNotEmpty,
            'notes tab',
          );
          await c.tap(find.text('הערות').last);
          await c.settle();
          await c.waitFor(
            () => find.byType(PersonalNotesSidebar).evaluate().isNotEmpty,
            'notes pane',
          );
          await c.settle();
        }
        final s = _state(c);
        _firstVisible = s == null || s.visibleIndices.isEmpty
            ? -1
            : s.visibleIndices.first;
      },
      act: (c) async {
        final reader = find.byType(CombinedView).first;
        final rect = c.tester.getRect(reader);
        final at = Offset(rect.left + rect.width * 0.5, rect.center.dy);
        final pointer = TestPointer(7, PointerDeviceKind.mouse);
        await c.tester.sendEventToBinding(pointer.hover(at));
        await c.tester.sendEventToBinding(pointer.scroll(const Offset(0, 400)));
      },
      expect: (c) {
        final s = _state(c);
        return s != null &&
                s.visibleIndices.isNotEmpty &&
                s.visibleIndices.first != _firstVisible
            ? find.byType(PersonalNotesSidebar)
            : find.byKey(const ValueKey('never'));
      },
    ),
    ProbeAction(
      'print dialog open',
      setup: (c) async {
        await ex.book(c);
        await c.waitFor(
          () => find.byTooltip('עוד פעולות').evaluate().isNotEmpty,
          'reader toolbar',
        );
        await c.settle();
        await c.tap(find.byTooltip('עוד פעולות').last);
        await c.settle();
        await c.waitFor(
          () => find.text('הדפסה').evaluate().isNotEmpty,
          'overflow menu',
        );
      },
      act: (c) => c.tap(find.text('הדפסה').last),
      expect: (c) => find.descendant(
        of: find.byType(PrintingScreen),
        matching: find.byType(RawImage),
      ),
      reset: (c) => ex.closeDialog(c, find.byType(PrintingScreen)),
    ),
  ]);
}
