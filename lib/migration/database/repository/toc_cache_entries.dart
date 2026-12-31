part of 'seforim_repository.dart';

/// הסדר של `ORDER BY lineIndex, level, id` ואחריו מיון לפי segment. המיון
/// השני אינו יציב, ולכן חייב לרוץ על אותו קלט כדי לשמור על אותו סדר.
void _sortAltTocForBook<T>(
  List<T> entries, {
  required int Function(T, T) compareKeys,
  required int Function(T, T) compareSegments,
}) {
  entries.sort(compareKeys);
  entries.sort(compareSegments);
}

/// מה שחישוב טווח קטע צריך מכותרת: מיקומה ורמתה.
abstract interface class _TocSpan {
  int get segment;
  int get level;
}

/// ערך TOC מעובד שנשמר בקאש בזיכרון של [SeforimRepository].
class _CachedTocEntry implements _TocSpan {
  final int id;
  final String reference;
  @override
  final int segment;
  @override
  final int level;

  /// מזהה השורה הגלובלי ב-`line` table (או 0 אם לא ידוע).
  /// משמש לשאילתות segment-level כמו `link.sourceLineId`.
  final int dbLineId;

  /// טוקנים של הטקסט של ערך זה בלבד (ללא אבות) — לשימוש בחיפוש היררכי.
  final List<String> ownTokens;

  const _CachedTocEntry({
    required this.id,
    required this.reference,
    required this.segment,
    required this.level,
    required this.dbLineId,
    required this.ownTokens,
  });

  Map<String, dynamic> toMap() => {
    'reference': reference,
    'segment': segment,
    'level': level,
    'dbLineId': dbLineId,
  };
}

/// ספר של ערכי [AltTocIndexEntry] — אובייקט אחד לספר, משותף לכל ערכיו.
final class AltTocBook {
  const AltTocBook(this.id, this.title, this.orderIndex);

  final int id;
  final String title;
  final double orderIndex;
}

/// ערך AltToc של ספר. הנתיב וטוקניו נגזרים משרשרת [parent] ולא נשמרים בכל
/// ערך.
final class AltTocIndexEntry implements _TocSpan {
  AltTocIndexEntry({
    required this.id,
    required this.book,
    required this.parent,
    required this.text,
    required this.segment,
    required this.level,
    required this.dbLineId,
    required this.ownTokens,
    this.chapter,
  });

  /// `alt_toc_entry.id`.
  final int id;
  final AltTocBook book;
  final AltTocIndexEntry? parent;
  final String text;

  /// ה-`lineIndex` שאליו מנווטים; 0 כשהערך אינו מקושר לשורה.
  @override
  final int segment;
  @override
  final int level;

  /// `line.id` של השורה המקושרת, או 0.
  final int dbLineId;

  /// טוקני [text] המנורמלים; רשימה אחת לכל טקסט חוזר.
  final List<String> ownTokens;

  /// מספר הפרק מ-`alt_toc_entry_number`; כבר כלול ב-[ownTokens].
  final int? chapter;

  int? get _pathChapter => chapter ?? parent?._pathChapter;

  String get _path {
    final parentPath = parent?._path ?? '';
    return parentPath.isEmpty ? text : '$parentPath $text';
  }

  /// הנתיב המלא, יחסי לספר (בלי שם הספר), למשל "פרשת לך לך עליה ו".
  String get reference => text.isEmpty ? (parent?._path ?? '') : _path;

  List<String> get pathTokens => [...?parent?.pathTokens, ...ownTokens];

  Map<String, dynamic> toTocMap() => {
    'reference': reference,
    'segment': segment,
    'level': level,
    'dbLineId': dbLineId,
    'chapter': ?_pathChapter,
  };
}

/// מחרוזת אחת לכל טוקן חוזר ורשימה אחת לכל טקסט חוזר ("עליה א" בכל פרשה).
class _AltTocTokenPool {
  final Map<String, String> _strings = {};
  final Map<int, List<String>> _byTextId = {};

