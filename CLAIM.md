2026-12-16T15:37:10Z worker 00-B: research 7316z per notes/7316z.md (heartbeat)
instructions: WORKER.md + notes/7316z.md
wip: none yet (research only; notes will go to wip/7316z)
done so far:
- Zayit downloads kdroidFilter/SeforimLibrary latest release (OnboardingBindings.kt:34); Otzaria uses Otzaria/SeforimLibrary (v1..v43).
- Zayit zayit://book/<id>/line/<lineId>: lineId = global line.id (repository.getLine), Otzaria maps it to ?index= (per-book index) -> wrong line even if ids matched.
- bookUid official = 'id:<seforim.db id>' (lib/data/book_identity.dart) — not cross-app.
- #7581 comments not readable (API blocked for Otzaria/otzaria); using notes summary.
next: extracting book tables (/tmp/an/extract.py); downloads Otzaria v43 done, kd v3 bundle in progress, then Otzaria v1/v22; plugin source NOT public (author menase-laazor, issue #4000/#6263), otzaria.org blocked
