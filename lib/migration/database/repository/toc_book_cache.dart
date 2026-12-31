part of 'seforim_repository.dart';

/// בניית מטמון ה-TOC של ספר והחיפוש השטוח בו.
extension _TocBookCacheBuilder on SeforimRepository {
  /// בונה (פעם אחת לכל [bookId]) את רשימת ערכי ה-TOC המעובדים.
  /// כל ערך כולל את ה-reference המלא (כולל נתיב אבות שלם) ואת הטוקנים המנורמלים
  /// שלו מראש. מבנה היררכי (childrenByParentId) מאפשר חיפוש רמה-אחר-רמה.
  Future<_TocBookCache> _buildTocCacheForBook(
    int bookId,
    String bookTitle,
  ) async {
    final cached = _tocCache.remove(bookId);
    if (cached != null) return _tocCache[bookId] = cached;
    if (!(await _capabilities).hasToc) return _TocBookCache.empty;

    final db = await _database.database;
    // ספר חיצוני (קובץ בתיקייה אישית) שומר את המיקום ב-tocEntry.lineIndex.
    final tocLineIndex = (await _capabilities).hasTocEntryLineIndex
        ? 't.lineIndex'
        : 'NULL';

    final rawRows = db
        .select(
          '''
        SELECT t.id, tt.text, t.level, t.textId, t.lineId, t.parentId,
               $tocLineIndex
        FROM tocEntry t
        JOIN tocText tt ON t.textId = tt.id
        WHERE t.bookId = ?
      ''',
          [bookId],
        )
        .rows;

    if (rawRows.isEmpty) {
      _putTocCache(bookId, _TocBookCache.empty);
      return _TocBookCache.empty;
    }

    final lineIndexes = _lineIndexesForBook(db, bookId, [
      for (final r in rawRows)
        if (r[4] case final int lineId) lineId,
    ]);
    final tocEntries = [
      for (final r in rawRows)
        (
          id: r[0] as int,
          text: r[1] as String,
          level: r[2] as int,
          textId: r[3] as int,
          lineId: r[4] as int?,
          parentId: r[5] as int?,
          // כמו COALESCE(l.lineIndex, t.lineIndex, t.lineId) ב-TocQueries.sq.
          lineIndex: lineIndexes[r[4]] ?? r[6] as int? ?? r[4] as int?,
        ),
    ];
    // כמו `ORDER BY lineIndex, level` (NULL ראשון), ו-`id` שובר שוויון.
    tocEntries.sort((a, b) {
      final ai = a.lineIndex;
      final bi = b.lineIndex;
      if (ai != bi) {
        if (ai == null) return -1;
        if (bi == null) return 1;
        return ai.compareTo(bi);
      }
      final levelCompare = a.level.compareTo(b.level);
      if (levelCompare != 0) return levelCompare;
      return a.id.compareTo(b.id);
    });

    // מפות עזר לבניית נתיב אבות ומבנה היררכי.
    final entryTexts = <int, String>{};
    final entryLevels = <int, int>{};
    final entryParentIds = <int, int?>{};
    for (final e in tocEntries) {
      entryTexts[e.id] = e.text;
      entryLevels[e.id] = e.level;
      entryParentIds[e.id] = e.parentId;
    }

    // קיצור מותר רק לשם הספר; כותרת עם הקשר נוסף נשארת בכתובת. השם יכול
    // להיות מקוצר (#8423): "בית מאיר יורה דעה" ב"בית מאיר על שולחן ערוך יורה
    // דעה" — כל מילה בשם הספר, לפי הסדר, ומאותה מילה ראשונה ("חלק ראשון"
    // ב"ימי מוהרנת חלק ראשון" הוא כותרת תוכן).
    String titleKey(String text) =>
        normalizeForFindRefMatch(text)
            .replaceFirst(RegExp(r'^(?:(?:ספר|שות) )+'), '')
            .replaceAll('על מסכת ', 'על ')
            .split(' ')
            .map((word) => word == 'חידושי' ? 'חדושי' : word)
            .join(' ');
    final title = titleKey(bookTitle);
    final titleWords = title.split(' ');
    bool isTitleName(String heading) {
      final words = titleKey(heading).split(' ');
      if (words.first != titleWords.first) return false;
      var at = 0;
      for (final word in words) {
        at = titleWords.indexOf(word, at) + 1;
        if (at == 0) return false;
      }
      return true;
    }

    final roots = tocEntries
        .where((e) {
          final parentLevel = entryLevels[e.parentId];
          return e.level != 0 && (parentLevel == null || parentLevel == 0);
        })
        .toList(growable: false);
    final titleHeadingId =
        roots.length == 1 &&
            roots.single.level == 1 &&
            roots.single.parentId == null &&
            roots.single.lineIndex == 0 &&
            title.isNotEmpty &&
            isTitleName(roots.single.text)
        ? roots.single.id
        : null;

    final pathById = <int, String>{};
    String buildPath(int? id) {
      if (id == null || id == titleHeadingId) return bookTitle;
      final lvl = entryLevels[id];
      if (lvl == null || lvl == 0) return bookTitle;
      return pathById[id] ??=
          '${buildPath(entryParentIds[id])} ${entryTexts[id]!}';
    }

    final built = <_CachedTocEntry>[];
    final childrenByParentId = <int, List<_CachedTocEntry>>{};
    final rootEntries = <_CachedTocEntry>[];
    final tokensByTextId = <int, List<String>>{};

    for (final e in tocEntries) {
      final id = e.id;
      final level = e.level;
      if (level == 0) continue;

      final text = e.text;
      final lineIndex = e.lineIndex ?? 0;
      final dbLineId = e.lineId ?? 0;
      final parentId = e.parentId;

      final ancestorPath = buildPath(parentId);
      final fullRef = text.isEmpty ? ancestorPath : buildPath(id);

      // `tocText` ייחודי, וכותרת חוזרת ("פרק א") מופיעה באלפי ערכים באותו
      // ספר — 30 אלף ערכים חולקים כ-1,000 טקסטים. בלי המטמון אותה מחרוזת
      // מנורמלת מחדש בכל ערך.
      final ownTokens = id == titleHeadingId
          ? normalizeForFindRefMatch(text).split(' ')
          : tokensByTextId.putIfAbsent(
              e.textId,
              () => withBookHeadingUnitAlias(title, findRefHeadingTokens(text)),
            );

      final entry = _CachedTocEntry(
        id: id,
        reference: fullRef,
        segment: lineIndex,
        level: level,
        dbLineId: dbLineId,
        ownTokens: ownTokens,
      );

      built.add(entry);

      final parentLevel = parentId == null ? null : entryLevels[parentId];
      final isRoot =
          parentId == null || parentLevel == null || parentLevel == 0;
      if (isRoot) {
        rootEntries.add(entry);
      } else {
        childrenByParentId.putIfAbsent(parentId, () => []).add(entry);
      }
    }

    // מיון לפי segment — כך הסינון העוקב שומר על הסדר.
    built.sort((a, b) => a.segment.compareTo(b.segment));
    rootEntries.sort((a, b) => a.segment.compareTo(b.segment));
    for (final children in childrenByParentId.values) {
      children.sort((a, b) => a.segment.compareTo(b.segment));
    }

    bool hasBareDafMark(String mark) => entryTexts.values.any(
      (t) => _bareDafHeadingPattern.firstMatch(t.trim())?.group(1) == mark,
    );

    final unitAsSiman =
        !built.any(
          (e) => e.id != titleHeadingId && _isResponsaUnitHeading(e.ownTokens),
        ) &&
        db.select(_responsaBookSql, [bookId]).isNotEmpty;
    final responsaAppendices = <String>{};
    if (unitAsSiman) {
      // באותו ספר יש סימנים גם בנספחים (למשל מפתחות רב פעלים). מסמנים את
      // הענף כולו פעם אחת כדי ש"תשובה" לא תגיע אליו אף ש"סימן" יכול להגיע.
      void collectAppendices(_CachedTocEntry entry, bool inAppendix) {
        final excluded =
            inAppendix ||
            (entry.id != titleHeadingId &&
                _isResponsaAppendix(entry.ownTokens));
        if (excluded) responsaAppendices.add(entry.reference);
        for (final child
            in childrenByParentId[entry.id] ?? const <_CachedTocEntry>[]) {
          collectAppendices(child, excluded);
        }
      }

      for (final root in rootEntries) {
        collectAppendices(root, false);
      }
    }

    final cache = _TocBookCache(
      all: built,
      rootEntries: rootEntries,
      childrenByParentId: childrenByParentId,
      titleHeadingChildren: childrenByParentId[titleHeadingId] ?? const [],
      titleHeadingTokens: titleHeadingId == null
          ? const []
          : rootEntries.single.ownTokens,
      hasBareDafHeadings: hasBareDafMark('.') && hasBareDafMark(':'),
      titleTokenCount: findRefHeadingTokens(bookTitle, wholePath: true).length,
      // ספר שיש בו כותרת "שאלה"/"תשובה" משלו קורא לתשובה בשם זה, ו"סימן"
      // שבו הוא חיבור אחר (הגהות, מפתחות).
      unitAsSiman: unitAsSiman,
      responsaAppendices: responsaAppendices,
    );
    _putTocCache(bookId, cache);
    return cache;
  }

