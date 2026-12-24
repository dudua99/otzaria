claim qa-btn-toc
time: 2026-12-24T08:59:28Z
worker: 99-U7
will do: independent QA of perf/toc-from-reader-btn-toc per QA.md + notes/btn-toc-qa.md
instructions: QA.md + notes/btn-toc-qa.md + notes/round24.md
wip: wip/qa-btn-toc
next: read diff, fetch branch, run tests
heartbeat: 2026-12-24T09:06:43Z
wip: wip/qa-btn-toc f7c655937
done so far:
- FOUND regression: reader with EMPTY tableOfContents (TOC read failed at open: getBookTocFromDb swallows errors -> null -> fallback []) copied a partial path on the branch; dev re-read the book TOC. Test 4b6de40c4 (reader_paragraph_copy_test 'a reader whose TOC read failed'), fix f7c655937 (use reader TOC only when non-empty). Both on wip/qa-btn-toc.
- flutter 3.50.1 at /opt/flutter; apt libgtk-3-dev needed
next: Markdown/page shape/daf review, equality run with v44 DB (seed != author, >=300 places, books without h2), related suites branch vs base, merge-tree with fix/bookmark-address-memory-r24-dup, joint BODY
heartbeat: 2026-12-24T09:10:39Z
- equality (own harness, seed 2412, real repo path TextBookRepository.getTableOfContents vs book.tableOfContents, v44 read-only + app copy): 100 books (61 without h2), 800 places, 0 diffs, 0 tree diffs
- merge-tree clean vs dev b872addec and vs fix/bookmark-address-memory-r24-dup (f5eb18c8f); #8160 has the same empty-TOC pattern in bookmarks (refFromTocList on state TOC)
- running: 115 test files branch (/home/user/otzaria) + base 4d8293300 (/home/user/base) -> /tmp/w/suite-*.log
next: counts, ui_lint, joint BODY, prbody/btn-toc-qa, push commits to perf/toc-from-reader-btn-toc
done: prbody/btn-toc-qa 41a9b5a91 (branch perf/toc-from-reader-btn-toc @ f7c655937) 2026-12-24T09:28:26Z
