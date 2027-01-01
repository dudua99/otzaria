claim: fix-tmpdirs0101
time: 2027-01-01T07:13:01Z
worker: 00-B
what: tmpdirs0101 per notes/jan01.md
instructions: FIX.md + notes/jan01.md sections tmpdirs0101, uploads0101; base fix/plugin-uploads-private-temp (PR #8697)
next: setup flutter, read #8697 branch, prove with two users which temp dirs fail
heartbeat: 2027-01-01T07:18:08Z
done so far:
- candidates: otzaria_font_faces (system_font_locator_io), otzaria_db_backup + library-acquisition.lock (empty_library_bloc _tempRoot), otzaria_talmud-update.lock (database_constants); otzaria_update and otzaria_small_update already fall back to private dirs
next: two-user proof (alice/bob) via flutter tests
heartbeat: 2027-01-01T07:28:42Z
wip: wip/fix-tmpdirs0101 be4a86ccb
done so far:
- two-user proof on base: bob fails otzaria_db_backup (EACCES) and otzaria_font_faces (wrong face); library-acquisition.lock + talmud lock OK for both
- tests 94df6a0f4, b8f644495; fix be4a86ccb (lib/core/user_temp_name.dart)
next: two-user run on branch, related tests branch vs base, analyze, merge-tree, prbody
done: prbody/tmpdirs0101-fix c5936e3d7 (branch fix/linux-private-temp-rest @ be4a86ccb) 2027-01-01T07:37:03Z
