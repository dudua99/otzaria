part of 'seforim_repository.dart';

/// מפרשים ושורות קישור לתוצאת איתור מקורות, לפי טווח הקטע.
extension CommentatorsForReferenceRepository on SeforimRepository {
  /// מחזיר את שורות המפרשים הגולמיות עבור תוצאת איתור מקורות, מוכנות לעיבוד
  /// ב-`FindRefRepository` (dedupe, מיון דורות). כל row כולל `targetBookTitle`,
  /// `targetBookId` ו-`targetLineIndex` (המיקום המקביל הראשון בספר המפרש).
  ///
  /// אסטרטגיית הטווח:
  ///   - תוצאת כותרת/דף ([sourceLineId] > 0): כל המפרשים מ-[startLineIndex]
  ///     ועד הכותרת הבאה ברמה <= [level] (לא כולל) — כלומר כל תוכן הקטע,
  ///     כולל תת-כותרות (רמה עמוקה יותר), ללא קישורי הקטע הבא.
  ///   - תוצאת ספר ([sourceLineId] == 0): אם לספר יש יותר מכותרת פנימית אחת
  ///     מוחזר ריק — על המשתמש לבחור כותרת ספציפית. אחרת מוחזרים כל מפרשי
  ///     הספר (טווח מלא), כל אחד במיקומו הראשון.
  ///
  /// [isAltToc] בוחר את מבנה הכותרות שלפיו נחשב הגבול (TOC רגיל מול AltToc).
  Future<List<Map<String, dynamic>>> getCommentatorsForReference({
    required int bookId,
    required String bookTitle,
    required int sourceLineId,
    required int startLineIndex,
    required int level,
    bool isAltToc = false,
    bool isSourceLine = false,
  }) async {
    // גבול עליון "אינסופי" לטווח — אף ספר לא מתקרב ל-2 מיליון שורות.
    const maxLineIndex = 0x7fffffff;
    final int startIdx;
    final int endIdx;

    if (isSourceLine) {
      // שורת מקור מדויקת (פסוק/הלכה): רק המפרשים עליה, ולא עד הכותרת הבאה.
      startIdx = startLineIndex;
      endIdx = startLineIndex + 1;
    } else if (sourceLineId > 0) {
      // קטע ספציפי: מהכותרת ועד הכותרת הבאה ברמה <= level.
      final entries = isAltToc
          ? await _buildAltTocCacheForBook(bookId, bookTitle)
          : (await _buildTocCacheForBook(bookId, bookTitle)).all;
      startIdx = startLineIndex;
      endIdx = _nextHeadingLineIndex(entries, startLineIndex, level);
    } else {
      // תוצאת ספר: אם יש כותרות פנימיות — אין קטע נבחר, מחזירים ריק.
      // אחרת — כל הספר (ספר ללא TOC פנימי, כל מפרשיו רלוונטיים).
      // כותרת אחת אינה מחלקת את הספר (לרוב הכותרת עצמה); שתיים ומעלה כן.
      // ספירה ולא `level >= 2` — שולחן ערוך מחלק ל-698 סימנים ברמה 1, וכל
      // הספר נסרק (130 אלף קישורים, ~2 שניות) בכל הקלדה.
      final cached = _tocCache[bookId];
      final int tocCount;
      if (cached != null) {
        tocCount = cached.all.length;
      } else if (!(await _capabilities).hasToc) {
        tocCount = 0;
      } else {
        final db = await _database.database;
        tocCount = db
            .select(
              '''
              SELECT 1 FROM tocEntry t
              JOIN tocText tt ON tt.id = t.textId
              WHERE t.bookId = ? AND t.level != 0
              LIMIT 2
              ''',
              [bookId],
            )
            .length;
      }
      if (tocCount > 1) return const [];
      startIdx = 0;
      endIdx = maxLineIndex;
    }

    return _database.linkDao.selectCommentatorsByLineRange(
      bookId,
      startIdx,
      endIdx,
    );
  }

  /// מחזיר את כל **המפרשים על הקטע** שבו יושבת שורת מקור שרירותית [lineIndex]
  /// בספר [bookId] — לפיצ'ר "מפרשים נוספים על הדף". הקטע נקבע לפי הכותרת
  /// העמוקה ביותר שמכילה את השורה (segment <= lineIndex) ועד הכותרת הבאה ברמתה.
  /// [excludeBookId] הוא ספר המפרש הפתוח (מוחרג). כשלספר אין TOC — כל הספר.
  Future<List<Map<String, dynamic>>> getSiblingCommentaryLinkRowsForLine({
    required int bookId,
    required String bookTitle,
    required int lineIndex,
    required int excludeBookId,
    bool isAltToc = false,
  }) async {
    final entries = isAltToc
        ? await _buildAltTocCacheForBook(bookId, bookTitle)
        : (await _buildTocCacheForBook(bookId, bookTitle)).all;

    // הכותרת המכילה: העמוקה ביותר מבין אלו שה-segment שלהן <= lineIndex.
    _TocSpan? containing;
    for (final e in entries) {
      if (e.segment > lineIndex) continue;
      if (containing == null ||
          e.segment > containing.segment ||
          (e.segment == containing.segment && e.level > containing.level)) {
        containing = e;
      }
    }

    final startIdx = containing?.segment ?? 0;
    final endIdx = containing == null
        ? 0x7fffffff
        : _nextHeadingLineIndex(entries, startIdx, containing.level);

    return _database.linkDao.selectCommentaryLinksByLineRange(
      bookId,
      startIdx,
      endIdx,
      excludeBookId,
      lineIndex,
    );
  }

