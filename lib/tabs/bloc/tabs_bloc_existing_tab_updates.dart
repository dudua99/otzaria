part of 'tabs_bloc.dart';

/// העברת הדגשה, חיפוש, שאילתת כלי וניווט לכרטיסיה שכבר פתוחה.
extension _TabsBlocExistingTabUpdates on TabsBloc {
  void _propagatePinpointHighlightToExistingTab({
    required OpenedTab existingTab,
    required OpenedTab incomingTab,
  }) {
    if (incomingTab is! TextBookTab) return;

    final TextBookTab? targetText = _resolveTextBookTab(
      existingTab,
      incomingTab,
    );
    if (targetText == null) return;

    // pinpoint מקבל קדימות על highlightText/permanentHighlightLine.
    final pinpoint = incomingTab.pinpointHighlight;
    final String effectiveHighlight;
    final TextHighlightRange? effectiveRange;
    final int? effectiveLine;
    if (pinpoint != null && pinpoint.isNotEmpty) {
      effectiveHighlight = pinpoint;
      effectiveRange = null;
      effectiveLine =
          incomingTab.pinpointHighlightSectionIndex ?? incomingTab.index;
    } else if (incomingTab.highlightText.isNotEmpty ||
        incomingTab.permanentHighlightLine != null) {
      effectiveHighlight = incomingTab.highlightText;
      effectiveRange = incomingTab.highlightRange;
      effectiveLine = incomingTab.permanentHighlightLine;
    } else {
      return;
    }

    void dispatch() {
      targetText.bloc.add(
        ApplyMarkHighlight(
          highlightText: effectiveHighlight,
          highlightRange: effectiveRange,
          permanentHighlightLine: effectiveLine,
        ),
      );
      if (effectiveLine != null) {
        final loaded = targetText.bloc.state;
        unawaited(
          targetText.lines.scrollToLine(
            effectiveLine,
            alignment: kSearchResultAnchorAlignment,
            intraLineFraction:
                loaded is TextBookLoaded &&
                    effectiveLine < loaded.content.length
                ? matchFractionInLine(
                    loaded.content[effectiveLine],
                    effectiveHighlight,
                    wholeWord: loaded.searchWholeWord,
                    searchOptions: loaded.searchOptions,
                    alternativeWords: loaded.alternativeWords,
                    spacingValues: loaded.spacingValues,
                    isFuzzy: loaded.searchMode == SearchMode.fuzzy,
                    searchDistance: loaded.searchDistance,
                    matchPolicy: loaded.matchPolicy,
                  )
                : 0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          ),
        );
      }
    }

    if (targetText.bloc.state is TextBookLoaded) {
      dispatch();
      return;
    }

    // הטאב הקיים עוד לא נטען — נחכה לטעינה ואז נחיל. .catchError() מטפל
    // בסגירת ה-bloc מוקדמת (למשל כשהמשתמש סגר את הטאב).
    targetText.bloc.stream
        .firstWhere((state) => state is TextBookLoaded)
        .then((_) => dispatch())
        .catchError((_) {});
  }

  /// מעביר את החיפוש של הטאב הנכנס אל הטאב הקיים שקיבל את המיקוד. בלעדיו
  /// פתיחת תוצאה בספר שכבר פתוח מאבדת את השאילתה ואת כל התוספות שלה, והחיפוש
  /// בספר חוזר למסלול המחרוזת הרצופה — "אין תוצאות" על תוצאה שנמצאה.
  void _propagateSearchToExistingTab({
    required OpenedTab existingTab,
    required OpenedTab incomingTab,
  }) {
    if (incomingTab is TextBookTab) {
      if (incomingTab.searchText.isEmpty) return;
      final targetText = _resolveTextBookTab(existingTab, incomingTab);
      if (targetText == null) return;
      void dispatch() {
        targetText.bloc.add(
          UpdateSearchText(
            incomingTab.searchText,
            searchOptions: incomingTab.searchOptions,
            alternativeWords: incomingTab.alternativeWords,
            spacingValues: incomingTab.spacingValues,
            searchMode: incomingTab.searchMode,
            searchDistance: incomingTab.searchDistance,
            searchOrigin: incomingTab.searchOrigin,
            searchTemplate: incomingTab.searchTemplate,
            matchPolicy: incomingTab.matchPolicy,
          ),
        );
      }

      // טאב שוחזר ולא נצפה עדיין — ה-bloc שלו ב-TextBookInitial, ושם
      // UpdateSearchText נזרק. ממתינים לטעינה, כמו במסלול ההדגשה המדויקת.
      if (targetText.bloc.state is TextBookLoaded) {
        dispatch();
      } else {
        targetText.bloc.stream
            .firstWhere((state) => state is TextBookLoaded)
            .then((_) => dispatch())
            .catchError((_) {});
      }
      return;
    }

    if (incomingTab is PdfBookTab) {
      if (incomingTab.searchText.isEmpty) return;
      final targetPdf = _resolvePdfBookTab(existingTab, incomingTab);
      if (targetPdf == null) return;
      // החלה אטומית: השאילתה והתצורה יחד. עדכון שדה החיפוש לפני התצורה היה
      // מריץ את השאילתה החדשה עם התצורה הישנה.
      targetPdf.applyIncomingSearchConfiguration(
        ReadingTabSearchState(
          searchText: incomingTab.searchText,
          searchOptions: incomingTab.searchOptions,
          alternativeWords: incomingTab.alternativeWords,
          spacingValues: incomingTab.spacingValues,
          searchMode: incomingTab.searchMode,
          searchDistance: incomingTab.searchDistance,
          searchOrigin: incomingTab.searchOrigin,
          searchTemplate: incomingTab.searchTemplate,
          matchPolicy: incomingTab.matchPolicy,
        ),
        centerMatchPage: incomingTab.takeCenterSearchMatchPage(),
      );
    }
  }

