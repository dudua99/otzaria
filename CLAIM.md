claim: fix-lib1559
time: 2026-12-23T10:57:12Z
worker: 99-U7
instructions: WORKER.md + notes/olib23.md (general + lib1559)
wip: none yet
next: read notes

update 2026-12-23T11:00:22Z:
done so far: source = Sefaria export Siddur_Edot_HaMizrach text["Song of Songs"] (16 paragraphs; versions Torat Emet 357 / Shaliehsaboo); DB built by SeforimLibrary sefariasqlite importer (cleanSefariaLine keeps text as-is). Letters identical to Tanakh Song of Songs (Miqra al pi ha-Masorah) apart from paseq thin-spaces and a repeated last verse in <small>. 3 ketiv/qere places (1:17, 2:13, 4:9) siddur "(K) Q" vs Tanakh mam-kq "(K) [Q]". otzaria-library has no override place for Sefaria text.
next: confirm stored lines in v44 DB (downloading seforim-schema7 parts to /tmp/w), links pointing into these lines, then write prbody/lib1559-fix

takeover: 2026-12-23T12:28:20Z from e9a33bb9472b3d8fb9e47aae066f7c918fbdf50e (no heartbeat for 88 min)
worker: 99-U8
next: continue from 'next:' above (confirm v44 DB lines, links/TOC, then prbody/lib1559-fix)

update 2026-12-23T12:31:06Z (99-U8):
done so far: v44 DB (v44-20261218123905) decompressed at /tmp/w/db; book 1400 'סידור נוסח עדות המזרח' source=Sefaria, שיר השירים = lineIndex 969..986 (h2 + 2 intro <small> lines + 16 paragraph lines; verses only separated by ׃, paragraphs by <br><br>; K/Q as '(K) Q' plain). Tanakh book 31: one verse per line '(א) ...', K/Q as span mam-kq '(K) [Q]'.
next: links/TOC into lines 969-986, other siddurim, SeforimLibrary override mechanism, then prbody

update 2026-12-23T12:33:23Z (99-U8):
done so far: letters of siddur lines 972-980 == Tanakh שיר השירים letters exactly, except the repeated last verse (ח,יג) in <small> in line 980 (python difflib on letters only). 118 sof-pasuq = 117 verses + repeat. Other siddurim: 1399 סידור ספרד לשבת = verse per line '(א) ...'; 1401 סידור ספרד = chapter per line, verses run together (like Edot). Char data in lines 969-984: 0 link anchors, divine names built post-process from DB (BuildLineDivineNames). SeforimLibrary@81d2a2d49 has per-book text corrections (SefariaMekhiltaTextCorrection, applied in SefariaImportModels.storedLines + SefariaVersionsImporter). JDK25 at /tmp/w/jdk (temurin github download).
plan: SeforimLibrary patch: new correction for Siddur Edot HaMizrach / Song of Songs: <br> after each verse + K/Q as mam-kq '(K) [Q]' like Tanakh; unit test; no line count change (15 links into Tanakh keep their lines).
next: verify Sefaria ref name of the node in the export, write the Kotlin correction + test

update 2026-12-23T12:41:53Z (99-U8): patch written in /tmp/w/sl (SefariaSiddurSongOfSongsLayout.kt + 2 call sites); building with local Maven mirror (dl.google.com blocked -> android plugin stripped locally, never committed). next: compile + unit test, then format-patch + prbody

update 2026-12-23T12:51:08Z (99-U8): SefariaSiddurSongOfSongsLayoutTest 6/6 + SefariaMekhiltaTextCorrectionTest 9/9 pass (gradle :sefariasqlite:jvmTest, JDK25, LC_ALL=C.UTF-8, -I /tmp/w/mirror.init.gradle). next: run on real v44 lines 969-984 (temp test), full sefariasqlite suite, format-patch, prbody

update 2026-12-23T12:52:50Z (99-U8): real v44 lines 969-984 through the Kotlin code: 9 verse lines changed, +98 <br>, 3 K/Q spans, plain text identical in all 16 lines. Export check (Sefaria-Export-Archive@3f10136 schemas/Siddur_Edot_HaMizrach.json): node "Song of Songs" JaggedArray depth 1, 16 segments. RUNNING full suite: cd /tmp/w/sl && ./gradlew -I mirror.init.gradle :sefariasqlite:jvmTest (log /tmp/w/gradle_full.log). next: format-patch + prbody

done: prbody/lib1559-fix 3e46b2a49d5ac18f3e2aa79e7f7992d6e3838a91 (2026-12-23T12:57:54Z, 99-U8)
