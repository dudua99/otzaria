claim: qa-lib7988b
time: 2026-12-31T08:18:50Z
worker: 00-D
instructions: QA.md + notes/dec31.md section lib7988b + prbody/lib7988b-fix + LIB_BUILD.md
next: read prbody/lib7988b-fix, apply patches on SeforimLibrary otzaria @ 75318fe9, verify
heartbeat: 2026-12-31T08:22:54Z
done: SeforimLibrary cloned at 75318fe9 (= upstream otzaria head), 3 patches applied cleanly (c9082a3d d741df5f b3d496ef locally). JDK 25 from github temurin; gradle init script mirrors Maven Central to maven-central.storage-download.googleapis.com (repo1 = 429); android plugins removed locally + androidx Stable stub (local only).
running: ./gradlew :sefariasqlite:jvmTest on QA head
next: base run, review diff, app-side checks (bookmarks by line index, TOC size 5785), real export reader numbers if time
