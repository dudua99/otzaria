claim lib7988b by worker 00-G at 2026-12-31T05:59:10Z
instructions: WORKER.md + FIX.md + notes/dec31.md section lib7988b + prbody/lib7988-fix + LIB_BUILD.md
next: read prbody/lib7988-fix, rebase patch on SeforimLibrary upstream

takeover: 2026-12-31T07:32:30Z from fed05281a (worker 00-C)
instructions: WORKER.md + FIX.md + notes/dec31.md section lib7988b + prbody/lib7988-fix + LIB_BUILD.md
next: read prbody/lib7988-fix, rebase patch on SeforimLibrary upstream
done so far: SeforimLibrary 75318fe9 cloned, old patch (2af9833) applies cleanly; otzaria-library#1942 read (Arukh: one heading per run of identical bold entries; Tikkun: section_titles.json). SeforimLibrary #343 (merged 31.12) already has the 20 chapter topics of Tikkun Middot HaNefesh in section_topics.tsv; the 5 part (חלק) titles are missing.
running: downloads v44 DB (/tmp/w/db) + Sefaria export 2026-12-29 (/tmp/w/sef.tar.zst)
next: rework patch (dedupe consecutive entries like #1942, add Hafla'ah she-ba'Arakhin if same structure, 5 part rows in section_topics.tsv), tests, counts per book from export
heartbeat: 2026-12-31T07:33:50Z
done: Sefaria export 2026-12-29 (sha aa65fbeb) + v44 DB at /tmp/w (redownloadable). Facts: Arukh 8329 bold-big entries, 2568 consecutive repeats -> 5761 headings with #1942 dedupe; Hafla'ah ShebaArakhin (Sefaria book 5812) uses <b>headword</b>, Letter nodes 2059 bold openings, 340 consecutive repeats, skip 'נשלם…' lines and Introduction/Addenda nodes. Gradle builds with local workarounds (mirror in settings, Android off, Stable stub, JDK 25 /root/jdk25).
next: implement rule in SefariaImportText.kt + reader (refPrefix ', Letter '), tests, real-export counts
heartbeat: 2026-12-31T07:41:07Z
done: SeforimLibrary branch fix/arukh-entry-headings-7988 (local /home/user/sl) on 75318fe9: test commit + entries fix + Tikkun parts. Real export counts: Arukh +5761 level-2, Hafla'ah +1613, Tikkun 5 part titles; refs identical, lines identical except 5 Tikkun heading lines.
running: full :sefariasqlite:jvmTest branch + base
next: push patch files to prbody/lib7988b-fix (no push access to SeforimLibrary fork assumed), BODY/VERDICT
heartbeat: 2026-12-31T07:45:46Z
done: prbody/lib7988b-fix 07146c2fb (patches 0001-0003 for SeforimLibrary on 75318fe9: 55e080b6, 38d6c359, 9a76f50c)
