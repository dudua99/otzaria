claim qa-ttl8633
claimed: 2026-12-31T18:48:01Z by worker 00-E
will do: independent QA per QA.md of prbody/ttl8633-fix, branch fix/daf-title-introductions-8633 @ fef5a18e1
instructions: QA.md + notes/dec31.md section ttl8633
wip: (none yet)
next: setup flutter, read diff
heartbeat: 2026-12-31T18:53:22Z
done so far:
- diff read; v45 lib downloaded to /root/lib45 (sha ok); flutter 3.50.1
next: fail-on-base, real data check of titleForPages incl. Leviticus/Numbers/Deut, related tests
heartbeat: 2026-12-31T18:58:39Z
- fail-on-base: compile error (titleForPages missing) OK; branch 17/17 in index_map_test
- real v45 all 5 books (3044 pages): titles well-formed, 16 intro pages (Genesis only)
- non-primary books cannot open daf view (openingsOf/isPrimary) -> haftarah carry-forward concern theoretical
running: related tests branch+base (/tmp/qa_branch.log /tmp/qa_base.log): flutter test -j 1 test/tzurat_hadaf test/text_book/bloc/text_book_bloc_test.dart test/tabs/models/text_tab_fixed_page_mode_test.dart test/plugins/bridge/plugin_bridge_reader_fixed_page_test.dart test/design_system/responsive/fixed_page_reader_responsive_test.dart  test/text_book/view/text_book_title_overflow_test.dart
next: analyze/format/ui_lint, merge-tree vs open PRs, verdict
done: prbody/ttl8633-qa 976bbed (READY, no code change; branch fix/daf-title-introductions-8633 @ fef5a18e1) 2026-12-31T19:05:57Z
