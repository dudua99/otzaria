part of 'tabs_bloc.dart';

/// איתור כרטיסיה פתוחה שכבר מציגה את אותו ספר ואת אותו מקום.
extension _TabsBlocTabMatching on TabsBloc {
  Future<int?> _findMatchingTopLevelTabIndex(
    OpenedTab targetTab,
    String? normalizedTargetTitle, {
    bool ignoreLocation = false,
    bool matchHistorySlot = false,
  }) async {
    for (var index = 0; index < state.tabs.length; index++) {
      final openTab = state.tabs[index];
      if (await _topLevelTabMatches(
        openTab,
        targetTab,
        normalizedTargetTitle,
        ignoreLocation,
        matchHistorySlot,
      )) {
        return index;
      }
    }
    return null;
  }

  Future<bool> _topLevelTabMatches(
    OpenedTab openTab,
    OpenedTab targetTab,
    String? normalizedTargetTitle,
    bool ignoreLocation,
    bool matchHistorySlot,
  ) async {
    if (await _singleTabMatches(
      openTab,
      targetTab,
      normalizedTargetTitle,
      ignoreLocation,
      matchHistorySlot,
    )) {
      return true;
    }

    if (openTab is CombinedTab) {
      for (final pane in leafPanes(openTab)) {
        if (await _singleTabMatches(
          pane,
          targetTab,
          normalizedTargetTitle,
          ignoreLocation,
          matchHistorySlot,
        )) {
          return true;
        }
      }
    }

    return false;
  }

  Future<bool> _singleTabMatches(
    OpenedTab openTab,
    OpenedTab targetTab,
    String? normalizedTargetTitle,
    bool ignoreLocation,
    bool matchHistorySlot,
  ) async {
    if (_hasMatchingDedupeKey(openTab, targetTab)) {
      return true;
    }

    if (!_isSameBook(openTab, targetTab)) {
      return false;
    }

    if (matchHistorySlot) {
      // מקום אחר באותו ספר ממקד את הטאב רק כשהוא כבר מציג אותו (#8142).
      if (openTab.historySlot != targetTab.historySlot) {
        return _showsSamePlace(openTab, targetTab) && !_isSlotOpen(targetTab);
      }
      // null משותף לרשומות ישנות ללא שיוך מוכח, ולכן גם הכותרת חייבת להתאים.
      if (targetTab.historySlot != null ||
          _showsSamePlace(openTab, targetTab)) {
        return true;
      }
    }

    // ניווט למיקום בספר פתוח: זהות הספר מספיקה, אין צורך בהתאמת כותרת/מיקום.
    if (ignoreLocation) {
      return true;
    }

    final normalizedOpenTitle = await _resolveTabLocationTitle(openTab);
    return _titlesMatch(
      normalizedOpenTitle: normalizedOpenTitle,
      normalizedTargetTitle: normalizedTargetTitle,
      openTab: openTab,
      targetTab: targetTab,
    );
  }

  /// ל-slot ישן ללא מזהה נדרשת התאמה גם למקום הקריאה.
  bool _isSlotOpen(OpenedTab targetTab) => state.tabs
      .expand(leafPanes)
      .any(
        (open) =>
            open.historySlot == targetTab.historySlot &&
            _isSameBook(open, targetTab) &&
            (targetTab.historySlot != null || _showsSamePlace(open, targetTab)),
      );

  /// [openTab] כבר מציג את מקום [targetTab]: אותו עמוד, או שורת היעד גלויה.
  bool _showsSamePlace(OpenedTab openTab, OpenedTab targetTab) =>
      switch ((openTab, targetTab)) {
        (PdfBookTab open, PdfBookTab target) =>
          open.pageNumber == target.pageNumber,
        (TextBookTab open, TextBookTab target) =>
          open.index == target.index ||
              open.lines.position.value?.visibleLines.contains(target.index) ==
                  true,
        _ => false,
      };

  /// החלונית המתאימה בתוך [openTab], או `null` כשהטאב עצמו הוא ההתאמה.
  Future<OpenedTab?> _matchingPaneIn(
    OpenedTab openTab,
    OpenedTab targetTab,
    String? normalizedTargetTitle, {
    required bool ignoreLocation,
    required bool matchHistorySlot,
  }) async {
    if (openTab is! CombinedTab) return null;
    for (final pane in leafPanes(openTab)) {
      if (await _singleTabMatches(
        pane,
        targetTab,
        normalizedTargetTitle,
        ignoreLocation,
        matchHistorySlot,
      )) {
        return pane;
      }
    }
    return null;
  }

  /// אינדקס הכרטיסיה העליונה שחולקת `dedupeKey` עם [tab], או `null`.
  int? _indexOfMatchingDedupeKey(OpenedTab tab) {
    if (tab.dedupeKey == null) return null;
    for (var i = 0; i < state.tabs.length; i++) {
      if (_hasMatchingDedupeKey(state.tabs[i], tab)) return i;
      final openTab = state.tabs[i];
      if (openTab is CombinedTab) {
        for (final pane in leafPanes(openTab)) {
          if (_hasMatchingDedupeKey(pane, tab)) return i;
        }
      }
    }
    return null;
  }

