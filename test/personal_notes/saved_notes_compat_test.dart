/// הערות שנשמרו בגרסאות קודמות, במסדים ישנים ובכתב מחוץ למישור הבסיסי:
/// אחרי העדכון הן נשארות במקומן, והעריכה אינה מקצרת אותן.
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/attached_libraries/models/attached_library.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_registry.dart';
import 'package:otzaria/book_common/text_anchor/anchor_letters.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/services/personal_notes_service.dart';
import 'package:otzaria/personal_notes/storage/personal_notes_database.dart';
import 'package:otzaria/personal_notes/utils/note_location_edit.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../book_common/text_anchor/random_updates_model.dart' show FakeNotesDb;
import '../helpers/seforim_fixture_db.dart';
import '../test_helpers/memory_cache_provider.dart';

const _key = 'בדיקה';
const _lines = [
  'מבוא לספר',
  'ראשית הדברים נקודת העניין וסיום הפסקה',
  'המשך הדברים בפסקה השנייה של הטווח',
  'סיום הספר',
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeNotesDb db;
  late PersonalNotesService service;
  setUp(() {
    db = FakeNotesDb();
    service = PersonalNotesService(database: db);
  });

  Future<PersonalNote> save(int first, int last) async {
    final note = await service.createNote(
      bookId: _key,
      bookContent: _lines.join('\n'),
      lineNumber: first,
      endLineNumber: last,
      content: 'הערה',
      contentPlain: 'הערה',
      contentFormat: PersonalNoteContentFormat.plain,
    );
    return db.rows[note.id] = note.withoutEvidence();
  }

  Future<PersonalNote> load(List<String> lines) async =>
      (await service.loadNotes(
        bookId: _key,
        bookContent: lines.join('\n'),
      )).single;

  group('טווח שורות מגרסה קודמת', () {
    test('נשאר כולו כשהספר לא השתנה', () async {
      final saved = await save(2, 3);
      for (var i = 0; i < 2; i++) {
        final shown = await load(_lines);
        expect((shown.lineNumber, shown.endLineNumber), (2, 3));
        expect(shown.hasLocation, isTrue);
      }
      expect(db.rows[saved.id]!.withoutEvidence(), saved);
      expect(db.rows[saved.id]!.evidence!.span, 2);
    });

    test('זז כולו עם השורה הראשונה שלו, וחוזר', () async {
      await save(2, 3);
      final moved = await load(['נוסף', ..._lines]);
      expect((moved.lineNumber, moved.endLineNumber), (3, 4));
      final back = await load(_lines);
      expect((back.lineNumber, back.endLineNumber), (2, 3));
    });

    test('נשאר כשתחילת הכותרת שלו חוזרת בספר', () async {
      final lines = [..._lines, _lines[1], 'שורה אחרת'];
      final saved = await save(2, 3);
      db.rows[saved.id] = saved;
      final shown = await load(lines);
      expect((shown.lineNumber, shown.endLineNumber), (2, 3));
    });

    test('שאינו נכנס בספר מחכה, עם השורות שנשמרו לו', () async {
      final saved = await save(2, 4);
      final shown = await load(_lines.sublist(0, 3));
      expect(shown.hasLocation, isFalse);
      expect((await load(_lines)).endLineNumber, saved.endLineNumber);
    });
  });

  test('שינוי מיקום של טווח שומר את מספר השורות שלו', () async {
    final note = await save(2, 3);
    final moved = await service.moveNote(
      bookId: _key,
      bookContent: _lines.join('\n'),
      noteId: note.id,
      lineNumber: 3,
    );
    expect((moved.lineNumber, moved.endLineNumber), (3, 4));
  });

  test('טווח בלי מיקום נפתח לעריכה על כל השורות שנשמרו לו', () async {
    final note = await save(2, 3);
    final missing = note.copyWith(
      status: PersonalNoteStatus.missing,
      clearLineNumber: true,
      lastKnownLineNumber: 2,
    );
    final edit = NoteLocationEdit.of(missing, _lines)!;
    expect(edit.range.start.paragraph, 1);
    expect(edit.range.end.paragraph, 2);
    expect(edit.changed, isTrue);
  });

  group('אותיות מחוץ למישור הבסיסי', () {
    // 𐤁𐤓𐤀𐤔𐤉𐤕 𐤁𐤓𐤀
    const first = '\u{10901}\u{10913}\u{10900}\u{10914}\u{10909}\u{10915}';
    const second = '\u{10901}\u{10913}\u{10900}';

    test('כל מילה נשארת שלמה', () {
      expect(AnchorLetters.ofText('$first אמר $second').words(), [
        first,
        'אמר',
        second,
      ]);
    });

    test('הערה על שורה כזו נשארת אחרי עריכת מילה אחת', () async {
      final lines = ['מבוא', '$first $second אלהים את השמים ואת', 'סוף'];
      await service.createNote(
        bookId: _key,
        bookContent: lines.join('\n'),
        lineNumber: 2,
        content: 'הערה',
        contentPlain: 'הערה',
        contentFormat: PersonalNoteContentFormat.plain,
      );
      final shown = await load([
        'מבוא',
        '$first $second אלהים את השמים וגם',
        'סוף',
      ]);
      expect(shown.lineNumber, 2);
    });
  });

  test('ספר גדול: המיקום מחושב בלי לעצור את הממשק', () async {
    final lines = [
      for (var i = 0; i < 20000; i++) 'שורה מספר $i עם עוד כמה מילים בספר',
    ];
    for (var i = 0; i < 20; i++) {
      await service.createNote(
        bookId: _key,
        bookContent: lines.join('\n'),
        lineNumber: 1 + i * 900,
        content: 'הערה',
        contentPlain: 'הערה',
        contentFormat: PersonalNoteContentFormat.plain,
        selectedText: 'מספר ${i * 900}',
        requireWordAnchor: true,
      );
    }
    final content = ['הקדמה', ...lines].join('\n');
    var turns = 0;
    final timer = Timer.periodic(Duration.zero, (_) => turns++);
    final notes = await service.loadNotes(bookId: _key, bookContent: content);
    timer.cancel();
    expect(notes.map((note) => note.lineNumber), [
      for (var i = 0; i < 20; i++) 2 + i * 900,
    ]);
    // חישוב באותו isolate היה מסתיים לפני שהלולאה מתפנה.
    expect(turns, greaterThan(3));
  });

  group('מסד מצורף ישן', () {
    late Directory dir;
    late AttachedLibraryRegistry registry;
    final previous = AttachedLibraryRegistry.instance;
    setUp(() async {
      dir = await Directory.systemTemp.createTemp('notes-attached-');
      await Settings.init(cacheProvider: MemoryCacheProvider());
      AppPaths.debugOverrideDataRootPath('${dir.path}/data');
      registry = AttachedLibraryRegistry(idleTimeout: null);
      AttachedLibraryRegistry.instance = registry;
    });
    tearDown(() async {
      AttachedLibraryRegistry.instance = previous;
      await registry.closeAll();
      await PersonalNotesDatabase.instance.close();
      AppPaths.debugOverrideDataRootPath(null);
      await dir.delete(recursive: true);
    });

    for (final variant in [
      SeforimFixtureVariant.minimal,
      SeforimFixtureVariant.full,
      SeforimFixtureVariant.missingCategory,
    ]) {
      test('בלי fileType (${variant.name}): ההערות נשארות בספר', () async {
        registry.update([
          AttachedLibrary(
            slug: 'old',
            displayName: 'מסד ישן',
            path: SeforimFixtureDb.create(dir, variant),
            addedAt: DateTime(2026),
          ),
        ]);
        final key = personalNotesBookKeyFor(
          SeforimFixtureIds.bereshitTitle,
          BookSource.attached('old'),
        );
        final repository = PersonalNotesRepository();
        final note = await repository.createNote(
          bookId: key,
          lineNumber: 1,
          content: 'הערה',
          contentPlain: 'הערה',
          contentFormat: PersonalNoteContentFormat.plain,
        );
        expect((await repository.loadNotes(key)).single.lineNumber, 1);
        // הערה שנשמרה בגרסה קודמת, בלי ראיות.
        final raw = await PersonalNotesDatabase.instance.database;
        raw.execute('UPDATE personal_notes SET anchor_evidence = NULL');
        await PersonalNotesDatabase.instance.close();
        final old = (await repository.loadNotes(key)).single;
        expect(old.withheld, isNull);
        expect(old.lineNumber, note.lineNumber);
      });
    }
  });
}