  bool _isTocNumber(String token) =>
      isHebrewNumeral(token) ||
      int.tryParse(token) != null ||
      hebrewTokenAlternatives(token).skip(1).any(isHebrewNumeral);

  static bool _isNumberedHeading(List<String> tokens) =>
      tokens.length >= 2 &&
      (isStructureWord(tokens.first) ||
          responsaUnitWords.contains(tokens.first) ||
          const {
            'פרק',
            'משנה',
            'חלק',
            'כרך',
            'דף',
            'עמוד',
            'מזמור',
            'רמז',
          }.contains(tokens.first)) &&
      readsAsHebrewNumber(tokens[1]);

  /// חיפוש היררכי ב-TOC: יורד רמה-אחר-רמה עבור כל טוקן.
  /// [complete] = false כשהירידה נעצרה לפני סוף השאילתה ("פרק א" ל"א ב").
  ({List<_CachedTocEntry> matches, bool complete}) _searchTocHierarchically(
    _TocBookCache cache,
    List<String> tokens, {
    List<_CachedTocEntry>? roots,
  }) {
    final rootEntries = roots ?? cache.rootEntries;
    // קיצור ציטוט-דף: כשהרמה העליונה מורכבת מערכי "דף" (מסכת גמרא רגילה)
    // והשאילתה היא ציטוט דף, התאמה מיקומית מכריעה — גם כשהתוצאה ריקה.
    // נפילה לחיפוש הרגיל הייתה מציפה: טוקן "ב" בודד נתפס ע"י סימון צד ע"ב
    // של כל דף (פירוש דליל שאין בו דף ב' החזיר את דפי ה:/ו:/ז:).
    final cite = parseDafCitation(tokens);
    if (cite != null) {
      final rootHasDaf = rootEntries.any(
        (e) => e.ownTokens.isNotEmpty && e.ownTokens.first == 'דף',
      );
      if (rootHasDaf) {
        return (
          matches: rootEntries
              .where((e) => matchDafCitation(e.ownTokens, cite) == true)
              .toList(),
          complete: true,
        );
      }
    }

    var searchScope = rootEntries;
    var currentMatches = <_CachedTocEntry>[];
    // המספר של "סעיף" חל על כותרת הסעיף עצמה. כשל נסוג למיקום שלפניה.
    List<_CachedTocEntry>? beforeStructureWord;
    final numeralTokens = findRefOrdinalsAsNumerals(tokens);

    for (var i = 0; i < tokens.length; i++) {
      final token = tokens[i];
      final alts = hebrewTokenAlternatives(token);

      List<_CachedTocEntry> found = const [];
      for (final alt in alts) {
        final hits = searchScope
            .where((e) => e.ownTokens.contains(alt))
            .toList();
        if (hits.isNotEmpty) {
          found = hits;
          break;
        }
      }

      // ראשי-תיבות של כותרת רב-מילים ("יו"ד" ← "יורה דעה") — רק אחרי שההתאמה
      // המילולית נכשלה, כדי שלא ייתפסו טוקני-מיקום לגיטימיים.
      if (found.isEmpty && token.length >= 3) {
        final isNumber = readsAsHebrewNumber(token);
        // "תקמח" לא מקצר "תשובה קמח", אבל "שנח" יכול לקצר "שבת נחמו".
        found = searchScope
            .where(
              (e) =>
                  (!isNumber || !_isNumberedHeading(e.ownTokens)) &&
                  hebrewAbbreviationMatchesWords(token, e.ownTokens),
            )
            .toList();
      }

      // "פ"ב" ← "פרק ב" כשאין "פרק פב" ("תהלים פ"ב" נשאר מזמור 82).
      if (found.isEmpty && token.length == 2 && token.startsWith('פ')) {
        found = searchScope
            .where(
              (e) =>
                  e.ownTokens.length >= 2 &&
                  e.ownTokens[0] == 'פרק' &&
                  e.ownTokens[1] == token[1],
            )
            .toList();
      }

      // "סימן מז" מול "שאלה מז", "כלל לה" מול "שער לה": רק בכותרת שבה גם
      // המספר שאחריו.
      if (found.isEmpty && isStructureWord(token) && i + 1 < tokens.length) {
        final next = hebrewTokenAlternatives(tokens[i + 1]);
        found = searchScope
            .where(
              (e) =>
                  matchesOtherStructureWord(token, e.ownTokens) &&
                  next.any(e.ownTokens.contains),
            )
            .toList();
      }

      if (found.isEmpty) {
        // מילה נוספת של הכותרת שכבר הותאמה ("חיים" אחרי "אורח") אינה מצמצמת,
        // אבל אסור שתפיל את שאר השאילתה ("סימן יב" שבא אחריה).
        if (currentMatches.isNotEmpty &&
            currentMatches.every(
              (e) => alts.any((a) => e.ownTokens.contains(a)),
            )) {
          continue;
        }
        return (
          matches: beforeStructureWord ?? currentMatches,
          complete: false,
        );
      }

      beforeStructureWord = isStructureWord(token) ? currentMatches : null;
      found = _withoutFloodingOrdinals(found, alts);
      // שומר רק את הרמה הרדודה ביותר בין ההתאמות.
      var minLevel = found.first.level;
      for (final e in found) {
        if (e.level < minLevel) minLevel = e.level;
      }
      currentMatches = found.where((e) => e.level == minLevel).toList();

      // מספר צמוד שייך לכותרת. כותרת כמו "סעיף" לבדה משאירה מקום למספר בילד.
      if (beforeStructureWord != null &&
          i + 1 < tokens.length &&
          _isTocNumber(numeralTokens[i + 1]) &&
          found.every((e) => e.ownTokens.length > 1)) {
        searchScope = found;
        continue;
      }

      // מכין את מרחב החיפוש לטוקן הבא:
      // אם יש ילדים ישירים — יורדים אליהם (+ כל צאצאיהם).
      // אם אין ילדים — נשארים ב-currentMatches לסינון נוסף באותה רמה.
      final directChildren = currentMatches
          .expand(
            (m) => cache.childrenByParentId[m.id] ?? const <_CachedTocEntry>[],
          )
          .toList();

      if (directChildren.isNotEmpty) {
        // כשיש מרובה התאמות (למשל כל הפרקים אחרי "פרק") — כולל את currentMatches
        // בסקופ הבא כדי שהטוקן הבא יוכל לחדד **באותה רמה** (למשל "כ" → "פרק כ").
        // כשיש התאמה יחידה — יורדים לילדים בלבד, כי הטוקן הבא נועד להעמיק.
        final includeCurrentLevel = currentMatches.length > 1;
        searchScope = [
          if (includeCurrentLevel) ...currentMatches,
          ...directChildren,
          ...directChildren.expand((c) => _getAllDescendants(cache, c)),
        ];
      } else {
        searchScope = currentMatches;
      }
    }

    return (matches: currentMatches, complete: true);
  }