  /// כלי פתוח מקבל את בקשת החיפוש של הטאב הנכנס, שאחרת נזרקת איתו.
  void _forwardToolQueryToExistingTab({
    required OpenedTab existingTab,
    required OpenedTab incomingTab,
  }) {
    if (existingTab is! ToolTab || incomingTab is! ToolTab) return;
    final query = incomingTab.queryInbox.take();
    if (query != null) existingTab.queryInbox.post(query);
  }

  TextBookTab? _resolveTextBookTab(
    OpenedTab existingTab,
    TextBookTab incomingTab,
  ) {
    if (existingTab is TextBookTab) {
      return existingTab;
    }
    // בפיצול מזהים ספר לפי מזהה, כדי לא לעדכן ספר בעל כותרת זהה.
    if (existingTab is CombinedTab) {
      for (final pane in leafPanes(existingTab)) {
        if (pane is TextBookTab && _isSameBook(pane, incomingTab)) {
          return pane;
        }
      }
    }
    return null;
  }

  PdfBookTab? _resolvePdfBookTab(
    OpenedTab existingTab,
    PdfBookTab incomingTab,
  ) {
    if (existingTab is PdfBookTab) {
      return existingTab;
    }
    if (existingTab is CombinedTab) {
      for (final pane in leafPanes(existingTab)) {
        if (pane is PdfBookTab && _isSameBook(pane, incomingTab)) {
          return pane;
        }
      }
    }
    return null;
  }

  /// מנווט טאב קיים למיקום של הטאב הנכנס (index ב‑TextBook, pageNumber ב‑PDF).
  /// משמש כשפתיחת סימניה/היסטוריה ממחזרת טאב קיים — המשתמש בחר מיקום ספציפי
  /// ולא רק את הספר.
  Future<void> _propagateNavigationToExistingTab({
    required OpenedTab existingTab,
    required OpenedTab incomingTab,
  }) async {
    if (incomingTab is PdfBookTab) {
      final targetPdf = _resolvePdfBookTab(existingTab, incomingTab);
      if (targetPdf == null) return;
      final targetPage = incomingTab.pageNumber;
      final noteAnchor = incomingTab.takePersonalNoteNavigationRequest();
      if (noteAnchor == null) targetPdf.rememberLocationForJump();
      if (noteAnchor != null) {
        targetPdf.pageNumber = targetPage;
        targetPdf.requestPersonalNoteNavigation(noteAnchor);
        return;
      }
      targetPdf.jumpToPage(targetPage);
      return;
    }

    if (incomingTab is TextBookTab) {
      final targetText = _resolveTextBookTab(existingTab, incomingTab);
      if (targetText == null) return;
      final targetIndex = incomingTab.index;
      final marker = incomingTab.markerReference;
      final anchorToSearch =
          marker == null &&
          incomingTab.searchOrigin == InBookSearchOrigin.globalResult &&
          incomingTab.initialSearchResultLines?.contains(targetIndex) == true &&
          incomingTab.searchText.isNotEmpty &&
          incomingTab.pinpointHighlight?.isNotEmpty != true &&
          incomingTab.highlightText.isEmpty &&
          incomingTab.permanentHighlightLine == null;
      double? resolveFraction(int line) {
        final state = targetText.blocState;
        if (state is! TextBookLoaded ||
            line >= state.content.length ||
            !state.isContentLineLoaded(line)) {
          return null;
        }
        final content = state.content[line];
        if (marker != null) {
          return bracketMarkerFractionForReference(content, marker);
        }
        return matchFractionInLine(
          content,
          incomingTab.searchText,
          searchOptions: incomingTab.searchOptions,
          alternativeWords: incomingTab.alternativeWords,
          spacingValues: incomingTab.spacingValues,
          isFuzzy: incomingTab.searchMode == SearchMode.fuzzy,
          searchDistance: incomingTab.searchDistance,
          matchPolicy: incomingTab.matchPolicy,
        );
      }

      // יעד שנקבע לפני שהקורא מחובר נשמר ומבוצע בחיבור; tab.index מתעדכן מיד.
      final anchor = incomingTab.lines.captureAnchor();
      final navigation = targetText.lines.scrollToLine(
        targetIndex,
        alignment: anchor?.alignment ?? 0,
        intraLineFraction: anchor?.intraLineFraction ?? 0,
        resolveFraction: anchor == null && (marker != null || anchorToSearch)
            ? resolveFraction
            : null,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        viewHint: anchor?.viewHint,
      );
      targetText.updateLinkSelection(incomingTab.linkSelectedLine);
      if (incomingTab.highlightWhenVisibleLine case final line?) {
        targetText.highlightLineWhenVisible(line);
      }
      if (!PluginTextReaderRegistry.instance.usesPlugin(targetText)) {
        unawaited(navigation);
        return;
      }
      await navigation;
    }
  }
}
