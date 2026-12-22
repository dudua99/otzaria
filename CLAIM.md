claim fix-lib7988 — worker 99-U10
2026-12-22T06:28:25Z claimed -> prbody/lib7988-fix
instructions: notes/lib7988.md (research + patch only)
next: read prbody/lib7975-fix for how others got the v44 DB; clone SeforimLibrary
2026-12-22T06:42:04Z progress:
done so far:
- v44 DB (v44-20261218123905, sha ok): book 5814 "ספר הערוך" (Sefaria), 8400 lines, toc = 24 (book, הקדמה, 23 letters). 8329 entry lines open with <b><big>HEADWORD</big></b> (1 outlier: line 9 "בשבת" continuation)
- precedent: isNumberedParagraph headings on the paragraph line itself (SefariaBookPayloadReader); Radak dictionary (6063) has 2126 per-root toc entries
- patch written in SeforimLibrary (SefariaImportText.kt entryHeadword + reader 6 lines) + SefariaHeadwordEntriesTest.kt (local clone /tmp/w/lib)
running: gradle :sefariasqlite:jvmTest (local build copy without Android plugin; dl.google.com blocked)
next: test result, write prbody/lib7988-fix with patch file
2026-12-22T06:53:30Z progress: patch tests pass (3+2), new arukh test fails without the reader lines; running full :sefariasqlite:jvmTest (local SLbuild copy: Android plugin + compose stub removed, JDK 25 Temurin, LC_ALL=C.UTF-8)
2026-12-22T06:56:44Z done: prbody/lib7988-fix 0347d64d0732172934f526b45ad745409eb2cb48
