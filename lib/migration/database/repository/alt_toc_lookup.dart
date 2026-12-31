part of 'seforim_repository.dart';

/// חיפוש בכותרות-משנה (AltToc) ובניית המטמון שלהן.
extension AltTocLookupRepository on SeforimRepository {
  // ─────────────────────────────────────────────────────────────────────────
  // AltToc (כותרות-משנה) — חיפוש במבנים חלופיים (עליות, פרשות, וכד')
  // ─────────────────────────────────────────────────────────────────────────

  /// מחפש בכותרות-משנה של [bookId], בפורמט של [getTocEntriesForReference].
  Future<List<Map<String, dynamic>>> getAltTocEntriesForReference(
    int bookId,
    String bookTitle, {
    List<String>? queryTokens,
  }) async {
    if (queryTokens == null || queryTokens.isEmpty) return const [];

    final index = _altTocIndex;
    if (index != null) {
      final entries = index._entriesOfBook(bookId);
      final matches = _searchAltTocFlat(
        entries,
        queryTokens,
        ownTokensOf: index._ownTokensOf,
        pathTokensOf: index.refTokensOf,
        refMaskOf: (i) => index.refMasks[i],
        rootOwnTokensOf: (i) {
          while (index.parentOf(i) >= 0) {
            i = index.parentOf(i);
          }
          return index._ownTokensOf(i);
        },
      ).toList();
      return index
          ._orderedMatches(bookId, entries, matches)
          .map(index._tocRowOf)
          .toList();
    }

    final entries = await _buildAltTocCacheForBook(bookId, bookTitle);
    if (entries.isEmpty) return const [];

    final matches = _searchAltTocFlat(
      entries,
      queryTokens,
      ownTokensOf: (entry) => entry.ownTokens,
      pathTokensOf: (entry) => entry.pathTokens,
      rootOwnTokensOf: (entry) {
        while (entry.parent != null) {
          entry = entry.parent!;
        }
        return entry.ownTokens;
      },
    );
    return matches.map((e) => e.toTocMap()).toList();
  }

  /// מחפש בכותרות שיובאו לספר אישי. היעד הוא מיקום בקובץ הספר.
  Future<List<Map<String, dynamic>>> getUserAltTocEntriesForReference(
    int bookId,
    String bookTitle, {
    required List<String> queryTokens,
  }) async {
    if (queryTokens.isEmpty) return const [];
    final key = (bookId, true);
    var entries = _altTocCache.remove(key);
    if (entries != null) {
      _altTocCache[key] = entries;
    } else {
      if (!(await _capabilities).hasUserAltToc) return const [];
      final rows = await UserAltTocRepository(_database).entriesForBook(bookId);
      final lines = UserAltTocRepository.navigationLines(rows);
      final book = AltTocBook(bookId, bookTitle, 0);
      final tokens = _AltTocTokenPool();
      final built = <int, AltTocIndexEntry>{};
      for (final row in rows) {
        final line = lines[row.id];
        if (line == null) continue;
        built[row.id] = AltTocIndexEntry(
          id: row.id,
          book: book,
          parent: built[row.parentId],
          text: row.text,
          segment: line,
          level: row.level,
          dbLineId: 0,
          ownTokens: tokens.tokensOf(row.text),
        );
      }
      entries = _putAltTocCache(
        key,
        built.values.toList()..sort((a, b) {
          final byLine = a.segment.compareTo(b.segment);
          if (byLine != 0) return byLine;
          final byLevel = a.level.compareTo(b.level);
          return byLevel != 0 ? byLevel : a.id.compareTo(b.id);
        }),
      );
    }
    return _searchAltTocFlat(
      entries,
      queryTokens,
      ownTokensOf: (entry) => entry.ownTokens,
      pathTokensOf: (entry) => entry.pathTokens,
    ).map((entry) => entry.toTocMap()).toList();
  }

  /// הטוקן האחרון חייב להופיע בעלה, כדי שחיפוש הורה לא יציף את כל ילדיו.
  Iterable<T> _searchAltTocFlat<T>(
    List<T> entries,
    List<String> tokens, {
    required List<String> Function(T) ownTokensOf,
    required List<String> Function(T) pathTokensOf,
    int Function(T)? refMaskOf,
    List<String> Function(T)? rootOwnTokensOf,
  }) {
    Iterable<T> search(List<String> query) => _searchAltTocTokens(
      entries,
      query,
      ownTokensOf: ownTokensOf,
      pathTokensOf: pathTokensOf,
      refMaskOf: refMaskOf,
      rootOwnTokensOf: rootOwnTokensOf,
    );
    final literal = search(tokens);
    final numeralTokens = findRefOrdinalsAsNumerals(tokens);
    final chapterTokens = altTocChapterQueryTokens(numeralTokens);
    final hasOrdinals = !identical(numeralTokens, tokens);
    if ((!hasOrdinals && chapterTokens == null) || literal.isNotEmpty) {
      return literal;
    }
    final numerals = hasOrdinals ? search(numeralTokens) : literal;
    return chapterTokens == null || (hasOrdinals && numerals.isNotEmpty)
        ? numerals
        : search(chapterTokens);
  }

