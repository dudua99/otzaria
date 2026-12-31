claim fix-out8656
time: 2026-12-31T20:47:00Z
worker: 00-E
what: scout #8656 (Menachot PDF outline daf 58 missing) per notes/dec31.md out8656 + FIX.md
instructions: notes/dec31.md section out8656 + FIX.md
done so far:
- talmud_bavli_latest.tar.zst (otzaria-library release library-links-52540875946-1-e4e8c788ffa2) -> מנחות.pdf, 217 pages, ModDate 2025-07-01
- outline via pdfium (same calls as pdfrx _getOutlineNodeSiblings): 218 nodes, root 'מנחות' + 217 amud rows; 'דף נח.'->p113 'דף נח:'->p114 present; page text headers match labels
- => file is NOT missing the row; suspect app: groupPdfOutlineByChapters (chapter starts from alt_toc Chapters + textToPdfPage)
next: download v44 DB, compute Menachot chapter starts + PDF pages, run groupPdfOutlineByChapters in a test with the real outline
done: prbody/out8656-fix 022c6fc08 (NOT READY, NEEDS REPORT: file and app both have daf נח)
