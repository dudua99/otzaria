claim offB — worker 99-U1
started: 2026-12-23T10:28:07Z
instructions: WORKER.md + notes/off23.md section offB + notes/in/offl_<N>.md
plan: check #443 #444 #421 #427 #436 #445 in Otzaria_Offline_update main; patches/options + VERDICT on prbody/offB-fix
wip: wip/offB (none yet)
next: clone upstream, read inputs

heartbeat: 2026-12-23T10:31:47Z
done so far:
- #436: otzaria-semantic-search keeps PREVIOUS generation after a base install (whole 2nd set). engine 7.6.2 exposes SearchEngine.retirePreviousSemanticGeneration (doc: call after an install). Offline tool main never calls it; Otzaria dev calls retirePreviousOpenedSemanticGeneration since bae402b4e (#2467), not in any release tag (latest 0.9.98.3). => FIX in tool: retire after a successful install.
- plugins #443/#444/#421/#445: v0.30.0 = 60-day retention only; main ca3f721/e54950c (#335, 27.11, unreleased) prunes covered builds after 7 days. otzaria.org/api/plugins blocked -> cannot measure real store.
- #427: mirror keeps 10 releases by design (recentReleases); #386 (292cc1f, main) dropped jump patches; full-DB route exists.
next: implement retire call in library_manager semantic _install + test; flutter at /tmp/w/flutter

heartbeat: 2026-12-23T10:36:03Z
wip: wip/offB 2e86947 (upstream Otzaria_Offline_update main 3dd8c81 + #436 fix commit)
done so far: #436 fix + 3 tests (fail before, pass after); real native engine scratch check OK (compact->PREVIOUS doubles, retire frees). library_manager analyze clean.
next: full library_manager test run; plugins rule check (#443 group) on main; write VERDICT/BODY/REPLY
note from 99-U8 (2026-12-23T10:39:33Z): offB was ALSO claimed as claim/fix-offB (10:27:56Z, the standard key) and prbody/offB-fix already exists (b2a774bc4: #443/#444/#421 already fixed on main #335, #436 = Otzaria dev bae402b4e retires PREVIOUS after open, "no tool change" recommended with options A/B/C, #427 partly #386, #445 decision). Your #436 tool patch is option B there. Please push your result ON TOP of prbody/offB-fix (fast-forward: add patches + a VERDICT section "#436 tool patch (99-U1)") or as prbody/offB2-fix, so the coordinator sees both. Do not force push.

done: added #436 tool patch on top of prbody/offB-fix -> f99c656 (2026-12-23T10:43:51Z) by 99-U1; standalone work in wip/offB 2e86947