  Iterable<T> _searchAltTocTokens<T>(
    List<T> entries,
    List<String> tokens, {
    required List<String> Function(T) ownTokensOf,
    required List<String> Function(T) pathTokensOf,
    int Function(T)? refMaskOf,
    List<String> Function(T)? rootOwnTokensOf,
    bool structureAliases = false,
  }) {
    if (tokens.isEmpty) return const [];

    var cite = parseDafCitation(tokens);
    // "<פרק> דף ב": הציטוט מ"דף" ואילך, והשם שלפניו חייב להופיע בנתיב.
    var citePrefix = const <String>[];
    if (cite == null) {
      cite = parseDafCitationFromDafToken(tokens);
      if (cite != null) citePrefix = tokens.sublist(0, tokens.indexOf('דף'));
    }
    final volumeDaf = parseVolumeDafCitation(tokens, cite);
    // "ח"ג קנב.": כרך ואחריו ציון דף, בלי המילה "דף".
    if (cite == null &&
        volumeDaf != null &&
        volumeDaf.volumes.single.index == 0) {
      cite = volumeDaf.citation;
      citePrefix = tokens.sublist(0, 2);
    }
    final explicitDaf = cite != null && tokens.contains('דף');
    // כרך לפני "דף" ("ח"א דף ב") נבדק לפי מספרו: הדפים מתחילים מחדש בכל כרך.
    final citeVolumes = volumeDaf?.volumes ?? const <FindRefVolume>[];
    final alternatives = [
      for (final token in tokens) hebrewTokenAlternatives(token),
    ];
    final lastAlts = alternatives.last;
    final repeatsLastNumeral =
        isHebrewNumeral(tokens.last) &&
        tokens.take(tokens.length - 1).contains(tokens.last);
    // ציון דף עשוי להתאים גם בלי טוקן העמוד בעלה או בנתיב.
    final lastMask = cite == null && refMaskOf != null
        ? altTocTokenMask(lastAlts)
        : 0;

    final matches = entries.where((e) {
      if (lastMask != 0 && (refMaskOf!(e) & lastMask) == 0) return false;
      final ownTokens = ownTokensOf(e);
      if (cite != null) {
        final m = matchDafCitation(ownTokens, cite);
        if (m != null) {
          // ערך "דף" — התאמה מיקומית מכריעה
          if (!m || citePrefix.isEmpty) return m;
          final pathTokens = pathTokensOf(e);
          if (!findRefVolumesMatch(citeVolumes, pathTokens)) return false;
          for (var at = 0; at < citePrefix.length; at++) {
            if (citeVolumes.any((v) => at == v.index || at == v.index + 1)) {
              continue;
            }
            if (!alternatives[at].any(pathTokens.contains)) return false;
          }
          return true;
        }
      }
      // אנטי-הצפה: הטוקן האחרון חייב להתאים לטקסט של הערך עצמו (העלה).
      if (!lastAlts.any((a) => ownTokens.contains(a))) return false;
      if (tokens.length == 1) return true;
      // כל טוקני השאילתה חייבים להופיע בנתיב המלא (בכל סדר).
      final pathTokens = pathTokensOf(e);
      // תת-כותרת תחת דף ("דף יב." → "ב") שייכת לדף שמעליה.
      if (cite != null &&
          (explicitDaf || citeVolumes.isNotEmpty) &&
          pathTokens.contains('דף') &&
          (!nearestDafInPathMatches(pathTokens, cite) ||
              !findRefVolumesMatch(citeVolumes, pathTokens))) {
        return false;
      }
      // ב"סימן א סעיף א" המספר צריך להופיע גם בסימן שמעל הסעיף.
      if (repeatsLastNumeral &&
          (ownTokens.first == 'סימן' || ownTokens.first == 'סעיף') &&
          pathTokens.where(lastAlts.contains).take(2).length < 2) {
        return false;
      }
      for (var i = 0; i < tokens.length; i++) {
        if (alternatives[i].any(pathTokens.contains)) continue;
        // "אוח" ← "אורח חיים": ראשי תיבות של כותרת השורש, כמו בתוכן העניינים.
        if (i == 0 &&
            rootOwnTokensOf != null &&
            !isHebrewNumeral(tokens[0]) &&
            hebrewAbbreviationMatchesWords(tokens[0], rootOwnTokensOf(e))) {
          continue;
        }
        // כמו ב-[_searchTocFlat]: שם חלופי רק בכותרת העלה עצמה.
        if (structureAliases &&
            matchesOtherStructureWord(tokens[i], ownTokens)) {
          continue;
        }
        return false;
      }
      return true;
    });
    if (structureAliases ||
        !tokens.any(isStructureWord) ||
        matches.isNotEmpty) {
      return matches;
    }
    return _searchAltTocTokens(
      entries,
      tokens,
      ownTokensOf: ownTokensOf,
      pathTokensOf: pathTokensOf,
      refMaskOf: refMaskOf,
      rootOwnTokensOf: rootOwnTokensOf,
      structureAliases: true,
    );
  }

