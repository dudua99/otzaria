claim: qa-lib7988b
time: 2026-12-31T08:18:50Z
worker: 00-D
instructions: QA.md + notes/dec31.md section lib7988b + prbody/lib7988b-fix + LIB_BUILD.md
next: read prbody/lib7988b-fix, apply patches on SeforimLibrary otzaria @ 75318fe9, verify
heartbeat: 2026-12-31T08:22:54Z
done: SeforimLibrary cloned at 75318fe9 (= upstream otzaria head), 3 patches applied cleanly (c9082a3d d741df5f b3d496ef locally). JDK 25 from github temurin; gradle init script mirrors Maven Central to maven-central.storage-download.googleapis.com (repo1 = 429); android plugins removed locally + androidx Stable stub (local only).
running: ./gradlew :sefariasqlite:jvmTest on QA head
next: base run, review diff, app-side checks (bookmarks by line index, TOC size 5785), real export reader numbers if time
heartbeat: 2026-12-31T08:26:32Z
done: review: line natural key = sha1("CT:"+content) (IdAllocatorBindings.lineNaturalKeyHash) -> headings do not move line ids; isHeading by content only. v44 counts match BODY (5814: 24 toc/8400 lines; 5812: 25/2093; 3754: 28/234; precedent 6063 2126). FINDING: Aruch root is level 0 = book title -> app drops it, letters are level 1 -> expanded by default (toc_navigator_internals.dart flattenVisibleToc) -> default TOC shows all ~5,785 entries (Shorashim: letters level 2, collapsed).
export: SefariaExport 2026-12-29_15-44-52533501504-1 downloaded (sha ok), 3 books extracted to /tmp/sx/ex
running: :sefariasqlite:jvmTest on head (LC_ALL=C.UTF-8 needed: non-ASCII test class names)
next: local dump harness (/tmp/sx/QaDump7988Test.kt) head vs base: line hashes/refs/headings; write BODY/VERDICT
heartbeat: 2026-12-31T08:31:59Z
done: head jvmTest 1456/0/0; real-export dump head vs base: line key hashes 0 diff of 10727, refs identical (10648), headings only added (5761+1613), 5 Tikkun part titles; findings: 2 non-headword entries ((א"ב Alef 27, [פפויא] Tet 37), app default TOC expands all Aruch entries. merge-tree vs SeforimLibrary PR 309: clean.
running: base jvmTest count
next: push prbody/lib7988b-qa (patches unchanged + BODY + VERDICT)
done: prbody/lib7988b-qa 39de79469
