part of 'seforim_repository.dart';

/// Extension methods for book acronyms
extension BookAcronymRepository on SeforimRepository {
  /// Gets TOC entries for a book that match a reference query.
  /// Returns entries with their full path (e.g., "פרק א" -> "בראשית פרק א")
  ///
  /// [bookId] - The book ID
  /// [bookTitle] - The book title (for building full reference)
  /// [queryTokens] - Optional tokens to filter TOC entries
  ///
  /// בנייה ראשונית של ערכי ה-TOC (SQL + הרכבת reference + נורמליזציה)
  /// נשמרת במטמון פר-ספר. שיחות חוזרות (אופייניות בעת הקלדה הדרגתית של
  /// המשתמש) מסננות in-memory בלבד.
  ///
  /// [responsaUnitAlias] — שם הספר נקרא במלואו לפני "שאלה"/"תשובה", ובספר
  /// [_TocBookCache.unitAsSiman] היא מחפשת גם "סימן" (#8486). השורות שנמצאו
  /// כך מסומנות `unitAlias`.
  Future<List<Map<String, dynamic>>> getTocEntriesForReference(
    int bookId,
    String bookTitle, {
    List<String>? queryTokens,
    bool responsaUnitAlias = false,
  }) async {
    final cache = await _buildTocCacheForBook(bookId, bookTitle);

    if (cache.all.isEmpty || queryTokens == null || queryTokens.isEmpty) {
      return cache.all.map((e) => e.toMap()).toList();
    }

    final exact = await _getTocEntriesForQuery(
      bookId,
      bookTitle,
      cache,
      queryTokens,
    );
    if (exact.any((entry) => entry['partialMatch'] != true)) return exact;

    // מספר מעל אלף בכתיב שבכותרות הספר ("אלף כה" ← "תתרכה", #8378).
    late final hasLetterThousands =
        cache.all.any((e) => findRefHeadingHasLetterThousands(e.ownTokens)) &&
        !cache.all.any(
          (e) => findRefHeadingHasLetterThousands(e.ownTokens, word: true),
        );
    Iterable<List<String>> spellings(List<String> baseTokens) sync* {
      // כתיב מלא/חסר רק כשהכתיב שבשאילתה לא השלים את ההפניה (#4895).
      final spelled = _tocSpellingVariants(cache, baseTokens);
      if (spelled != null) yield spelled;
      for (final (:tokens, :number, :needsLetterThousands)
          in findRefThousandsSpellings(baseTokens)) {
        if ((!needsLetterThousands || hasLetterThousands) &&
            cache.all.any(
              (e) => findRefHeadingHasNumber(e.ownTokens, number),
            )) {
          yield tokens;
        }
      }
    }

    for (final tokens in spellings(queryTokens)) {
      final variant = await _getTocEntriesForQuery(
        bookId,
        bookTitle,
        cache,
        tokens,
      );
      if (variant.any((entry) => entry['partialMatch'] != true)) return variant;
    }

    final unitAlias = responsaUnitAlias && cache.unitAsSiman
        ? responsaUnitAsSiman(queryTokens)
        : null;
    if (unitAlias != null) {
      for (final tokens in [unitAlias].followedBy(spellings(unitAlias))) {
        final variant = await _getTocEntriesForQuery(
          bookId,
          bookTitle,
          cache,
          tokens,
        );
        final responsa = [
          for (final entry in variant)
            if (!cache.responsaAppendices.contains(entry['reference']))
              {...entry, 'unitAlias': true},
        ];
        if (responsa.any((entry) => entry['partialMatch'] != true)) {
          return responsa;
        }
      }
    }
    return exact;
  }