  List<String> ownTokens(int textId, String text) =>
      _byTextId[textId] ??= tokensOf(text);

  List<String> tokensOf(String text) => [
    for (final t in findRefHeadingTokens(text))
      _strings.putIfAbsent(t, () => t),
  ].toList(growable: false);
}

final _bareDafHeadingPattern = RegExp(r'^(?:תלמוד )?[א-ת]{1,3}([.:])$');

bool _isResponsaUnitHeading(List<String> tokens) {
  if (tokens.isEmpty) return false;
  bool isNumber(String token) =>
      int.tryParse(token) != null ||
      hebrewTokenAlternatives(token).any(readsAsHebrewNumber);

  if (responsaUnitWords.contains(tokens.first)) {
    return tokens.length == 1 ||
        isNumber(tokens[1]) ||
        findRefHeadingHasLetterThousands(tokens, word: true);
  }
  return tokens.length >= 2 &&
      responsaUnitWords.contains(tokens[1]) &&
      isNumber(tokens.first);
}

bool _isResponsaAppendix(List<String> tokens) =>
    const {'מפתח', 'מפתחות', 'המפתחות', 'הגהות'}.contains(tokens.firstOrNull) ||
    (tokens.length >= 2 && tokens[0] == 'לוח' && tokens[1] == 'המפתחות');

/// האם הספר [bookId] תחת קטגוריית השורש "שו"ת".
const _responsaBookSql = '''
  WITH RECURSIVE up(id, parentId, title) AS (
    SELECT c.id, c.parentId, c.title
    FROM category c JOIN book b ON b.categoryId = c.id
    WHERE b.id = ?
    UNION ALL
    SELECT c.id, c.parentId, c.title FROM category c JOIN up ON c.id = up.parentId
  )
  SELECT 1 FROM up WHERE up.parentId IS NULL AND up.title IN ('שו״ת', 'שו"ת')
  LIMIT 1
''';

/// קאש TOC לספר יחיד: רשימה שטוחה + מבנה היררכי לחיפוש.
class _TocBookCache {
  /// כל ערכי ה-TOC (ממוינים לפי segment).
  final List<_CachedTocEntry> all;

  /// ערכי שורש — ילדים ישירים של entry ברמה 0 (שם הספר).
  final List<_CachedTocEntry> rootEntries;

  /// מיפוי id → ילדים ישירים (ממוינים לפי segment).
  final Map<int, List<_CachedTocEntry>> childrenByParentId;

  /// ילדי כותרת שם הספר, כשהיא השורש היחיד של ה-TOC.
  final List<_CachedTocEntry> titleHeadingChildren;

  /// מילות השורש שקוצר בתצוגה; משותפות רק לספר שכל ערכיו תחת אותו שורש.
  final List<String> titleHeadingTokens;

  /// מספר הטוקנים של שם הספר שבראש כל `reference`.
  final int titleTokenCount;

  /// ספר שו"ת שאין בו כותרות "שאלה"/"תשובה": "תשובה קלג" בשאילתה היא
  /// "סימן קלג" שלו (שו"ת הרשב"א חלקים א-ג מול ד-ז, #8486).
  final bool unitAsSiman;
  final Set<String> responsaAppendices;

  /// כותרות דף בלי "דף" בשני העמודים ("ב." וגם "ב:") — ספר שבנוי מדפים, ולא
  /// סעיפים ממוספרים ("א.", "ב.").
  final bool hasBareDafHeadings;

  static const empty = _TocBookCache(
    all: [],
    rootEntries: [],
    childrenByParentId: {},
  );

  const _TocBookCache({
    required this.all,
    required this.rootEntries,
    required this.childrenByParentId,
    this.titleHeadingChildren = const [],
    this.hasBareDafHeadings = false,
    this.titleHeadingTokens = const [],
    this.titleTokenCount = 0,
    this.unitAsSiman = false,
    this.responsaAppendices = const {},
  });
}
