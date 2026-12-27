import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/utils/reading_position.dart';
import 'package:otzaria/text_display/text_display_exports.dart';

import '../../test_helpers/memory_cache_provider.dart';

const _commentator = 'מגן אברהם על ספר בדיקה';
const _otherCommentator = 'טורי זהב על ספר בדיקה';

/// ספר שבשורה [anchoredLine] יש ציון מפרש (עוגן-מילה), כמו בשולחן ערוך.
/// רשימת המפרשים והקישורים נטענות מהמסד, אחרי התוכן.
class _Repository extends TextBookRepository {
  _Repository({
    required this.anchoredLine,
    this.commentatorsDelay = const Duration(milliseconds: 40),
    this.failSelectedLinks = false,
    this.noCommentators = false,
    this.anchorQuery,
    this.unfilteredLinks,
    this.contentGate,
  }) : super(fileSystem: FileSystemData.instance);

  final int anchoredLine;
  final Duration commentatorsDelay;

  /// כשל רק בטעינת הקישורים של המפרשים שנבחרו (הטעינה האמיתית).
  final bool failSelectedLinks;
  final bool noCommentators;
  final Future<Set<int>> Function()? anchorQuery;
  final Future<List<Link>> Function()? unfilteredLinks;

  /// התוכן נטען רק כשהוא מסתיים.
  final Future<void>? contentGate;

  /// מספר השליפות של רשימת המפרשים.
  var commentatorsRequests = 0;

  /// היעדים שבהם נטענו הקישורים, לפי הסדר.
  final linkRequests = <List<String>?>[];

  final _lines = List.generate(400, (i) => 'שורה $i');

  @override
  Future<String> getBookContent(TextBook book) async {
    await contentGate;
    return _lines.join('\n');
  }

  @override
  Future<BookContentRange?> getBookContentRange(
    TextBook book, {
    required int startLine,
    required int endLine,
    int? maxChars,
    bool budgetFromEnd = false,
  }) async {
    await contentGate;
    final start = startLine.clamp(0, _lines.length - 1);
    final end = endLine.clamp(start, _lines.length - 1);
    return BookContentRange(
      startLine: start,
      endLine: end,
      totalLines: _lines.length,
      lines: _lines.sublist(start, end + 1),
    );
  }

  @override
  Future<List<TocEntry>> getTableOfContents(TextBook book) async => const [];

  @override
  Future<({List<CommentatorInfo> commentators, Set<String> rare})>
  getCommentatorsDetailed(TextBook book) async {
    commentatorsRequests++;
    await Future<void>.delayed(commentatorsDelay);
    return (
      commentators: noCommentators
          ? const <CommentatorInfo>[]
          : const [
              CommentatorInfo(title: _commentator),
              CommentatorInfo(title: _otherCommentator),
            ],
      rare: const <String>{},
    );
  }

  @override
  Future<Set<int>> getBookAnchorLinesInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
  }) =>
      anchorQuery?.call() ??
      super.getBookAnchorLinesInRange(
        book,
        startIndex: startIndex,
        endIndex: endIndex,
      );

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async {
    linkRequests.add(targetBookTitles?.toList());
    if (targetBookTitles?.isEmpty == true && unfilteredLinks != null) {
      return unfilteredLinks!();
    }
    await Future<void>.delayed(const Duration(milliseconds: 20));
    if (failSelectedLinks && targetBookTitles != null) {
      throw StateError('links db closed');
    }
    final wanted =
        targetBookTitles == null || targetBookTitles.contains(_commentator);
    if (!wanted || anchoredLine < startIndex || anchoredLine > endIndex) {
      return const [];
    }
    return [
      Link(
        heRef: '$_commentator, א',
        index1: anchoredLine + 1,
        path2: _commentator,
        index2: 1,
        connectionType: 'commentary',
        anchorStart: 2,
        anchorLabel: 'א',
      ),
    ];
  }
}

bool _hasAnchorMarker(TextBookLoaded state, int line) =>
    state.bodyAnchorLinksAt(line).isNotEmpty;