  /// מחזיר את ה-`segment` (=lineIndex) של ערך ה-TOC הבא **ברמה <= [level]**
  /// אחרי [afterLineIndex], או 0x7fffffff אם אין כזה (=עד סוף הספר).
  /// הכותרת הבאה באותה רמה או רדודה יותר חוסמת את הקטע, בעוד תת-כותרות
  /// (רמה עמוקה יותר) נכללות בו.
  int _nextHeadingLineIndex(
    List<_TocSpan> entries,
    int afterLineIndex,
    int level,
  ) {
    var end = 0x7fffffff;
    for (final e in entries) {
      if (e.level >= 1 &&
          e.level <= level &&
          e.segment > afterLineIndex &&
          e.segment < end) {
        end = e.segment;
      }
    }
    return end;
  }

  Future<List<(int, int)>> _dibburLocationRanges(
    int bookId,
    DibburLocation location,
  ) async {
    final ranges = <(int, int)>[];
    void addRanges(
      List<Map<String, dynamic>> matches,
      List<_TocSpan> entries,
    ) {
      final boundaries = <int, List<int>>{
        for (final match in matches)
          if (match['partialMatch'] != true) match['level'] as int: [],
      };
      for (final entry in entries) {
        for (final MapEntry(key: level, value: starts) in boundaries.entries) {
          if (entry.level <= level &&
              (starts.isEmpty || starts.last != entry.segment)) {
            starts.add(entry.segment);
          }
        }
      }
      for (final match in matches) {
        if (match['partialMatch'] == true) continue;
        final start = match['segment'] as int;
        final starts = boundaries[match['level']]!;
        var low = 0;
        var high = starts.length;
        while (low < high) {
          final middle = (low + high) ~/ 2;
          if (starts[middle] <= start) {
            low = middle + 1;
          } else {
            high = middle;
          }
        }
        final end = low == starts.length ? 0x7fffffff : starts[low];
        ranges.add((start, end));
      }
    }

    addRanges(
      await getTocEntriesForReference(
        bookId,
        location.bookTitle,
        queryTokens: location.keyTokens,
      ),
      (await _buildTocCacheForBook(bookId, location.bookTitle)).all,
    );
    if (ranges.isNotEmpty) return ranges;
    final altMatches = await getAltTocEntriesForReference(
      bookId,
      location.bookTitle,
      queryTokens: location.keyTokens,
    );
    if (altMatches.isNotEmpty) {
      final matched = {
        for (final match in altMatches)
          (match['segment'], match['level'], match['reference']),
      };
      final db = await _database.database;
      final structures = {
        for (final row in db.select(
          'SELECT e.id, e.structureId FROM alt_toc_entry e '
          'JOIN alt_toc_structure s ON s.id = e.structureId WHERE s.bookId = ?',
          [bookId],
        ))
          row['id'] as int: row['structureId'] as int,
      };
      final entries = await _buildAltTocCacheForBook(
        bookId,
        location.bookTitle,
      );
      final entriesByStructure = <int, List<_TocSpan>>{};
      final matchesByStructure = <int, List<Map<String, dynamic>>>{};
      for (final entry in entries) {
        final structure = structures[entry.id]!;
        (entriesByStructure[structure] ??= []).add(entry);
        if (matched.contains((entry.segment, entry.level, entry.reference))) {
          (matchesByStructure[structure] ??= []).add(entry.toTocMap());
        }
      }
      for (final MapEntry(key: structure, value: matches)
          in matchesByStructure.entries) {
        addRanges(matches, entriesByStructure[structure]!);
      }
    }
    return ranges;
  }

  bool _hasLineBookIndex(sqlite3.Database db) =>
      DbCapabilities.forDatabase(_database.path, db).hasLineBookIndex;

  /// מיפוי `line.id → line.lineIndex` ל-[neededLineIds], מהאינדקס המכסה בלבד:
  /// ה-`+` מונע חיפוש לפי rowid, שקורא את עמודי טבלת `line` עצמה.
  Map<int, int> _lineIndexesForBook(
    sqlite3.Database db,
    int bookId,
    Iterable<int> neededLineIds,
  ) {
    if (!_hasLineBookIndex(db)) {
      return _lineIndexesByIds(db, neededLineIds);
    }
    final rows = db.select(
      'SELECT id, lineIndex FROM line WHERE bookId = ? '
      'AND +id IN (SELECT value FROM json_each(?))',
      [bookId, '[${neededLineIds.join(',')}]'],
    );
    return {
      for (final row in rows) row['id'] as int: row['lineIndex'] as int,
    };
  }

  /// מיפוי לפי rowid — מסלול הנסיגה כשאין אינדקס מכסה, ואין אז דרך
  /// זולה יותר מקריאת השורות עצמן.
  Map<int, int> _lineIndexesByIds(sqlite3.Database db, Iterable<int> lineIds) {
    final ids = lineIds.toSet().toList(growable: false);
    final result = <int, int>{};
    const chunkSize = 900; // מתחת ל-SQLITE_MAX_VARIABLE_NUMBER.
    for (var start = 0; start < ids.length; start += chunkSize) {
      final end = start + chunkSize < ids.length
          ? start + chunkSize
          : ids.length;
      final chunk = ids.sublist(start, end);
      final placeholders = List.filled(chunk.length, '?').join(',');
      final rows = db.select(
        'SELECT id, lineIndex FROM line WHERE id IN ($placeholders)',
        chunk,
      );
      for (final row in rows) {
        result[row['id'] as int] = row['lineIndex'] as int;
      }
    }
    return result;
  }
}