  /// מספר שנגזר ממספר סודר ("פרק ראשון") אינו מציף התאמות למספר ככתבו; נשאר רק ברמה גבוהה מהן.
  static List<_CachedTocEntry> _withoutFloodingOrdinals(
    List<_CachedTocEntry> matches,
    List<String> alts,
  ) {
    final token = alts.first;
    if (token.length != 1) return matches;

    bool derivedOnly(_CachedTocEntry e) =>
        e.ownTokens.contains(token) &&
        !findRefHasLiteralToken(e.ownTokens, token);
    int? highestLiteralLevel;
    var hasDerived = false;
    for (final e in matches) {
      if (derivedOnly(e)) {
        hasDerived = true;
      } else {
        highestLiteralLevel = math.min(highestLiteralLevel ?? e.level, e.level);
      }
    }
    if (!hasDerived || highestLiteralLevel == null) return matches;
    return [
      for (final e in matches)
        if (e.level < highestLiteralLevel || !derivedOnly(e)) e,
    ];
  }

  /// מחזיר את כל הצאצאים (ילדים, נכדים, ...) של [entry].
  Iterable<_CachedTocEntry> _getAllDescendants(
    _TocBookCache cache,
    _CachedTocEntry entry,
  ) sync* {
    final children =
        cache.childrenByParentId[entry.id] ?? const <_CachedTocEntry>[];
    for (final child in children) {
      yield child;
      yield* _getAllDescendants(cache, child);
    }
  }

