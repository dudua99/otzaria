claim: fix-8333
time: 2026-12-27T11:52:43Z
worker: 00-W3
instructions: FIX.md + QUEUE row 8333
wip: wip/fix-8333 (none yet)
done so far: -
next: read issue, reproduce
heartbeat: 2026-12-27T11:54:58Z
done so far: issue read (WebFetch; no comments). App side on dev e34af2750: slug = sanitize(schema_meta.library_id) else filename (attached_library_probe.dart slugFor); _slugTaken rejects on import (attached_libraries_repository.dart:207/248), folder scan marks duplicateSlug (:748-775); message SettingsMessages.attachedLibraryDuplicate 'מסד עם אותו מזהה כבר מצורף לספרייה' (no how-to); docs/personal_databases.md:311 says change one id.
next: find the site's DB maker source (not in Otzaria_Website/SeforimLibrary/tools/Offline_update), then write prbody/8333-fix (scout, options)
done: prbody/8333-fix 2455482 (2026-12-27T11:57:01Z)
