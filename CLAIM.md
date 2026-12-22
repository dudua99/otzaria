claim qa-7850
worker: 99-U1
started: 2026-12-22T09:58:43Z
what: independent QA of prbody/7850-fix (library patch SeforimLibrary baseProvenance) per notes/libq-2212.md + QA.md
instructions: QA.md + notes/libq-2212.md
wip: wip/qa-7850 (none yet)
next: clone SeforimLibrary baseProvenance, apply patches, check real data
heartbeat: 2026-12-22T10:01:00Z
done so far: SL otzaria dce4662 unchanged (patch base ok); pipeline order checked (seedAllMetadata after appendOtzaria, before synthesizeSeifimAltToc/narrowing; release runs generateSeforimDb fully); patches apply (git am) on dce4662.
running: ./gradlew :sefariasqlite:jvmTest --tests '*BookBaseTextsTest*' with JDK25 (github temurin) + prbody/lib7315r local_workarounds.diff + Stable stub; downloading v44 seforim-schema7.db.zst parts (manifest sha 13ba97ef...)
next: fail-on-base for test; real v44: book_base_text pairs from ForDB, links per pair changing, narrowing interplay; DCO check
