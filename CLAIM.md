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
heartbeat: 2026-12-22T10:07:10Z
done so far: v44 db at /tmp (sha ok). ForDB book_base_texts.csv (raw otzaria-library main) = exactly 2 rows (חוות דעת ביאורים/חדושים -> שו"ע יו"ד). v44: only those 2 non-Sefaria pairs; every Sefaria pair already prov2 (except 1 LINKER link 1318<-804, linker runs after seedAllMetadata). 1181/697 links all COMMENTARY, 0 ambiguous lines -> narrowing demotes nothing. scripts/qa/check7_provenance.py requires prov2 pairs ⊆ book_base_text: satisfied. App: only section_source_links + companion sync/commentary order use prov; declaredBase already true via family.
next: gradle test (needs LANG=C.UTF-8), fail-on-base, run applyBookBaseTexts on a copy of v44 with real csv, check7 before/after.
heartbeat: 2026-12-22T10:13:44Z
done so far: gradle (LANG=C.UTF-8, JDK25 /tmp) BookBaseTextsTest 6/6 on patch; on test-only (fix reverted) 6 tests 1 fail (expected {1=[2,2,2],4=[0]} was {1=[0,0,0],4=[0]}). Real applyBookBaseTexts on v44 copy (+leadsShelf column) with real csv: +1878 p2 (1181+697), rerun no change, 76ms. check7_provenance PASS before/after (5346->5348 pairs). narrowDeclaredBasesToSeif on patched copy: demoted 0 for these books. All 1878 links: siman of commentary Seifim entry == SA siman.
next: app path probe (wip/7850 zz_probe_7850_test.dart) on patched copy with Flutter 3.50.1, then write prbody/7850-qa
done: prbody/7850-qa c7526309941cb2b3dda246328b45a12de68dbc77
time: 2026-12-22T10:22:46Z
