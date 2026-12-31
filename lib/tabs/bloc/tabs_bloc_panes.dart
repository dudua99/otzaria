part of 'tabs_bloc.dart';

/// כרטיסיה משולבת וחלוניות: יצירה, פתיחה בחלונית צד, פירוק, יחס החלוקה,
/// החלפת צדדים, חלונית פעילה, סגירה וניתוק.
extension _TabsBlocPanes on TabsBloc {
  Future<void> _onCreateCombinedTab(
    CreateCombinedTab event,
    Emitter<TabsState> emit,
  ) async {
    final rightIndex = state.tabs.indexOf(event.rightTab);
    final leftIndex = state.tabs.indexOf(event.leftTab);

    if (rightIndex == -1 || leftIndex == -1) {
      debugPrint('ERROR: לא נמצאו הטאבים למצב side-by-side');
      return;
    }

    // פיצול הוא לשתי חלוניות בלבד: מיזוג טאב שכבר מפוצל היה מקנן אותו.
    if (event.rightTab is CombinedTab || event.leftTab is CombinedTab) return;
    // אותו טאב בשני הצדדים יוצר מפתח חלונית כפול.
    if (identical(event.rightTab, event.leftTab)) return;
    // אין מקום לשתי חלוניות קריאות: הטאבים נשארים כרטיסיות נפרדות.
    if (!canSplitReadingArea(this)) return;

    // שומרים על זהות החלוניות כדי לשמר את מצב הקריאה.
    final combinedTab = CombinedTab(
      rightTab: event.rightTab,
      leftTab: event.leftTab,
      isPinned: event.rightTab.isPinned || event.leftTab.isPinned,
    );

    final newTabs = List<OpenedTab>.from(state.tabs);

    final insertIndex = rightIndex < leftIndex ? rightIndex : leftIndex;

    // הסרה מהאינדקס הגבוה שומרת על האינדקס הנמוך.
    if (rightIndex > leftIndex) {
      newTabs.removeAt(rightIndex);
      newTabs.removeAt(leftIndex);
    } else {
      newTabs.removeAt(leftIndex);
      newTabs.removeAt(rightIndex);
    }

    newTabs.insert(insertIndex, combinedTab);
    if (identical(_activeLibraryTab, event.rightTab) ||
        identical(_activeLibraryTab, event.leftTab)) {
      _activeLibraryTab = combinedTab;
    }

    final active = state.activePane;
    final keepReading =
        active != null &&
        combinedTab.sibling(active) != null &&
        companionPairOf(combinedTab) != null;
    _emitAndSaveTabs(
      emit,
      newTabs,
      currentTabIndex: insertIndex,
      activePane: keepReading
          ? ActivePaneUpdate.set(active)
          : const ActivePaneUpdate.unchanged(),
    );
  }

  Future<void> _onOpenTabInSidePane(
    OpenTabInSidePane event,
    Emitter<TabsState> emit,
  ) async {
    final index = state.currentTabIndex;
    if (index < 0 || index >= state.tabs.length) {
      _disposeTabLater(event.tab);
      return;
    }
    final current = state.tabs[index];
    // פיצול הוא לשתי חלוניות בלבד, ואותו ספר בשני הצדדים יוצר כפילות.
    if ((event.fromTab != null && !identical(current, event.fromTab)) ||
        current is CombinedTab ||
        event.tab is CombinedTab ||
        identical(current, event.tab) ||
        _isSameBook(current, event.tab)) {
      if (!identical(current, event.tab)) _disposeTabLater(event.tab);
      return;
    }

    // אין מקום לשתי חלוניות קריאות: הספר נפתח ככרטיסייה, כמו בלי פיצול.
    if (!canSplitReadingArea(this)) {
      await _onOpenOrFocusTab(OpenOrFocusTab(event.tab), emit);
      return;
    }

    if (!_hasRoomForPluginTabs([event.tab], state.tabs)) {
      _disposeTabLater(event.tab);
      return;
    }
    _separateHistorySlots([event.tab]);
    final combinedTab = CombinedTab(
      rightTab: current,
      leftTab: event.tab,
      splitRatio: event.splitRatio,
      isPinned: current.isPinned,
    );
    final newTabs = List<OpenedTab>.from(state.tabs)..[index] = combinedTab;
    _inheritViewTime(current, combinedTab);
    if (event.tab.openedFromLibrary) _activeLibraryTab = combinedTab;

    _emitAndSaveTabs(
      emit,
      newTabs,
      currentTabIndex: index,
      activePane: ActivePaneUpdate.set(event.fromTab ?? event.tab),
    );
  }

