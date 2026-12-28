claim fix-8390
worker: 00-F
heartbeat: 2026-12-28T12:03:14Z
instructions: FIX.md + notes/new28.md section 8390
wip: wip/fix-8390 304fbf910
done so far:
- reproduced: reader.getSectionTextMap / findTextOccurrences return '' for a line the open reader has not loaded (loadedLineFlags false); test test/plugins/bridge/plugin_section_unloaded_line_test.dart fails on dev (commit fe7d09cbb)
- fix 304fbf910 in _loadPluginTextSection: unloaded line read via TextBookRepository.getBookContentRange, reader profile kept
- getBookContent with open windowed reader is fine (guard test)
next: flutter test -j 1 test/plugins/bridge on branch and ../base; analyze; ui_lint; merge-tree vs open PRs; prbody/8390-fix
done: prbody/8390-fix 3055fe6 (2026-12-28T12:20:03Z)