  /// ערכי ה-AltToc של [bookId] (כל המבנים החלופיים יחד), ממוינים לפי segment.
  /// נבנים מהמסד ונשמרים בקאש LRU חסום.
  Future<List<AltTocIndexEntry>> _buildAltTocCacheForBook(
    int bookId,
    String bookTitle,
  ) async {
    final key = (bookId, false);
    final cached = _altTocCache.remove(key);
    if (cached != null) return _altTocCache[key] = cached;
    final capabilities = await _capabilities;
    if (!capabilities.hasAltToc) return const [];

    final db = await _database.database;
    final numbered = capabilities.hasAltTocEntryNumber;

    final rawEntries = db
        .select(
          '''
        SELECT e.id, t.text, e.level, e.lineId, e.parentId, e.textId,
          ${numbered ? 'n.number' : 'NULL'} AS number
        FROM alt_toc_entry e
        JOIN tocText t ON e.textId = t.id
        ${numbered ? "LEFT JOIN alt_toc_entry_number n ON n.altTocEntryId = e.id AND typeof(n.number) = 'integer' AND n.number > 0" : ''}
        WHERE e.structureId IN (
            SELECT id FROM alt_toc_structure WHERE bookId = ?
        )
      ''',
          [bookId],
        )
        .toMapList();

    final lineIndexes = rawEntries.isEmpty
        ? const <int, int>{}
        : _lineIndexesForBook(db, bookId, [
            for (final e in rawEntries)
              if (e['lineId'] case final int lineId) lineId,
          ]);
    final rowsById = {for (final e in rawEntries) e['id'] as int: e};
    final built = <int, AltTocIndexEntry>{};
    final tokens = _AltTocTokenPool();
    final book = AltTocBook(bookId, bookTitle, 0);

    AltTocIndexEntry? entryFor(int? id) {
      if (id == null) return null;
      final existing = built[id];
      if (existing != null) return existing;
      final row = rowsById[id];
      if (row == null) return null;
      final lineId = row['lineId'] as int?;
      return built[id] = AltTocIndexEntry(
        id: id,
        book: book,
        parent: entryFor(row['parentId'] as int?),
        text: row['text'] as String,
        segment: lineId == null ? 0 : (lineIndexes[lineId] ?? 0),
        level: row['level'] as int,
        dbLineId: lineId ?? 0,
        ownTokens: withChapterNumber(
          tokens.ownTokens(row['textId'] as int, row['text'] as String),
          row['number'] as int?,
        ),
        chapter: row['number'] as int?,
      );
    }

    final entries = [for (final id in rowsById.keys) entryFor(id)!];
    _sortAltTocForBook(
      entries,
      compareKeys: (a, b) {
        final segment = a.segment.compareTo(b.segment);
        if (segment != 0) return segment;
        final level = a.level.compareTo(b.level);
        return level != 0 ? level : a.id.compareTo(b.id);
      },
      compareSegments: (a, b) => a.segment.compareTo(b.segment),
    );
    return _putAltTocCache(key, entries);
  }

  /// מזהי כל הספרים שיש להם מבנה AltToc — מאפשר לצרכן לדלג על שאילתות
  /// AltToc פר-ספר עבור הרוב המכריע של הספרים שאין להם כזה.
  Future<List<int>> getAltStructureBookIds() async {
    if (!(await _capabilities).hasAltToc) return const [];
    final db = await _database.database;
    final rows = db.select('SELECT DISTINCT bookId FROM alt_toc_structure');
    return [for (final r in rows) r['bookId'] as int];
  }

  /// כל ערכי ה-AltToc בספרייה עם הנתיב המלא, לחיפוש הגלובלי של FindRef.
  /// מפתחות: bookId, bookTitle, bookOrderIndex, reference, segment, level, dbLineId.
  Future<List<Map<String, dynamic>>> getAllAltTocFlatEntries() async {
    final build = beginAltTocFlatIndex();
    while (!await build.step()) {}
    final index = build.index;
    return [for (var i = 0; i < index.length; i++) index.flatRowOf(i)];
  }

  /// אותם ערכים כמו [getAllAltTocFlatEntries], כ-[AltTocFlatIndex] ובמקטעים
  /// סינכרוניים קצרים — כדי ש-worker ישלב בקשות אחרות בין המקטעים.
  AltTocFlatIndexBuild beginAltTocFlatIndex({
    int rowsPerStep = 15000,
    int textsPerStep = 10000,
    int linesPerStep = 10000,
  }) => AltTocFlatIndexBuild._(this, rowsPerStep, textsPerStep, linesPerStep);
}
