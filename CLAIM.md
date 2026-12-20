claim qa-4394k
time: 2026-12-20T13:27:43Z
worker: 99-U7
instructions: QA.md + notes/4394k.md + queue line
wip: wip/qa-4394k (none yet)
done so far:
- claimed
next: setup flutter, fetch branch feat/commentary-marker-spacing-4394f @ 312d97d05
heartbeat: 2026-12-20T13:37:03Z
done so far:
- flutter 3.50.1 at /tmp/w/flutter (needs apt libgtk-3-dev for super_native_extensions)
- new tests: branch 312d97d05 11/11 pass; base ff26065e3 + new tests: 9 fail, 2 pass (HTML gap 21.9px vs <12.5)
- diff read: print paths (book/preview/PDF, prebuilt=selected/commentaries/search, commentary content) covered; Word keepHtml + txt export unchanged
next: related suites -j 1 branch vs base (test/printing test/widgets/smart_text test/text_book), analyze/format/ui_lint, merge-tree
heartbeat: 2026-12-20T13:52:22Z (loop, suites running /tmp/w/run.sh)
done: prbody/4394k-qa 4318cd0d4 (2026-12-20T13:57:54Z) READY, branch head unchanged 312d97d05