  /// היעד היחיד ב-[bookId] שכל [locationTokens] בכותרות שבנתיב שלו (#7955),
  /// או null. ההוכחה לפי המבנה: ערך שבתוך יעד (צאצא לפי `parentId`) הוא אותו
  /// יעד; יעד שני בתוכן העניינים, או ערך AltToc מתאים (גם לפי מספר הפרק
  /// שלו) שמצביע על שורה אחרת, הוא יעד מתחרה, והבדיקה נעצרת בו. ה-AltToc
  /// נבנה רק אחרי שנמצא יעד יחיד בתוכן העניינים.
  /// [amudTokens] — הטוקן האחרון הוא סימן עמוד ("ה:"). בספר שיש בו כותרות
  /// דף או עמוד, הדף והעמוד נבדקים לפי הסדר ב-[matchDafCitation]; בספר
  /// אחר הסימן נשמט.
  /// מוחזר ערך ה-TOC, ו-`locationTokens` הן המילים שהוכחו.
  Future<Map<String, dynamic>?> getSoleTocLocation(
    int bookId,
    String bookTitle,
    List<String> locationTokens, {
    int amudTokens = 0,
  }) async {
    if (locationTokens.isEmpty) return null;
    final cache = await _buildTocCacheForBook(bookId, bookTitle);
    if (cache.all.isEmpty) return null;
    var words = locationTokens;
    DafCitation? cite;
    final amudInToc = amudTokens > 0 && _hasAmudHeadings(cache);
    if (amudTokens > 0) {
      if (locationTokens.length <= amudTokens) return null;
      final dafAt = locationTokens.length - amudTokens - 1;
      if (amudInToc) {
        cite = parseDafCitation(locationTokens.sublist(dafAt));
        if (cite == null) return null;
        words = locationTokens.sublist(0, dafAt);
      } else {
        words = locationTokens.sublist(0, dafAt + 1);
      }
    }
    final target = _soleTocTarget(cache, words, cite);
    if (target == null) return null;
    final altToc = await _buildAltTocCacheForBook(bookId, bookTitle);
    // סימן העמוד נשמט, אבל ב-AltToc יש כותרות עמוד: אין הוכחה.
    if (amudTokens > 0 && !amudInToc && _hasAmudAltHeadings(altToc)) {
      return null;
    }
    if (_altTocCompetes(altToc, target, words, cite)) return null;
    return {
      ...target.toMap(),
      'locationTokens': cite == null ? words : locationTokens,
    };
  }

  static final _amudMarkPattern = RegExp(
    r'[א-ת]["״׳'
    "'"
    r']?[.:](?=\s|$)',
  );

  static bool _isAmudHeading(List<String> tokens, String text) =>
      tokens.contains('דף') ||
      tokens.contains('עמוד') ||
      _amudMarkPattern.hasMatch(text);

  /// כותרת של דף או עמוד בתוכן העניינים: בספר כזה סימן העמוד הוא חלק
  /// מהיעד.
  static bool _hasAmudHeadings(_TocBookCache cache) =>
      cache.hasBareDafHeadings ||
      cache.all.any((e) => _isAmudHeading(e.ownTokens, e.reference));

  static bool _hasAmudAltHeadings(List<AltTocIndexEntry> altToc) =>
      altToc.any((e) => _isAmudHeading(e.ownTokens, e.text));

  /// מילות כותרת אחת לבדיקת היעד: גם כתיב סודר ("פרק עשירי") ומספר הפרק
  /// שנשמר לצד הכותרת ב-AltToc. צד העמוד ("דף ד:", "דף ד עמוד ב", ובספר
  /// דפים גם "ד:") אינו מספר: "ב" אינו "דף ד:". נשמרות לכל רשימת מילים
  /// (משותפת לכל ערך עם אותו טקסט באותו ספר) או לכל ערך AltToc.
  static final _locationWordsOf = Expando<List<String>>();

  static List<String> _locationWords(
    Object key,
    List<String> heading, {
    int? chapter,
    bool implicitDaf = false,
  }) => _locationWordsOf[key] ??= () {
    final sideAt = heading.firstOrNull == 'דף' && heading.length > 2
        ? (heading[2] == 'עמוד' ? 3 : 2)
        : implicitDaf && heading.length == 2 && heading.first.length <= 3
        ? 1
        : -1;
    final ownTokens =
        sideAt > 0 &&
            sideAt < heading.length &&
            const {'א', 'ב', 'עא', 'עב'}.contains(heading[sideAt])
        ? [
            ...heading.take(sideAt == 3 ? 2 : sideAt),
            ...heading.skip(sideAt + 1),
          ]
        : heading;
    final numerals = findRefOrdinalsAsNumerals(ownTokens);
    return [
      ...ownTokens,
      if (!identical(numerals, ownTokens))
        for (final (i, word) in numerals.indexed)
          if (word != ownTokens[i]) word,
      if (chapter != null && chapter > 0) toHebrewNumeral(chapter),
    ];
  }();

