claim: fix-offD
time: 2026-12-23T10:48:31Z
worker: 99-U9
what: Otzaria_Offline_update#414 — rate limit shown as "no network" in custom apps (notes/off23.md offD)
instructions: WORKER.md + FIX.md + notes/off23.md (general + offD)

heartbeat: 2026-12-23T10:53:59Z
wip: patch in this claim branch (0001-414.patch, upstream Otzaria/Otzaria_Offline_update main 3dd8c81, local commit 4494a10)
done so far:
- fix in launcher_app custom_apps_controller (_onlineFailureTexts via knownFailureText, re-check failed apps in downloadAllOutdated), custom_app_status, custom_apps_screen
- 4 tests '#414' in launcher_app/test/custom_apps_test.dart: 3 fail on main, 4 pass with fix; flutter analyze clean (1 pre-existing info)
next: full launcher_app suite (running: cd launcher_app && flutter test --no-pub), before/after widget renders, BODY-414/REPLY-414/VERDICT -> prbody/offD-fix

done: prbody/offD-fix 36031d37c5a87b06296fae1ffb2208bbd3a61da6 (2026-12-23T11:02:16Z)
