claim: qa-lib8642
started: 2026-12-31T21:53:27Z (worker 00-F)
what: independent QA per QA.md of prbody/lib8642-fix (dudua99/SeforimLibrary fix/split-book-names-8642 @ 92b3d5c)
instructions: QA.md + notes/dec31.md section lib8642
wip: wip/qa-lib8642 (none yet)
done so far: -
next: setup SeforimLibrary checkout, build, rerun tests base vs branch
heartbeat: 2026-12-31T22:00:06Z
wip: none (QA, no code yet)
done so far: diff read (2 files, retitleRetainedHeading); ForDbTitleGate / scripts/qa/common.py split checks use heRef+title+line ids only (unaffected); local build needs JDK25 (apt openjdk-25-jdk-headless) and removing android plugin/compose runtime locally (dl.google.com blocked); Maven Central 429s -> retry loop
next: SefariaPeriMegadimSplitTest base(a6d85ff) vs branch, full :sefariasqlite:jvmTest, hardening review of tocText insert
