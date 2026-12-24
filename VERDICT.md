READY
QA of perf/commentators-tab-same-chapter-btn-comm3 by 99-U1 (session started 18:01Z 24.12; this session did not write btn-comm3). The branch head is now 1938859cf: one test commit added by this QA on top of 3adb3b453, fast-forward.
PR title: ביצועים: כרטיסיית המפרשים אינה קוראת שוב קישורים שכבר נטענו לפרק — Refs #1692

1. Hostile read of `_holdsAllTargetLinksFor` and the early return: no way found for state.links to lack part of the requested window while the check says true.
   - The apply with retainLines (reader loads) trims only outside window±margin, and it replaces `_appliedLinks` with its own window and signature. The tab's own load (forceLoadAll) has retainLines null.
   - `_releaseLinksOutsideWindow` keeps the union of the visible window and the loaded window.
   - Another book or a reload: `_resetLoadedLinksWindow` clears `_appliedLinks`.
   - An external UpdateLinks has bounds null, so the request reads.
   - "Commentaries below the line": the reader load replaces the signature, so the request reads (the branch has a test for this).
   - Last chapter (window clamped at the end) and empty chapters: covered by the real-data run in item 2.
   - Personal/attached links added while the tab is open: the tab shows only the commentators in its list (override or commentatorGroups, loaded when the tab's bloc opens). A NEW commentary title is therefore not shown after the click on dev either.
   - The only difference: an EXISTING user commentary that gets new links while the tab is open (re-import). Dev shows them at the next row click; the branch shows them at the next chapter pick or refresh, the same as the reader's own window skip. By code only, rare, not a blocker.
2. Real TextBookBloc + real repository on the real library v43 (other books than the author's): רש"י על בראשית, שולחן ערוך אורח חיים, משנה תורה הלכות שבת. Chapters in the order 0, 1, 0, n-2, 2, n-1 (back and forth, last chapter included). In every chapter a row was clicked before the chapter load ended, then every row was clicked. 336 clicks: the links of the clicked rows (sorted keys) are IDENTICAL dev against branch in all 336. Reads: dev 354, branch 280. A first run with a too-short wait showed differences on both sides; they were harness timing (the state was recorded before the load started), and they disappeared with a 300 ms quiet wait.
   Confirmed the limit the author describes: after a row clicked during the chapter load, the window becomes the row's, and the next rows read again like dev (250 of 318 row clicks in my sequence, because every chapter started with an early click). Only a smaller saving; the result is correct.
3. Mutation (each condition replaced by true, the branch's 7 tests). Killed: !_isLoadingLinks, window.end <= end. SURVIVED: window.start >= start. That condition matters: it is what makes a jump back to an earlier chapter (whose window ends inside the loaded one) read again. Added test 'פרק קודם, שסופו בתוך החלון שנטען, נקרא' (commit 1938859cf): it fails with the mutation and passes on the branch.
   The other survivors are guarded by another condition, so removing a single one changes nothing observable:
   - _pendingLinksReload / _pendingForceLoadIndices are null whenever _isLoadingLinks is false.
   - The book title is covered because _resetLoadedLinksWindow clears _appliedLinks.
   - The signatures and bounds of the loaded and applied loads are covered by each other and by linksLoading, which stays true until the apply emits.
   - awaitingInitialLinks: not reachable in the tab.
4. Weak (cgroup: 40% of 1 core, disk 100 MB/s, 3 GB RAM). The real bloc + repository on real v43, בראשית: the chapter, then 4 row clicks, 3 launches a side. Row click dev 1,800-2,271 ms (12 of 12 with a read of 34,107 links) against branch 7-11 ms (0 of 12). The chapter load is unchanged (3,424-3,544 against 3,416-3,518 ms). This confirms the direction of the author's in-app numbers.
5. merge-tree clean with upstream/dev 1df534c09 and with #8046, #8144, #8160, each alone and all together (dev+3 PRs+branch merged without conflict). test/text_book/bloc -j 2: branch 361 pass, 0 fail; dev 353 pass, 0 fail (+8 new tests). flutter analyze (changed files) clean; dart format clean; ui_lint --check clean.

Not checked: the real app on Windows; the real-app probe (I measured the bloc only; the in-app numbers in BODY are the author's); a library update while the tab is open (by code); re-import of a user commentary while the tab is open (by code).
Evidence: wip/qa-btn-comm3 (harnesses, eq2_dev.tsv / eq2_br.tsv, mutation.txt, cw_*.log).
