# libupd — fewer GitHub requests in "עדכן ספרייה" ("בודק נתוני ספרייה" takes long and hits rate limits behind NetFree)

Source: a maintainer's request to the owner (phone call, 16.12). There is no issue. The PR body says what was measured; it does not name the conversation.

## The problem
Pressing the update button in the library screen shows "בודק נתוני ספרייה" for a long time before anything downloads. In that phase the app checks each component separately against GitHub. According to the maintainer it checks: seforim.db, the Lexical DB / approximate-search catalog, Talmud Bavli, semantic search + semantic index, and about 5–6 more.
Consequences:
1. It is slow.
2. Most users sit behind NetFree (a shared IP), so many requests from the same IP get blocked or rate-limited. Unauthenticated api.github.com allows 60 requests/hour PER IP, so that is the likely limit.

## HARD CONSTRAINT
Do NOT route anything through the Otzaria website or any Otzaria server: no proxy, no cache, no aggregator. The app must keep talking to GitHub directly. Reason: we cannot be sure the site will exist or be maintained, and its IP would get blocked instead.
No new settings. Do not change WHAT gets updated, only how it is checked.

## DO
1. **Map it (measured, not guessed).** On upstream/dev, find every code path that runs from the update button through the "בודק נתוני ספרייה" phase until the first download starts. Also cover the automatic check at startup, if it shares that code.
   Count the real requests: wrap the HTTP client(s) and Dio, or use HttpOverrides in a test that drives the real check with a fake GitHub, and/or run the real app on Linux behind mitmproxy.
   Produce a table: component, URL/endpoint (api.github.com vs github.com release download vs raw), method, how many times, sequential or parallel, and whether a failure stops the others.
2. **Duplicates and waste:**
   - connectivity checks repeated per component;
   - the same repo's release list/latest fetched more than once;
   - HEAD + GET pairs;
   - per-file metadata calls where one release listing already gives all assets (size, updated_at, digest);
   - checks that can be inferred from the main request's success or failure.
   Use `git log -S` to see when each check was added and why. Some may guard real failures: keep their purpose.
3. **Consolidate, all directly against GitHub:**
   - one release-listing call per repo per check run, cached in memory for that run and shared by all components;
   - assets read from it;
   - ETag/If-None-Match on api.github.com calls, stored locally. A 304 does not count against the rate limit;
   - prefer static release-asset/manifest URLs (github.com/.../releases/download/...), which are not API-rate-limited, where a manifest already exists;
   - at most one connectivity probe per run, or none (use the first real request).
   - Keep the order and the user-visible behaviour. Errors must stay clear: a 403/429 rate limit must show a message, not hang.
4. **Tests:**
   - a fake-GitHub test that counts requests per check run: before X, after Y, with the exact numbers in BODY.md;
   - tests for the ETag/304 path and the rate-limit path;
   - all existing library_update / library-related suites pass.
5. If it is big, split it into logical commits: shared release cache, conditional requests, connectivity.
BODY.md (Hebrew): a table of the current state (calls per component) vs the proposed state, how it was measured, and what was not changed.
Result: prbody/libupd-fix.