  Future<void> _onExpandCombinedTab(
    ExpandCombinedTab event,
    Emitter<TabsState> emit,
  ) async {
    if (event.tabIndex >= 0 &&
        event.tabIndex < state.tabs.length &&
        state.tabs[event.tabIndex] is CombinedTab) {
      final combinedTab = state.tabs[event.tabIndex] as CombinedTab;
      final newTabs = List<OpenedTab>.from(state.tabs);
      final combinedIndex = event.tabIndex;

      // החלוניות חוזרות לרשימה בזהותן כדי לשמר את מצב הקריאה.
      final panes = leafPanes(combinedTab);
      final activePane = state.activePane;
      for (final pane in panes) {
        _inheritViewTime(
          combinedTab,
          pane,
          inheritLibraryOrigin: identical(pane, activePane),
        );
      }
      // ההצמדה עוברת לשתי החלוניות.
      if (combinedTab.isPinned) {
        for (final pane in panes) {
          pane.isPinned = true;
        }
      }
      newTabs.removeAt(combinedIndex);
      newTabs.insertAll(combinedIndex, panes);

      final activePaneIndex = panes.indexWhere(
        (pane) => identical(pane, activePane),
      );
      final newCurrentIndex =
          combinedIndex + (activePaneIndex < 0 ? 0 : activePaneIndex);

      _emitAndSaveTabs(emit, newTabs, currentTabIndex: newCurrentIndex);
      // אין לשחרר את העוטף, כי החלוניות ממשיכות להיות מוצגות.
    }
  }

  Future<void> _onUpdateSplitRatio(
    UpdateSplitRatio event,
    Emitter<TabsState> emit,
  ) async {
    final current = state.currentTab;
    if (current is! CombinedTab) return;
    // SplitPaneView כבר כתב את היחס ל-node הנכון; forceUpdate כאן בונה מחדש את
    // תוכן כל הכרטיסיות, וכתיבה ל-currentTab דורסת טאב מפוצל אחר.
    _scheduleSave(state.tabs, state.currentTabIndex);
  }

  /// אינדקס הטאב שאירוע חלונית פועל עליו, או `null` אם אינו קיים.
  int? _paneEventTabIndex(int? requested) {
    final index = requested ?? state.currentTabIndex;
    if (index < 0 || index >= state.tabs.length) return null;
    return index;
  }

  Future<void> _onSwapSideBySideTabs(
    SwapSideBySideTabs event,
    Emitter<TabsState> emit,
  ) async {
    final tabIndex = _paneEventTabIndex(event.tabIndex);
    if (tabIndex == null) return;
    final current = state.tabs[tabIndex];
    if (current is! CombinedTab) return;

    // החלפה בזהות שומרת על מצב הקריאה של החלוניות.
    final newTabs = List<OpenedTab>.from(state.tabs);
    newTabs[tabIndex] = current.copyWith(
      rightTab: current.leftTab,
      leftTab: current.rightTab,
      splitRatio: 1.0 - current.splitRatio,
    );

    _inheritViewTime(current, newTabs[tabIndex]);
    final active = tabIndex == state.currentTabIndex ? state.activePane : null;
    _emitAndSaveTabs(
      emit,
      newTabs,
      activePane: active == null
          ? const ActivePaneUpdate.unchanged()
          : ActivePaneUpdate.set(active),
    );
  }

  void _onSetActivePane(SetActivePane event, Emitter<TabsState> emit) {
    final current = state.currentTab;
    if (current == null) return;
    // החלונית הפעילה חייבת להיות בטאב המוצג.
    if (!leafPanes(current).any((pane) => identical(pane, event.pane))) return;
    if (identical(state.activePane, event.pane)) return;
    emit(state.copyWith(activePane: ActivePaneUpdate.set(event.pane)));
  }

  Future<void> _onClosePane(ClosePane event, Emitter<TabsState> emit) async {
    final index = state.tabs.indexWhere(
      (tab) => tab is CombinedTab && tab.sibling(event.pane) != null,
    );
    if (index == -1) return;

    final combined = state.tabs[index] as CombinedTab;
    final survivor = combined.sibling(event.pane)!;
    // החלונית השורדת יורשת את ההצמדה.
    if (combined.isPinned) survivor.isPinned = true;

    final newTabs = List<OpenedTab>.from(state.tabs);
    newTabs[index] = survivor;
    _inheritViewTime(combined, survivor);

    _emitAndSaveTabs(emit, newTabs);

    // אין לשחרר את הטאב המפוצל כי האחות ממשיכה להיות מוצגת.
    _disposeTabLater(event.pane);
  }

  Future<void> _onDetachPane(DetachPane event, Emitter<TabsState> emit) async {
    final index = state.tabs.indexWhere(
      (tab) => tab is CombinedTab && tab.sibling(event.pane) != null,
    );
    if (index == -1) return;

    final combined = state.tabs[index] as CombinedTab;
    final survivor = combined.sibling(event.pane)!;
    // ההצמדה עוברת לשתי החלוניות, כמו בפירוק מלא של הטאב המפוצל.
    if (combined.isPinned) {
      survivor.isPinned = true;
      event.pane.isPinned = true;
    }

    final newTabs = List<OpenedTab>.from(state.tabs);
    newTabs[index] = survivor;
    final insertIndex = event.insertIndex.clamp(0, newTabs.length);
    newTabs.insert(insertIndex, event.pane);
    _inheritViewTime(combined, event.pane);
    _inheritViewTime(combined, survivor, inheritLibraryOrigin: false);

    // החלונית שנגררה החוצה נשארת מול העיניים, כמו גרירת כרטיסיה בדפדפן.
    _emitAndSaveTabs(emit, newTabs, currentTabIndex: insertIndex);
    // אין לשחרר דבר: שתי החלוניות ממשיכות להיות מוצגות ככרטיסיות.
  }
}