  /// [left] בלי המילים שבכותרת אחת; כל מילת כותרת נספרת פעם אחת.
  /// [alternatives] — החלופות של כל מילה ([hebrewTokenAlternatives]).
  static List<String> _consumeLocation(
    List<String> left,
    List<String> words,
    Map<String, List<String>> alternatives,
  ) {
    List<String>? pool;
    List<String>? out;
    for (final (i, token) in left.indexed) {
      final available = pool ?? words;
      final word = alternatives[token]!.where(available.contains).firstOrNull;
      if (word == null) {
        out?.add(token);
        continue;
      }
      if (pool == null) {
        pool = words.toList();
        out = left.sublist(0, i);
      }
      pool.remove(word);
    }
    return out ?? left;
  }

  /// היעד היחיד בתוכן העניינים, או null כשאין יעד או כשיש יותר מאחד.
  /// [cite] — ציון דף ועמוד, שמתאים רק לכותרת הדף עצמה.
  _CachedTocEntry? _soleTocTarget(
    _TocBookCache cache,
    List<String> tokens,
    DafCitation? cite,
  ) {
    final alternatives = {
      for (final token in tokens) token: hebrewTokenAlternatives(token),
    };
    _CachedTocEntry? target;
    // מעבר על העץ: יעד הוא הערך הראשון בנתיב שמכסה את כל המילים, וצאצאיו
    // הם אותו יעד ולכן לא נבדקים.
    bool walk(List<_CachedTocEntry> entries, List<String> left) {
      for (final entry in entries) {
        final rest = _consumeLocation(
          left,
          _locationWords(
            entry.ownTokens,
            entry.ownTokens,
            implicitDaf: cache.hasBareDafHeadings,
          ),
          alternatives,
        );
        if (rest.isEmpty &&
            (cite == null ||
                matchDafCitation(
                      entry.ownTokens,
                      cite,
                      implicitDaf: cache.hasBareDafHeadings,
                    ) ==
                    true)) {
          // ערך בלי שורה אינו יעד שאפשר לפתוח.
          if (target != null || entry.dbLineId == 0) return false;
          target = entry;
          continue;
        }
        final children = cache.childrenByParentId[entry.id];
        if (children != null && !walk(children, rest)) return false;
      }
      return true;
    }

    final roots = cache.titleHeadingChildren.isNotEmpty
        ? cache.titleHeadingChildren
        : cache.rootEntries;
    return walk(roots, tokens) ? target : null;
  }

  /// ערך AltToc שמכסה את [tokens] (ואת [cite]) ומצביע על שורה אחרת מ-
  /// [place]. כותרת בלי שורה אינה יעד, אבל הערכים שבתוכה נבדקים; ערך בתוך
  /// יעד שיש לו שורה הוא אותו יעד.
  static bool _altTocCompetes(
    List<AltTocIndexEntry> altToc,
    _CachedTocEntry place,
    List<String> tokens,
    DafCitation? cite,
  ) {
    if (altToc.isEmpty) return false;
    final alternatives = {
      for (final token in tokens) token: hebrewTokenAlternatives(token),
    };
    final leftOf = <AltTocIndexEntry, List<String>>{};
    List<String> leftAt(AltTocIndexEntry entry) =>
        leftOf[entry] ??= _consumeLocation(
          entry.parent == null ? tokens : leftAt(entry.parent!),
          _locationWords(entry, entry.ownTokens, chapter: entry.chapter),
          alternatives,
        );
    final citeOf = <AltTocIndexEntry, bool>{};
    bool citeAt(AltTocIndexEntry entry) => citeOf[entry] ??= () {
      final bareDaf = _bareDafHeadingPattern.hasMatch(entry.text.trim());
      final heading = bareDaf
          ? findRefHeadingTokens(entry.text)
          : entry.ownTokens;
      return matchDafCitation(heading, cite!, implicitDaf: bareDaf) == true ||
          (entry.parent != null && citeAt(entry.parent!));
    }();
    bool covers(AltTocIndexEntry entry) =>
        leftAt(entry).isEmpty && (cite == null || citeAt(entry));
    for (final entry in altToc) {
      if (entry.dbLineId == 0 ||
          entry.dbLineId == place.dbLineId ||
          !covers(entry)) {
        continue;
      }
      var inTarget = false;
      for (var p = entry.parent; p != null && !inTarget; p = p.parent) {
        inTarget = p.dbLineId != 0 && covers(p);
      }
      if (!inTarget) return true;
    }
    return false;
  }

  /// מילות הכותרות של כל ספר — נבנות פעם אחת לכל קאש TOC.
  static final _tocBookTokens = Expando<Set<String>>();