  bool _hasMatchingDedupeKey(OpenedTab openTab, OpenedTab targetTab) {
    final openKey = openTab.dedupeKey;
    final targetKey = targetTab.dedupeKey;
    return openKey != null && targetKey != null && openKey == targetKey;
  }

  bool _isSameBook(OpenedTab openTab, OpenedTab targetTab) {
    final identity = _readingBookIdentity(openTab);
    return identity != null && identity == _readingBookIdentity(targetTab);
  }

  String? _readingBookIdentity(OpenedTab tab) => switch (tab) {
    TextBookTab(:final book) => _bookIdentity(book),
    PdfBookTab(:final book) => _bookIdentity(book),
    _ => null,
  };

  String? _bookIdentity(Book book) {
    if (book is PdfBook) return 'pdf:${book.path}';
    if (book is! TextBook) return null;
    final identity = _textBookBaseIdentity(book);
    if (identity == null) return null;
    final base = '$identity${book.sourceIdentitySuffix}';
    // מהדורה חלופית היא טאב נפרד מהנוסח הממוזג של אותו ספר.
    final versionTitle = book.versionTitle;
    return 'text:${versionTitle == null ? base : '$base|version:$versionTitle'}';
  }

  String? _textBookBaseIdentity(TextBook book) {
    final bookId = book.id;
    if (bookId != null) {
      return 'book:$bookId';
    }

    final categoryId = book.categoryId;
    if (categoryId != null) {
      return 'category:$categoryId|title:${book.title}|type:${book.fileType ?? 'txt'}';
    }

    final externalLibraryId = book.externalLibraryId;
    if (externalLibraryId != null && externalLibraryId.isNotEmpty) {
      return 'external:$externalLibraryId';
    }

    final filePath = book.filePath;
    if (filePath != null && filePath.isNotEmpty) {
      return 'file:$filePath';
    }

    return null;
  }

  Future<String?> _resolveTabLocationTitle(
    OpenedTab tab, {
    String? explicitTitle,
  }) async {
    if (tab is TextBookTab) {
      return _normalizeLocationTitle(
        tab.book.title,
        explicitTitle ??
            await _resolveTextTabLocationTitle(
              tab,
            ),
      );
    }

    if (tab is PdfBookTab) {
      return _normalizeLocationTitle(
        tab.book.title,
        explicitTitle ?? _resolvePdfTabLocationTitle(tab),
      );
    }

    return explicitTitle?.trim().isEmpty ?? true ? null : explicitTitle!.trim();
  }

  Future<String?> _resolveTextTabLocationTitle(TextBookTab tab) async {
    final currentTitle = tab.currentTitle.value.trim();
    if (currentTitle.isNotEmpty) {
      return currentTitle;
    }

    try {
      // מסלול ה-DB קורא שורה אחת; טעינת עץ הכותרות נשארת רק כשאין מיפוי.
      final fromDb = await refFromDbLine(
        tab.book,
        tab.index,
      ).timeout(TabsBloc.locationTitleResolveTimeout);
      if (fromDb != null && fromDb.trim().isNotEmpty) return fromDb;

      final ref = await refFromIndex(
        tab.index,
        tab.book.tableOfContents,
      ).timeout(TabsBloc.locationTitleResolveTimeout);
      return ref.trim().isEmpty ? null : ref;
    } catch (_) {
      return null;
    }
  }

  String? _resolvePdfTabLocationTitle(PdfBookTab tab) {
    final currentTitle = tab.currentTitle.value.trim();
    if (currentTitle.isNotEmpty) {
      return currentTitle;
    }

    final ref = referenceFromPageNumber(
      tab.pageNumber,
      tab.outline.value,
      tab.book.title,
    );
    return ref.trim().isNotEmpty ? ref : null;
  }

  String? _normalizeLocationTitle(String bookTitle, String? title) {
    if (title == null) {
      return null;
    }

    var normalized = title.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized.isEmpty) {
      return null;
    }

    if (normalized.startsWith(bookTitle)) {
      normalized = normalized.substring(bookTitle.length).trimLeft();
      if (normalized.startsWith(',')) {
        normalized = normalized.substring(1).trimLeft();
      }
    }

    return normalized.isEmpty ? null : normalized;
  }

  bool _titlesMatch({
    required String? normalizedOpenTitle,
    required String? normalizedTargetTitle,
    required OpenedTab openTab,
    required OpenedTab targetTab,
  }) {
    if (normalizedOpenTitle != null && normalizedTargetTitle != null) {
      return normalizedOpenTitle == normalizedTargetTitle;
    }

    return _fallbackLocationKey(openTab) == _fallbackLocationKey(targetTab);
  }

  String _fallbackLocationKey(OpenedTab tab) {
    if (tab is TextBookTab) {
      return 'index:${tab.index}';
    }

    if (tab is PdfBookTab) {
      return 'page:${tab.pageNumber}';
    }

    return tab.title;
  }
}
