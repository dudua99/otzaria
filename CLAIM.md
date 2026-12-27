claim: fix-lib8166
start: 2026-12-27T05:09Z by worker 00-C
instructions: FIX.md + notes/ms27.md section lib8166 (no notes/in/8166.md exists; issue text via search API)
wip: wip/fix-lib8166 (not yet)
done so far:
- data: v44 DB = SeforimLibrary release v44-20261218123905 seforim-schema7.db.zst.part-000/001; Sefaria export = github.com/Otzaria/SefariaExport/releases/download/2026-12-17_17-12-50085246524-1/sefaria-exports-2026-12-17_17-12-50085246524-1.tar.zst (links/*.csv)
- ROOT (example): CSV row "Exodus 16:15-30,Ibn Ezra on Exodus 16:31:1" BLANK type; typed home "Exodus 16:31" commentary. inferBlankConnectionType keeps same-chapter blank rows as COMMENTARY (prov 2) -> v44 link 2->3619 COMMENTARY שמות טז,טו -> אבן עזרא טז,לא,א.
- plan: extend the #310 seifHomes gate (SefariaLinksImporter) to Tanakh base texts, with base RANGES (16:15-30) handled.
- CSV simulation: 22516 blank Tanakh-commentary rows; 6407 same chapter; 5418 would demote (206 books), 983 no typed home kept.
next: precision check of the 5418 by text (does the comment cite the other verse?), then patch + test.