  /// חיפוש **שטוח** על ה-TOC הרגיל — מבנה זהה ל-[_searchAltTocFlat], אך מחשב
  /// את טוקני הנתיב מתוך ה-reference (ה-TOC הרגיל אינו שומר `pathTokens`).
  /// משמש כ-fallback בלבד (ראה [getTocEntriesForReference]). במצב הרגיל
  /// הטוקן האחרון חייב להופיע בעלה וכל הטוקנים בנתיב המלא; במצב
  /// [requireAllTokensInOwnHeading] כל הטוקנים חייבים להיות בעלה עצמו.
  List<_CachedTocEntry> _searchTocFlat(
    _TocBookCache cache,
    List<String> tokens, {
    bool requireAllTokensInOwnHeading = false,
    bool structureAliases = false,
  }) {
    if (tokens.isEmpty) return const [];

    // שם חלופי למילת מבנה ("סימן מז" מול "שאלה מז") — רק בכותרת העלה עצמה.
    bool isAlias(String token, _CachedTocEntry e) =>
        structureAliases && matchesOtherStructureWord(token, e.ownTokens);
    final cite = parseDafCitation(tokens);
    final implicitDaf = cache.hasBareDafHeadings && tokens.contains('דף');
    final lastAlts = hebrewTokenAlternatives(tokens.last);

    final allMatches = cache.all.where((e) {
      if (requireAllTokensInOwnHeading) {
        return tokens.every(
          (token) =>
              hebrewTokenAlternatives(token).any(e.ownTokens.contains) ||
              isAlias(token, e),
        );
      }
      if (cite != null) {
        final m = matchDafCitation(
          e.ownTokens,
          cite,
          implicitDaf: implicitDaf,
        );
        if (m != null) return m; // ערך "דף" — התאמה מיקומית מכריעה
      }
      if (!lastAlts.any((a) => e.ownTokens.contains(a))) return false;
      final pathTokens = findRefHeadingTokens(e.reference, wholePath: true);
      for (final token in tokens) {
        final alts = hebrewTokenAlternatives(token);
        // אות בודדת היא מיקום, לא האות שבשם הספר ("אבני מילואים א - ב").
        final isLetter = token.length == 1;
        final path = isLetter
            ? pathTokens.skip(cache.titleTokenCount)
            : pathTokens;
        if (!alts.any(
              (a) =>
                  path.contains(a) ||
                  (!isLetter && cache.titleHeadingTokens.contains(a)),
            ) &&
            !isAlias(token, e)) {
          return false;
        }
      }
      return true;
    }).toList();
    final matches = _withoutFloodingOrdinals(allMatches, lastAlts);
    // "תשובה ב" רק כשאין בספר "סימן ב" מילולי.
    if (matches.isNotEmpty ||
        structureAliases ||
        !tokens.any(isStructureWord)) {
      return matches;
    }
    return _searchTocFlat(
      cache,
      tokens,
      requireAllTokensInOwnHeading: requireAllTokensInOwnHeading,
      structureAliases: true,
    );
  }
}
