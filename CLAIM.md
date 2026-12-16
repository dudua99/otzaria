2026-12-16T15:28:15Z worker 00-B: research 7316z per notes/7316z.md
instructions: WORKER.md + notes/7316z.md
wip: none yet (research only; notes will go to wip/7316z)
done so far:
- Zayit downloads kdroidFilter/SeforimLibrary latest release (OnboardingBindings.kt:34); Otzaria uses Otzaria/SeforimLibrary (v1..v43).
- Zayit zayit://book/<id>/line/<lineId>: lineId = global line.id (repository.getLine), Otzaria maps it to ?index= (per-book index) -> wrong line even if ids matched.
- bookUid official = 'id:<seforim.db id>' (lib/data/book_identity.dart) — not cross-app.
- #7581 comments not readable (API blocked for Otzaria/otzaria); using notes summary.
next: plugin mapping file in Otzaria/otzaria-plugins-store; then DB comparisons (release-manifest.json history has asset URLs)
