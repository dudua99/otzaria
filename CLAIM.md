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
