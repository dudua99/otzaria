claim: fix-lib8166
start: 2026-12-27T05:09Z by worker 00-C
instructions: FIX.md + notes/ms27.md section lib8166 (no notes/in/8166.md exists; issue text via search API)
wip: wip/fix-lib8166 3dc968d (patches/ = SeforimLibrary commits on otzaria@eefb4960, analysis/ = scripts)
done so far:
- data: v44 DB = SeforimLibrary release v44-20261218123905 seforim-schema7.db.zst.part-000/001; Sefaria export = github.com/Otzaria/SefariaExport/releases/download/2026-12-17_17-12-50085246524-1/sefaria-exports-2026-12-17_17-12-50085246524-1.tar.zst (links/*.csv)
- ROOT (example): CSV row "Exodus 16:15-30,Ibn Ezra on Exodus 16:31:1" BLANK type; typed home "Exodus 16:31" commentary. inferBlankConnectionType keeps same-chapter blank rows as COMMENTARY (prov 2) -> v44 link 2->3619 COMMENTARY שמות טז,טו -> אבן עזרא טז,לא,א.
- plan: extend the #310 seifHomes gate (SefariaLinksImporter) to Tanakh base texts, with base RANGES (16:15-30) handled.
- CSV simulation: 22516 blank Tanakh-commentary rows; 6407 same chapter; 5418 would demote (206 books), 983 no typed home kept.
- precision: 5084/5418 map to v44 COMMENTARY links (3658 comment lines); lines left with no COMMENTARY: 0. DH check: 4280 dh matches home, 99 matches demoted verse (read: mostly explicit citations). Random 100 (seed 8166) read: ~96 clear citations, 4 doubtful, 0 true home.
- helper accepting base ranges: extra effect on export = 3 SA rows (all citations), 0 Mishnah.
- SeforimLibrary base branch = otzaria (NOT master). Test commit 4f6b856f (SefariaTanakhVerseCitationTest) on fix/tanakh-verse-citation-8166; fix in working tree.
- build locally: JDK25 from github adoptium temurin25 jdk-25.0.5+8; local-only noandroid.py (drop android plugin + stub androidx Stable); never commit those.
next: run :sefariasqlite:jvmTest base (running) and branch; commit fix; write prbody/lib8166-fix (BODY, VERDICT, patch, TABLE).
done: prbody/lib8166-fix 29131b4 (2026-12-27T05:40:59Z)
