claim: fix-nav8632
time: 2026-12-31T18:12:40Z
worker: 00-C
what: #8632 next page vs next leaf do the same in Mikraot Gedolot (daf view). Branch fix/daf-leaf-step-8632. Result prbody/nav8632-fix.
instructions: WORKER.md + FIX.md + notes/dec31.md section nav8632
wip: wip/fix-nav8632 (none yet)
done so far: read code: _stepBy (talmud_daf_view.dart:1073) steps delta.sign for non-paired stems, added deliberately in a8cab5c2e (palmoni5 14.12 'דילוג דף בשני עמודים רק בעמודי דף'); issue has 0 comments
next: verify Torah page structure in library v45 (downloading via measuredaf/fetch45.sh of wip/fix-speeddaf31 to ~/.cache/otzaria-real-library), then decide test + fix
