// Paste inside main() of test/text_book/view/text_book_screen_actions_test.dart
// (uses its private helpers). Output on dev 68c5cad04:
// FACT panel rect Rect.fromLTRB(838.0, 70.0, 1188.0, 785.0)
// FACT ctrl+wheel over commentary: [UpdateFontSize(21.0)]
// FACT trackpad pinch over commentary: [UpdateFontSize(23.4...), UpdateFontSize(28.8)]
  testWidgets('FACTCHECK 8351: ctrl+wheel and pinch over commentary pane', (
    tester,
  ) async {
    final book = TextBook(title: 'ספר בדיקה');
    final bloc = _TestTextBookBloc(_loadedState(book, showSplitView: true));
    final tab = TextBookTab(
      book: book,
      index: 0,
      blocOverride: bloc,
      commentaryPaneOpen: true,
    );
    final tabsBloc = _TestTabsBloc(TabsState(tabs: [tab], currentTabIndex: 0));
    final settingsBloc = _TestSettingsBloc(SettingsState.initial());
    final notesBloc = StubPersonalNotesBloc();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await bloc.close();
      await notesBloc.close();
      await tabsBloc.close();
      await settingsBloc.close();
      tab.dispose();
    });
    await _setSurfaceSize(tester, const Size(1200, 800));
    await _pumpTextBookScreen(
      tester,
      tab: tab,
      textBookBloc: bloc,
      tabsBloc: tabsBloc,
      settingsBloc: settingsBloc,
      focusRepository: focusRepository,
      shamorZachorDataProvider: shamorZachorDataProvider,
      shamorZachorProgressProvider: shamorZachorProgressProvider,
      bookmarkBloc: bookmarkBloc,
      personalNotesBloc: notesBloc,
      tourCubit: tourCubit,
      isInCombinedView: false,
    );
    await tester.pumpAndSettle();
    final panel = find.byType(TabbedCommentaryPanel);
    expect(panel, findsOneWidget);
    final c = tester.getCenter(panel);
    print('FACT panel rect ${tester.getRect(panel)}');
    bloc.receivedEvents.clear();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    final mouse = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(mouse.hover(c));
    await tester.sendEventToBinding(mouse.scroll(const Offset(0, -100)));
    await tester.pump();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    print('FACT ctrl+wheel over commentary: ${bloc.receivedEvents}');
    bloc.receivedEvents.clear();
    final pad = TestPointer(2, PointerDeviceKind.trackpad);
    await tester.sendEventToBinding(pad.panZoomStart(c));
    await tester.pump();
    await tester.sendEventToBinding(pad.panZoomUpdate(c, scale: 1.3));
    await tester.pump();
    await tester.sendEventToBinding(pad.panZoomUpdate(c, scale: 1.6));
    await tester.pump();
    await tester.sendEventToBinding(pad.panZoomEnd());
    await tester.pumpAndSettle();
    print('FACT trackpad pinch over commentary: ${bloc.receivedEvents}');
  });