  /// [queryTokens] כשמילה שאינה בכותרות הספר מופיעה בהן בכתיב מלא/חסר אחד
  /// ([AltTocQueryWord]) או עם ה' הידיעה — אותה מילה בכתיב שבספר; null אם אין
  /// שינוי.
  static List<String>? _tocSpellingVariants(
    _TocBookCache cache,
    List<String> queryTokens,
  ) {
    final bookTokens = _tocBookTokens[cache] ??= {
      for (final e in cache.all) ...e.ownTokens,
    };
    List<String>? spelled;
    for (final (i, token) in queryTokens.indexed) {
      if (bookTokens.contains(token)) continue;
      final word = AltTocQueryWord(token, variants: true);
      var variants = bookTokens.where(word.matches).take(2).toList();
      // ה' הידיעה שלא הוקלדה ("וסתות" ← "הוסתות"), כמו בשם הספר — אבל לא
      // מילה משם הספר עצמו ("קובץ הערות ערות"), שאינה מוסיפה מיקום.
      final withArticle = 'ה$token';
      if (variants.isEmpty &&
          word.isWord &&
          bookTokens.contains(withArticle) &&
          !cache.titleHeadingTokens.contains(withArticle)) {
        variants = [withArticle];
      }
      if (variants.length != 1) continue;
      (spelled ??= [...queryTokens])[i] = variants.single;
    }
    return spelled;
  }

  Future<List<Map<String, dynamic>>> _getTocEntriesForQuery(
    int bookId,
    String bookTitle,
    _TocBookCache cache,
    List<String> queryTokens,
  ) async {
    final numeralTokens = findRefOrdinalsAsNumerals(queryTokens);
    final literal = await _getTocEntriesForTokens(
      bookId,
      bookTitle,
      cache,
      queryTokens,
    );
    if (identical(numeralTokens, queryTokens) ||
        literal.any((entry) => entry['partialMatch'] != true)) {
      return literal;
    }

    // כתיב מספרי הוא נסיגה רק אם הוא משלים את ההפניה שהוקלדה.
    final numeric = await _getTocEntriesForTokens(
      bookId,
      bookTitle,
      cache,
      numeralTokens,
    );
    return numeric.any((entry) => entry['partialMatch'] != true)
        ? numeric
        : literal;
  }

