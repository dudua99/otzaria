qa-load-hidden (00-G, 27.12) - checks done, real-app measurement NOT done yet.
Branch perf/hidden-tab-font-load-hidden @ c73895501 on upstream/dev 5d32e38bf. No QA commits pushed.

Done and verified:
- the 2 new tests (text_book_hidden_tab_settings_test.dart) FAIL on dev (both, verifyNever UpdateFontSize) and PASS on the branch.
- related tests = the 41 files that import text_book_screen.dart or reading_screen.dart (related41.txt), flutter test -j 1:
  branch 654 passed / 0 failed; base (dev, 40 files without the new one) 652 passed / 0 failed.
- dart analyze + dart format --set-exit-if-changed on both touched files: clean.
- merge-tree: clean vs dev; open PRs touching text_book_screen.dart: #8309 #8306 #8156 #7528 #3036 clean on dev and on the branch; #6220 conflicts on dev already (no new conflict).
- code review (lib +51/-1):
  * deferral only when TickerMode is off AND the tab is not a leaf of TabsBloc.currentTab -> split panes (leafPanes) and a full-screen route over the shown tab keep the immediate path.
  * reparenting / another window: the TickerMode listener is the fallback (the TabsBloc subscription is bound to the TabsBloc of initState).
  * quick sequences: A->B->A while hidden = no-op at show; change, show, hide, change = second snapshot. OK.
  * font size of a tab is not persisted (tabs toJson has no fontSize), so a hidden tab closed before being shown loses nothing.
  * font family / nikud / punctuation reloads stay immediate (unchanged code path).
- OPEN, not proven: enablePerBookSettings + a book with its own font size + the tab still LOADING while hidden + a global font change in that window. Reasoning: dev sends UpdateFontSize(global) at once (pending), then _loadPerBookSettings applies the book's size on the first TextBookLoaded = book size wins; the branch applies the global size at show, after the book's size. A widget test with a real per-book file (AppPaths.debugOverrideDataRootPath + TextBookPerBookSettings.mutate in runAsync) never reached _loadPerBookSettings, on dev either (captured sizes [30] on both), so it is NOT shown to be real. Background tabs are built only when first shown (PageView + keep-alive), so the window is "shown, switched away within the load time, and the global font changed in that time".
  Possible 3-line guard if it is real: in _loadPerBookSettings after UpdateFontSize(settings.fontSize!) set _fontDefaultsBeforeHidden = _fontDefaultsBeforeHidden?.copyWith(fontSize: context.read<SettingsBloc>().state.fontSize).

NEXT (for the takeover):
1. Real app, per prbody/load-hidden-fix VERDICT: build tool/perf_probe/hidden_tabs_probe.dart from wip/fix-load-hidden (db5d513b5) on dev and on the branch (flutter build linux --profile -t ...; native deps per notes/linuxshots/SHOTS.md), library v44 (SHA check), run load-hidden-data/htrun.sh <bundle> <out> [weak] with HT_NOMARK=1, 5 interleaved runs per side normal + weak; compare with htshow.py. Check: font-change build ms and builds count, switching to a background tab right after a font change (+8 ms claimed), rest/scroll/normal tab switch unchanged, the first frame of the shown tab has the NEW font (no old-font frame).
2. Decide the per-book question above (real app: per-book on, open book A with its own size, switch away at once, change global size, switch back).
3. Write prbody/load-hidden-qa (BODY = prbody/load-hidden-fix BODY or VERDICT-derived + QA numbers) with the counts above.
