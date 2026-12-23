claim: fix-8086a
time: 2026-12-23T12:17:44Z
worker: 99-U10
instructions: WORKER.md + FIX.md + notes/8086a.md + notes/in/8086.md
wip: none yet
next: setup flutter, get v44 DB, measure find-ref queries on dev

update 2026-12-23T12:25:15Z:
done so far: env: flutter 3.50.1 at /tmp/w/flutter, v44 DB (sha256 13ba97ef… OK) at /tmp/w/seforim.db, apt libgtk-3-dev (needed by super_native_extensions build). Harness test (not committed) = flutter test with Settings keyDbEffectivePath=/tmp/w/seforim.db + buildFindRefRepository().findRefsConcurrently(q).
done so far: dev 5d9aabf7e: "אייגר חולין"/"איגר חולין"/"רעא חולין" -> only 2684 + 884, book 7808 (חידושי רע״א על תלמוד בבלי; acronyms only full names; TOC level 2 'חולין') NOT in results => case 4b (bug still on dev)
next: full table, tag 0.9.98.3 comparison, root cause in find_ref_repository _planTocLookups