  Future<List<Map<String, dynamic>>> _getTocEntriesForTokens(
    int bookId,
    String bookTitle,
    _TocBookCache cache,
    List<String> queryTokens,
  ) async {
    // חיפוש היררכי: יורד רמה-אחר-רמה עם תמיכה בטרנספוזיציית אותיות.
    final startsWithLocationLetter =
        cache.titleHeadingChildren.isNotEmpty && queryTokens.first.length == 1;
    final (:matches, :complete) = startsWithLocationLetter
        ? (matches: const <_CachedTocEntry>[], complete: false)
        : _searchTocHierarchically(cache, queryTokens);
    if (matches.isNotEmpty) {
      // כותרת שם הספר תואמת מילה שחוזרת על השם ("חזוא טהרות טהרות").
      if (complete &&
          matches.length == 1 &&
          cache.titleHeadingChildren.isNotEmpty &&
          identical(
            cache.childrenByParentId[matches.single.id],
            cache.titleHeadingChildren,
          )) {
        final under = [
          for (final e in _searchUnderTitleHeading(cache, queryTokens))
            if (!e.ownTokens.every(cache.titleHeadingTokens.contains)) e,
        ];
        if (under.isNotEmpty) return [for (final e in under) e.toMap()];
      }
      return [
        for (final e in matches)
          if (complete) e.toMap() else {...e.toMap(), 'partialMatch': true},
      ];
    }

    // Fallback שטוח — רק כשההיררכי לא מצא דבר. מאפשר לציטוט להגיע לכותרת
    // עמוקה בלי שמות הביניים ("דף לו" תחת ספר→פרשה→דף ב"הזוהר המתורגם",
    // "סימן ה" תחת בית יוסף→אורח חיים).
    final index = _altTocIndex;
    final compactEntries = index?._entriesOfBook(bookId);
    final altCache = index == null
        ? await _buildAltTocCacheForBook(bookId, bookTitle)
        : const <AltTocIndexEntry>[];
    if (compactEntries?.isNotEmpty ?? altCache.isNotEmpty) {
      late final hasAltMatch = index != null
          ? _searchAltTocFlat(
              compactEntries!,
              queryTokens,
              ownTokensOf: index._ownTokensOf,
              pathTokensOf: index.refTokensOf,
              refMaskOf: (i) => index.refMasks[i],
            ).isNotEmpty
          : _searchAltTocFlat(
              altCache,
              queryTokens,
              ownTokensOf: (entry) => entry.ownTokens,
              pathTokensOf: (entry) => entry.pathTokens,
            ).isNotEmpty;

      final isDafCitation = _isDafCitationForAltTocFallback(queryTokens);
      if (queryTokens.length == 1 && hasAltMatch) return const [];
      if (isDafCitation &&
          (queryTokens.contains('דף') || queryTokens.contains('עמוד'))) {
        return const [];
      }
      if (!isDafCitation) {
        final strict = _searchTocFlat(
          cache,
          queryTokens,
          requireAllTokensInOwnHeading: true,
        );
        if (strict.isNotEmpty) return strict.map((e) => e.toMap()).toList();
      }

      // אות א/ב יכולה לציין גם סעיף קטן וגם עמוד. התאמה תחת סימן
      // מותרת רק כשהמבנה החלופי אינו מציע יעד קיים.
      final underTitle = _searchUnderTitleHeading(
        cache,
        queryTokens,
        simanimOnly: isDafCitation,
      );
      if (underTitle.isEmpty || hasAltMatch) return const [];
      return underTitle.map((e) => e.toMap()).toList();
    }

    final titleChildren = cache.titleHeadingChildren;
    late final flat = _searchTocFlat(cache, queryTokens);
    late final underTitle = _searchTocHierarchically(
      cache,
      queryTokens,
      roots: titleChildren,
    );
    // מתחת לשורש שהוא שם הספר, ציון מספרי נקרא לפי סדר הרמות.
    if (titleChildren.isNotEmpty && queryTokens.length > 1) {
      final numeralTokens = findRefOrdinalsAsNumerals(queryTokens);
      final explicit = queryTokens
          .take(queryTokens.length - 1)
          .indexed
          .any(
            (pair) =>
                isStructureWord(pair.$2) &&
                _isTocNumber(numeralTokens[pair.$1 + 1]),
          );
      if (explicit || queryTokens.every(_isTocNumber)) {
        final (:matches, :complete) = underTitle;
        // התאמה חלקית מחליפה פגיעה שטוחה בסעיף אחר באותו סימן.
        if (matches.isNotEmpty && (complete || (explicit && flat.isNotEmpty))) {
          return [
            for (final e in matches)
              if (complete) e.toMap() else {...e.toMap(), 'partialMatch': true},
          ];
        }
      }
    }
    final entries =
        flat.isEmpty && titleChildren.isNotEmpty && underTitle.complete
        ? underTitle.matches
        : flat;
    return entries.map((e) => e.toMap()).toList();
  }

  /// שם הספר כבר נצרך מהשאילתה, וכשכותרת שם הספר היא השורש ("חוות דעת צד י")
  /// מנסים שוב מילדיה. רק התאמה שלמה, כדי לא להחליף "לא נמצא" בניחוש.
  List<_CachedTocEntry> _searchUnderTitleHeading(
    _TocBookCache cache,
    List<String> tokens, {
    bool simanimOnly = false,
  }) {
    final children = cache.titleHeadingChildren;
    if (children.isEmpty) return const [];
    final roots = simanimOnly
        ? children.where((e) => e.ownTokens.firstOrNull == 'סימן').toList()
        : children;
    final result = _searchTocHierarchically(cache, tokens, roots: roots);
    return result.complete ? result.matches : const [];
  }

  /// [parseDafCitation] מקבל בכוונה כל רצף קצר של אותיות עבריות, כדי לתמוך
  /// בציוני דף מקוצרים. כאן צריך להבחין בו ממילות מבנה קצרות כמו "פרק א" —
  /// אחרת הן היו נחסמות מה-fallback של issue #1200.
  bool _isDafCitationForAltTocFallback(List<String> tokens) {
    if (parseDafCitation(tokens) == null) return false;
    if (tokens.contains('דף') || tokens.contains('עמוד')) return true;
    if (tokens.length != 2 || (tokens.last != 'א' && tokens.last != 'ב')) {
      return false;
    }

    const structureTokens = {
      'פרק',
      'חלק',
      'משנה',
      'הלכה',
      'סעיף',
      'סימן',
      'סק',
    };
    return !structureTokens.contains(tokens.first);
  }
}
