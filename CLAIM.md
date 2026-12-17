claim qa-7666 — worker 00-G — 2026-12-17T13:59:32Z
QA per QA.md of prbody/7666-fix: branch fix/page-shape-selection-drag-outside-7666 head c825101ed
instructions: QA.md + notes/7666.md
wip: wip/qa-7666 (none yet)
done so far: -
next: setup flutter, fetch branch, fail-on-base proof
heartbeat 2026-12-17T14:13:27Z: done: flutter 3.50.1 installed (needs apt libgtk-3-dev for super_native_extensions); fail-on-base proven (4 new tests fail on dev e0293da15, all 84 pass in the 2 files on branch). running suites test/text_book test/widgets test/pdf_book test/tzurat_hadaf test/book_common -j 1 on branch (/home/user/otzaria) and base (/home/user/base). next: diff review, analyze/format/ui_lint, merge-tree, write prbody/7666-qa