ValueNotifier<ReadingPosition?> _readingPosition() {
  final position = ValueNotifier<ReadingPosition?>(null);
  addTearDown(position.dispose);
  return position;
}

TextBookBloc _open(
  _Repository repository, {
  required int index,
  bool isReader = true,
  bool showPageShapeView = false,
  List<String>? commentators,
  String title = 'ספר בדיקה',
}) {
  final book = TextBook(title: title, source: BookSource.user);
  final bloc = TextBookBloc(
    repository: repository,
    initialState: TextBookInitial.named(
      book,
      index,
      false,
      commentators ?? const [],
      hasExplicitCommentators: commentators != null,
      showPageShapeView: showPageShapeView,
    ),
    readingPosition: isReader ? _readingPosition() : null,
  );
  bloc.add(
    const LoadContent(
      fontSize: 20,
      showSplitView: false,
      removeNikud: false,
      loadCommentators: true,
    ),
  );
  return bloc;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  test('פתיחת ספר עם ציוני מפרשים: הטקסט מוצג פעם אחת, כבר עם הציונים '
      '(issue #6610)', () async {
    final repository = _Repository(anchoredLine: 10);
    final shownStates = <TextBookLoaded>[];
    final done = Completer<void>();
    final book = TextBook(title: 'ספר בדיקה', source: BookSource.user);
    final bloc = TextBookBloc(
      repository: repository,
      initialState: TextBookInitial.named(book, 10, false, const []),
      readingPosition: _readingPosition(),
    );
    addTearDown(bloc.close);
    final sub = bloc.stream.listen((state) {
      if (state is! TextBookLoaded) return;
      // כל עוד הקורא ממתין לקישורים הראשונים, הטקסט אינו מוצג למשתמש.
      if (!state.awaitingInitialLinks) shownStates.add(state);
      if (!done.isCompleted && _hasAnchorMarker(state, 10)) done.complete();
    });
    addTearDown(sub.cancel);
    bloc.add(
      const LoadContent(
        fontSize: 20,
        showSplitView: false,
        removeNikud: false,
        loadCommentators: true,
      ),
    );

    await done.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () => fail('ציון המפרש לא נטען כלל'),
    );
    expect(shownStates, isNotEmpty, reason: 'הטקסט לא הוצג כלל');
    expect(shownStates.first.content[10], 'שורה 10');
    expect(
      _hasAnchorMarker(shownStates.first, 10),
      isTrue,
      reason:
          'הטקסט הוצג בלי ציוני המפרשים, ורגע אחר כך נבנה מחדש עם הציונים '
          'והשורות זזו (issue #6610)',
    );
  });

  test('פתיחה בצורת הדף: הטקסט הראשי מוצג פעם אחת, כבר עם ציוני המפרשים, '
      'בלי לחכות לגבול ההמתנה (issue #8176)', () async {
    // מגן אברהם מוצג בטור של צורת הדף בלבד, ולא ברשימת המפרשים הפעילים.
    await Settings.setValue<String>(
      'page_shape_book_ספר בדיקה',
      'left|$_commentator||right|null||bottom|null||bottomRight|null',
    );
    addTearDown(
      () => Settings.setValue<String?>('page_shape_book_ספר בדיקה', null),
    );
    final shownStates = <TextBookLoaded>[];
    final opened = Stopwatch()..start();
    Duration? shownAfter;
    final bloc = _open(
      _Repository(anchoredLine: 10),
      index: 10,
      showPageShapeView: true,
      commentators: const [_otherCommentator],
    );
    addTearDown(bloc.close);
    final shown = Completer<void>();
    final sub = bloc.stream.listen((state) {
      if (state is! TextBookLoaded || state.awaitingInitialLinks) return;
      shownStates.add(state);
      shownAfter ??= opened.elapsed;
      if (!shown.isCompleted) shown.complete();
    });
    addTearDown(sub.cancel);

    await shown.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () => fail('הטקסט לא הוצג כלל'),
    );
    final first = shownStates.first;
    expect(first.showPageShapeView, isTrue);
    expect(first.activeCommentators, isNot(contains(_commentator)));
    expect(
      _hasAnchorMarker(first, 10),
      isTrue,
      reason:
          'צורת הדף הציגה את הטקסט בלי ציוני המפרשים, ושנייה אחר כך בנתה '
          'אותו מחדש עם הציונים והשורות זזו (issue #8176)',
    );
    expect(
      shownAfter,
      lessThan(const Duration(milliseconds: 1500)),
      reason:
          'הציונים של מפרש שמוצג רק בטור הגיעו, אבל הטקסט נשאר מוסתר עד '
          'גבול ההמתנה (3 שניות)',
    );
  });

  test('פתיחה בצורת הדף: אין בקשת קישורים בלי יעדים לפני שרשימת המפרשים '
      'נטענת, והבקשה של הבחירה שהוכרעה אינה ממתינה לה (issue #8176)', () async {
    // אין מפרשים בחלונית: טור צורת הדף נקבע רק מרשימת המפרשים, שנטענת לאט.
    await Settings.setValue<String>(
      'page_shape_book_ספר בדיקה',
      'left|$_commentator||right|null||bottom|null||bottomRight|null',
    );
    addTearDown(
      () => Settings.setValue<String?>('page_shape_book_ספר בדיקה', null),
    );
    final repository = _Repository(
      anchoredLine: 10,
      commentatorsDelay: const Duration(milliseconds: 200),
    );
    final bloc = _open(
      repository,
      index: 10,
      showPageShapeView: true,
      commentators: const [],
    );
    addTearDown(bloc.close);
    final shown = Completer<TextBookLoaded>();
    var reported = false;
    final sub = bloc.stream.listen((state) {
      if (state is! TextBookLoaded) return;
      if (!reported) {
        reported = true;
        bloc.add(const UpdateVisibleIndecies([10, 11, 12]));
      }
      if (!state.awaitingInitialLinks && !shown.isCompleted) {
        shown.complete(state);
      }
    });
    addTearDown(sub.cancel);

    final first = await shown.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () => fail('הטקסט לא הוצג כלל'),
    );
    expect(_hasAnchorMarker(first, 10), isTrue);
    // null — שאילתת העוגנים (כל היעדים), ולא בקשת הקישורים של הקורא.
    expect(
      repository.linkRequests.whereType<List<String>>(),
      everyElement(isNotEmpty),
      reason:
          'הבקשה הראשונה יצאה בלי יעדים לפני שטורי צורת הדף נקבעו, והבקשה של '
          'הבחירה שהוכרעה חיכתה לה',
    );
  });

  test('רשימת המפרשים נשלפת במקביל לתוכן הספר, ולא אחרי ההצגה, ופעם אחת '
      '(issue #8176)', () async {
    final content = Completer<void>();
    addTearDown(() {
      if (!content.isCompleted) content.complete();
    });
    final repository = _Repository(
      anchoredLine: 10,
      contentGate: content.future,
    );
    // ספר אחר: התוכן של 'ספר בדיקה' כבר במטמון מבדיקות קודמות.
    final bloc = _open(
      repository,
      index: 10,
      showPageShapeView: true,
      title: 'ספר בדיקה לרשימת המפרשים',
    );
    addTearDown(bloc.close);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(bloc.state, isNot(isA<TextBookLoaded>()));
    expect(
      repository.commentatorsRequests,
      1,
      reason: 'רשימת המפרשים נשלפת רק אחרי שהתוכן נטען והספר הוצג',
    );

    content.complete();
    await bloc.stream
        .firstWhere((s) => s is TextBookLoaded && s.commentatorsLoaded)
        .timeout(const Duration(seconds: 10));
    expect(repository.commentatorsRequests, 1);
  });

  test('שאילתת עוגנים איטית אינה מעכבת את פתיחת הספר: כשאין ציונים בשורות '
      'הנראות, הטקסט מוצג כשהקישורים נטענים (issue #8176)', () async {
    for (final pageShape in [false, true]) {
      final queryResult = Completer<Set<int>>();
      addTearDown(() {
        if (!queryResult.isCompleted) queryResult.complete(const {});
      });
      // הציון היחיד רחוק מנקודת הפתיחה; השאילתה עונה רק אחרי 2.5 שניות.
      final repository = _Repository(
        anchoredLine: 390,
        anchorQuery: () => queryResult.future,
      );
      Timer(const Duration(milliseconds: 2500), () {
        if (!queryResult.isCompleted) queryResult.complete(const {});
      });
      final bloc = _open(repository, index: 0, showPageShapeView: pageShape);
      addTearDown(bloc.close);
      final first = bloc.stream
          .where((s) => s is TextBookLoaded)
          .cast<TextBookLoaded>()
          .first;
      final shown = bloc.stream
          .where((s) => s is TextBookLoaded && !s.awaitingInitialLinks)
          .first;
      await first.timeout(
        const Duration(milliseconds: 1000),
        onTimeout: () => fail(
          'pageShape=$pageShape: פתיחת הספר המתינה לשאילתת העוגנים',
        ),
      );
      bloc.add(const UpdateVisibleIndecies([0, 1, 2, 3, 4, 5]));
      await shown.timeout(
        const Duration(milliseconds: 1500),
        onTimeout: () => fail(
          'pageShape=$pageShape: הטקסט נשאר מוסתר עד תשובת שאילתת העוגנים',
        ),
      );
    }
  });

  test('שאילתת עוגנים איטית שמוצאת ציון בשורות הנראות: ההמתנה נמשכת עד '
      'שהקישורים מוחלים (issue #8176)', () async {
    final queryResult = Completer<Set<int>>();
    final repository = _Repository(
      anchoredLine: 10,
      anchorQuery: () => queryResult.future,
    );
    final bloc = _open(repository, index: 10, showPageShapeView: true);
    addTearDown(bloc.close);
    final shownStates = <TextBookLoaded>[];
    final sub = bloc.stream.listen((s) {
      if (s is TextBookLoaded && !s.awaitingInitialLinks) shownStates.add(s);
    });
    addTearDown(sub.cancel);
    await bloc.stream
        .where((s) => s is TextBookLoaded)
        .first
        .timeout(const Duration(seconds: 1));
    // הקורא מדווח שורות נראות לפני תשובת השאילתה.
    bloc.add(const UpdateVisibleIndecies([9, 10, 11]));
    await Future<void>.delayed(const Duration(milliseconds: 50));
    queryResult.complete({10});
    await Future<void>.delayed(const Duration(milliseconds: 600));
    expect(shownStates, isNotEmpty, reason: 'הטקסט לא הוצג');
    expect(
      _hasAnchorMarker(shownStates.first, 10),
      isTrue,
      reason: 'הטקסט הוצג לפני שציוני השורות הנראות נטענו',
    );
  });

  test('צורת הדף: ספר בלי מפרשים או כשל בקישורים אינם ממתינים לגבול ההמתנה '
      '(issue #8176)', () async {
    for (final repository in [
      _Repository(anchoredLine: 10, noCommentators: true),
      _Repository(anchoredLine: 10, failSelectedLinks: true),
    ]) {
      final bloc = _open(repository, index: 10, showPageShapeView: true);
      addTearDown(bloc.close);
      await bloc.stream
          .where((s) => s is TextBookLoaded && !s.awaitingInitialLinks)
          .first
          .timeout(
            const Duration(milliseconds: 1500),
            onTimeout: () => fail('צורת הדף נשארה מוסתרת עד גבול ההמתנה'),
          );
    }
  });

  test('ציונים שמוסתרים רק בצורת הדף: אין המתנה בצורת הדף, ויש בתצוגה הרגילה '
      '(issue #8176)', () async {
    final settings = SettingsRepository();
    final original = settings.loadTextDisplayPolicy();
    addTearDown(() => settings.updateTextDisplayPolicy(original));
    await settings.updateTextDisplayPolicy(
      original.merged(
        TextDisplayBookClass.general,
        const TextDisplaySlot(
          target: TextTarget.body,
          view: TextView.pageShape,
          channel: TextChannel.display,
        ),
        const TextDisplayPatch(anchorMarkers: MarkVisibility.hide),
      ),
    );
    for (final pageShape in [true, false]) {
      final bloc = _open(
        _Repository(anchoredLine: 10),
        index: 10,
        showPageShapeView: pageShape,
      );
      addTearDown(bloc.close);
      final first = await bloc.stream
          .where((state) => state is TextBookLoaded)
          .cast<TextBookLoaded>()
          .first;
      expect(
        first.awaitingInitialLinks,
        !pageShape,
        reason: 'pageShape=$pageShape',
      );
    }
  });

  test('טאב שברירת המחדל של הדף הקבוע בו עוד לא הוכרעה (כל פתיחה רגילה '
      'מהספרייה) ממתין לציונים כמו כל קורא רגיל (issue #6610)', () async {
    final book = TextBook(title: 'ספר בדיקה', source: BookSource.user);
    final bloc = TextBookBloc(
      repository: _Repository(anchoredLine: 10),
      initialState: TextBookInitial.named(
        book,
        10,
        false,
        const [],
        resolveFixedPageDefault: true,
      ),
      readingPosition: _readingPosition(),
    );
    addTearDown(bloc.close);
    bloc.add(
      const LoadContent(
        fontSize: 20,
        showSplitView: false,
        removeNikud: false,
        loadCommentators: true,
      ),
    );

    final first = await bloc.stream
        .where((s) => s is TextBookLoaded)
        .cast<TextBookLoaded>()
        .first
        .timeout(const Duration(seconds: 10));
    expect(first.isPagedView, isFalse);
    expect(
      first.awaitingInitialLinks,
      isTrue,
      reason: 'הטקסט מוצג בלי הציונים וקופץ כשהם מגיעים',
    );
  });

  test('קישורים שנטענו לפני שבחירת המפרשים הסופית ידועה אינם מסיימים את '
      'ההמתנה (issue #6610)', () async {
    // רשימת המפרשים איטית; בינתיים הקורא מדווח שורות נראות, וזה מפעיל טעינת
    // קישורים בלי יעדים — תשובה מוקדמת, בלי הציון.
    final repository = _Repository(
      anchoredLine: 10,
      commentatorsDelay: const Duration(milliseconds: 300),
    );
    final bloc = _open(repository, index: 10);
    addTearDown(bloc.close);

    final shownStates = <TextBookLoaded>[];
    final done = Completer<void>();
    var reported = false;
    final sub = bloc.stream.listen((state) {
      if (state is! TextBookLoaded) return;
      if (!reported) {
        reported = true;
        bloc.add(const UpdateVisibleIndecies([10, 11, 12]));
      }
      if (!state.awaitingInitialLinks) shownStates.add(state);
      if (!done.isCompleted && _hasAnchorMarker(state, 10)) done.complete();
    });
    addTearDown(sub.cancel);

    await done.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () => fail('ציון המפרש לא נטען כלל'),
    );
    expect(
      repository.linkRequests.any((targets) => targets?.isEmpty ?? false),
      isTrue,
      reason: 'התרחיש דורש טעינה מוקדמת בלי יעדים',
    );
    expect(shownStates, isNotEmpty);
    expect(
      _hasAnchorMarker(shownStates.first, 10),
      isTrue,
      reason: 'הקורא נחשף לפי התשובה המוקדמת, לפני בחירת המפרשים הסופית',
    );
  });

  test(
    'אין ציונים בשורות הפתיחה: הקורא מוצג כשהשאילתה עונה, בלי לחכות '
    'לקישורים (issue #6610)',
    () async {
      // הציון היחיד רחוק מנקודת הפתיחה. הפתיחה אינה ממתינה לשאילתת העוגנים
      // (issue #8176), ולכן הקורא מוסתר רק עד תשובתה; רשימת המפרשים האיטית
      // מבטיחה שהקישורים אינם אלה שחושפים אותו.
      final repository = _Repository(
        anchoredLine: 390,
        commentatorsDelay: const Duration(seconds: 2),
      );
      final bloc = _open(repository, index: 0);
      addTearDown(bloc.close);

      await bloc.stream
          .where((s) => s is TextBookLoaded && !s.awaitingInitialLinks)
          .first
          .timeout(
            const Duration(milliseconds: 500),
            onTimeout: () => fail('ספר בלי ציונים בשורות הנראות מוסתר לשווא'),
          );
    },
  );

  test('השורות הנראות בפועל בלי ציונים: ההמתנה מסתיימת מיד, בלי לחכות '
      'לקישורים (issue #6610)', () async {
    // ציון קרוב לפתיחה (בטווח הסיכום) אבל לא בשורות שהקורא מדווח כנראות.
    final repository = _Repository(
      anchoredLine: 60,
      commentatorsDelay: const Duration(seconds: 1),
    );
    final bloc = _open(repository, index: 0);
    addTearDown(bloc.close);

    final first = await bloc.stream
        .where((s) => s is TextBookLoaded)
        .cast<TextBookLoaded>()
        .first
        .timeout(const Duration(seconds: 10));
    expect(first.awaitingInitialLinks, isTrue);

    final shown = bloc.stream
        .where((s) => s is TextBookLoaded && !s.awaitingInitialLinks)
        .first;
    bloc.add(const UpdateVisibleIndecies([0, 1, 2, 3, 4, 5]));
    await shown.timeout(
      const Duration(milliseconds: 500),
      onTimeout: () => fail('הקורא המתין לשורות שאינן נראות'),
    );
  });

  test('כשל בטעינת הקישורים לא משאיר את הקורא מוסתר (issue #6610)', () async {
    final repository = _Repository(anchoredLine: 10, failSelectedLinks: true);
    final bloc = _open(repository, index: 10);
    addTearDown(bloc.close);

    final first = await bloc.stream
        .where((s) => s is TextBookLoaded)
        .cast<TextBookLoaded>()
        .first
        .timeout(const Duration(seconds: 10));
    expect(first.awaitingInitialLinks, isTrue);
    // מתחת לגבול ההמתנה (3 שניות): הכשל עצמו מציג את הטקסט.
    await bloc.stream
        .where((s) => s is TextBookLoaded && !s.awaitingInitialLinks)
        .first
        .timeout(
          const Duration(milliseconds: 1500),
          onTimeout: () => fail('הקורא נשאר מוסתר אחרי כשל בטעינת הקישורים'),
        );
  });

  test('ספר בלי מפרשים מוצג בלי להמתין לגבול ההמתנה (issue #6610)', () async {
    final repository = _Repository(anchoredLine: 10, noCommentators: true);
    final bloc = _open(repository, index: 10);
    addTearDown(bloc.close);

    await bloc.stream
        .where((s) => s is TextBookLoaded && !s.awaitingInitialLinks)
        .first
        .timeout(
          const Duration(milliseconds: 1500),
          onTimeout: () => fail('ספר בלי מפרשים המתין לגבול ההמתנה'),
        );
  });

  test('אין שאילתת עוגנים כשהציונים מוסתרים', () async {
    final settings = SettingsRepository();
    final original = settings.loadTextDisplayPolicy();
    addTearDown(() => settings.updateTextDisplayPolicy(original));
    await settings.updateTextDisplayPolicy(
      original.merged(
        TextDisplayBookClass.general,
        TextDisplaySlot.root,
        const TextDisplayPatch(anchorMarkers: MarkVisibility.hide),
      ),
    );
    final repository = _Repository(anchoredLine: 10);
    final bloc = _open(repository, index: 10);
    addTearDown(bloc.close);

    final first = await bloc.stream
        .where((state) => state is TextBookLoaded)
        .cast<TextBookLoaded>()
        .first;
    expect(first.awaitingInitialLinks, isFalse);
    expect(repository.linkRequests, isNot(contains(null)));
  });

  test('אין שאילתת עוגנים בטאב המפרשים העצמאי', () async {
    final repository = _Repository(anchoredLine: 10);
    final bloc = _open(repository, index: 10, isReader: false);
    addTearDown(bloc.close);

    final first = await bloc.stream
        .where((state) => state is TextBookLoaded)
        .cast<TextBookLoaded>()
        .first;
    expect(first.awaitingInitialLinks, isFalse);
    expect(repository.linkRequests, isNot(contains(null)));
  });

  test('סגירה בזמן שאילתת העוגנים אינה יוצרת טיימר כיסוי', () async {
    final queryStarted = Completer<void>();
    final queryResult = Completer<Set<int>>();
    final startedTimers = <Duration>[];
    final repository = _Repository(
      anchoredLine: 10,
      anchorQuery: () {
        queryStarted.complete();
        return queryResult.future;
      },
    );

    await runZoned(
      () async {
        final bloc = _open(repository, index: 10);
        await queryStarted.future;
        await bloc.close();
        startedTimers.clear();
        queryResult.complete({10});
        await Future<void>.delayed(Duration.zero);
        expect(
          startedTimers.where((duration) => duration > Duration.zero),
          isEmpty,
        );
      },
      zoneSpecification: ZoneSpecification(
        createTimer: (self, parent, zone, duration, callback) {
          startedTimers.add(duration);
          return parent.createTimer(zone, duration, callback);
        },
      ),
    );
  });

  test('תשובה שכבר נמצאת במטמון נחשפת אחרי החלת הקישורים', () async {
    final queryStarted = Completer<void>();
    final queryResult = Completer<List<Link>>();
    final repository = _Repository(
      anchoredLine: 10,
      noCommentators: true,
      commentatorsDelay: const Duration(seconds: 30),
      unfilteredLinks: () {
        queryStarted.complete();
        return queryResult.future;
      },
    );
    final bloc = _open(repository, index: 10);
    addTearDown(bloc.close);

    await bloc.stream
        .where((state) => state is TextBookLoaded)
        .cast<TextBookLoaded>()
        .first;
    bloc.add(const UpdateVisibleIndecies([10, 11]));
    await queryStarted.future;
    final selected = bloc.stream
        .where((state) => state is TextBookLoaded)
        .cast<TextBookLoaded>()
        .firstWhere((state) => state.hasExplicitCommentators);
    bloc.add(const UpdateCommentators([]));
    await selected;
    final shown = bloc.stream
        .where((state) => state is TextBookLoaded)
        .cast<TextBookLoaded>()
        .firstWhere((state) => !state.awaitingInitialLinks);
    queryResult.complete([
      for (var i = 1; i <= 251; i++)
        Link(
          heRef: 'הפניה $i',
          index1: 11,
          path2: 'ספר מקושר',
          index2: i,
          connectionType: 'REFERENCE',
          anchorStart: i == 1 ? 2 : null,
        ),
    ]);
    expect(_hasAnchorMarker(await shown, 10), isTrue);
  });

  test('סגירת הקורא בזמן ההמתנה: שום טיימר אינו פועל אחרי הסגירה '
      '(issue #6610)', () async {
    final repository = _Repository(
      anchoredLine: 10,
      commentatorsDelay: const Duration(seconds: 30),
    );
    final bloc = _open(repository, index: 10);

    final first = await bloc.stream
        .where((s) => s is TextBookLoaded)
        .cast<TextBookLoaded>()
        .first
        .timeout(const Duration(seconds: 10));
    expect(first.awaitingInitialLinks, isTrue);
    await bloc.close();

    // אחרי גבול ההמתנה: טיימר שנשאר היה מוסיף אירוע ל-bloc סגור וזורק.
    await Future<void>.delayed(const Duration(milliseconds: 3300));
  });
}
