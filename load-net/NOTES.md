# load-net - partial (00-C, 27.12 06:30Z, stopped at the 3 h budget)
Static ledger from grep of every HTTP client in lib/ (46 call sites, list in LOADS.tsv rows; full grep: `grep -rnE "HttpClient\(|http\.(get|post|head|Client)\(|\.getUrl\(|\.openUrl\(|http\.Request\(|Uri\.https\(" lib`).
Measured nothing at runtime yet. dev = 5d32e38bf.

Findings with code evidence:
1. Official attached library offer (zmanenu): manifest URL answers 404 now. checkOfficialOffers() is run on every creation of AttachedLibrariesPanel and on the library setup dialog; a Failed status is re-checked every time (only Available/Running skip, :668), and every 404 is written to ErrorLogFile (:685). The unpublished offer is invisible to the user, so the request and the log entry serve nobody until publication. This is the "404 again and again" of the reports.
2. runScheduledCheck (attached libraries, at launch): an HTTP 404 counts as "not reached" (HttpException extends NetworkException -> error network), so the daily stamp is never written and every launch re-checks a source that answers 404.
3. Three report-queue timers (5 min) read the DB even with an empty queue; small, probably below the 20% rule.

Next (in this order):
- Runtime counter (never committed): wrap HttpClient via HttpOverrides.runZoned + http.Client in a zone, log url/status/creator stack; Linux profile run 60 s idle + open Settings > library tab 3 times + offline mode on/off. Fill the TODO rows.
- Decide fix for 1 (+2): candidate = remember a 404 of an unpublished official manifest (session or a day, like adoptionRetryInterval = 7 days) and do not log it; a retry/downloadOfficial forces a check. Test that COUNTS fetcher.urls over 3 panel opens (dev: 3, fix: 1). Watch the existing test 'is not shown until a signed manifest was seen, then stays' (expects same-session discovery) -> either keep same-session discovery for non-404 failures only, or ask the coordinator.
- For 2: treat a 404 manifest as reached (server answered) so the stamp is written; test with a fake fetcher that 404s: dev re-checks on the 2nd launch, fix does not.

Extra facts for the next worker:
- test/attached_libraries/update/attached_library_update_service_test.dart:482 'a missing manifest remains a network failure' fixes the STATUS of a 404 as AttachedUpdateError.network (keep it). check() returns only the status, so runScheduledCheck cannot tell a 404 from offline today: fix 2 needs check() (or the fetch) to say "the server answered" without changing the shown status. Scheduled-check tests: same file, group 'scheduled check' (:322, counters fetcher.calls / recorded).
- Official offers: test/attached_libraries/update/official_attached_library_test.dart (_FakeFetcher.urls counts requests; releases without a manifest answer 404 at :74).

## 00-B takeover (27.12)
- Branch perf/attached-404-load-net (from upstream/dev 5d32e38bf), 4 commits: test + fix for finding 1 (log only), test + fix for finding 2 (stamp after a 404). +19/-4 lines in lib.
- Finding 1: the request is kept on purpose (same-session discovery, see LOADS.tsv row 1); only the errors.txt entry of a never-published offer goes away.
- Finding 2: a private set _answeredNotFound (cleared at the start of each runScheduledCheck) tells the loop that the server answered 404.
- Rows filled: reachability probe, magic dictionary, external catalog. Still TODO (not inspected): plugin update/allowlist (coordinator), semantic catalog, calendar ICS/Google, biographies, search feedback; no runtime counter run.
