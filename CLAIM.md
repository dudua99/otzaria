claim qa-8393
started: 2026-12-28T12:27:23Z
worker: 00-C
instructions: QA.md + notes/new28.md section 8393 + prbody/8393-fix
wip: wip/qa-8393 (none yet)
next: read QA.md, clone SeforimLibrary, review branch fix/maharsha-tosafot-base-8393 @ f4dd62c62c0b
heartbeat: 2026-12-28T12:30:10Z
done so far:
- SeforimLibrary cloned /home/user/w/sl, branch fix/maharsha-tosafot-base-8393 @ f4dd62c6 on main 7dbe66d8; diff read
- Sefaria export 2026-12-17_17-12-50085246524-1 downloaded (github release download of Otzaria/SefariaExport works; .tar.zst via python zstandard)
- real schemas: Tosafot on X = dependence Commentary, many_to_one; Maharsha = Commentary, base_text_mapping null -> sameTractateHeTitle ok, derived links unaffected
- SUSPECT regression: InheritChaptersAltTocPostProcess.chooseDafBoundaryBase returns null when any declared base is not a Chapters base (Tosafot) -> Maharsha loses daf donor
next: download v44 DB (SeforimLibrary release v44-20261218123905, seforim-schema7.db.zst.part-000/001), check Maharsha alt_toc + book_base_text; run module tests base vs branch
heartbeat: 2026-12-28T12:33:18Z
- v44 DB checked (release v44-20261218123905): book_base_text of all Maharsha = tractate only (also the 9 chained); 29/30 Maharsha halachot volumes have their own alt structure; only Moed Katan (2918) has Chapters (inherited); Tosafot MK chapters = MK chapters (same names, same amuds) -> chooseDafBoundaryBase keeps MK as donor -> no alt-TOC change
- running: JAVA_HOME=/opt/jdk25 ./gradlew :sefariasqlite:jvmTest in /home/user/w/base (main 7dbe66d8) then /home/user/w/br (branch), local hack tools/noandroid.py (strip android target + Stable stub), logs /home/user/w/{base,br}.log
next: compare counts, merge-tree vs open SeforimLibrary PRs, own sample of 40 rows (other seed), write prbody/8393-qa
done: prbody/8393-qa 050146349a1bf93132d7a89e1c0472ce549ed85d (2026-12-28T12:45:05Z)
