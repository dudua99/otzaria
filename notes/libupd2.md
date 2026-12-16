# libupd2 — continue libupd on the SAME branch: cover ALL components named by the maintainer, not only the delta manifests

Previous round: prbody/libupd-fix (branch feat/library-update-fewer-requests-libupd @ 778046b94). Read its BODY.md/VERDICT.md and keep everything it did:
- a HEAD to releases/latest decides whether the cached release list is still valid;
- the manifest cache.
The rejection of ETag stays as it is, because a 304 still counts (#3913/#3850).

The maintainer listed what the check phase hits: seforim.db, the Lexical DB / approximate-search catalog, Talmud Bavli, semantic search + semantic index, and "5–6 more". Round 1 left 3 API calls per check for the companions (otzar-HB catalog, SeforimMagicIndexer dictionary, toldot-gedolei-yisrael biographies) and did not mention semantic search/index or Talmud Bavli at all.

DO (new commits, no force push):
1. **Complete the map.** Find EVERY request in the "בודק נתוני ספרייה" phase and in the automatic startup check:
   - semantic search model + semantic index (vectors), Talmud Bavli PDFs/data, the lexical/approximate catalog, and any other companion.
   - Measure, as in round 1 (fake GitHub + the real code). If a named component is NOT contacted in this phase, say so, with the code path that proves it.
   - Also check for a connectivity probe, and whether it runs once or per component.
2. **Use the same method everywhere it applies.**
   - Replace `api.github.com/repos/<r>/releases/latest` with the github.com redirect `https://github.com/<r>/releases/latest` (HEAD or no-follow GET → tag from Location). It is not counted against the API limit.
   - Download assets by their static URL `github.com/<r>/releases/download/<tag>/<asset>`.
   - Where an asset's size or digest was taken from the API, find an equivalent: a version file inside the release, or a compare against the stored tag.
   - Run independent probes in parallel where that is safe. Keep one connectivity probe per run at most.
   - Goal: a repeat check with nothing new = 0 api.github.com requests in total.
3. **Behaviour unchanged.** Same things get updated, and rate-limit/403/429 errors stay clear. No new settings, and NOTHING routed through Otzaria servers.
4. **Tests:**
   - extend the fake-GitHub tests with the total count across all components (before vs after);
   - one test per changed component, plus the redirect-failure fallback;
   - the suites from round 1 plus whatever covers the companions, semantic search and Talmud Bavli.
5. **BODY.md (Hebrew):**
   - one table with ALL components: before vs after, API vs github.com;
   - the measurement method;
   - what was not changed and why.
   - Remove "להחלטת המתחזקים: companions" if it is now done.
   - PR title as before, or broadened to all components.
Result: prbody/libupd2-fix (VERDICT first line READY / NOT READY).
