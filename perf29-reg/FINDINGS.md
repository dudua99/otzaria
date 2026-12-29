# perf29-reg — partial (U10, 29.12)

## find-ref letter by letter (done)
30 real queries, every prefix (398 distinct), library v44 (SeforimLibrary v44-20261218123905, seforim-schema7.db.zst.part-000/001),
real FindRefDbIsolate worker, harness `fv_letters_test.dart` (put in test/fv/; env FV_DB FV_Q FV_OUT FV_TOP=1 FV_REP=5),
median of 5 per prefix, `python3 lt.py <tsv...>`.

| tree | sum of medians | median | p90 |
|---|---|---|---|
| e34af2750 (27.12, before #8298 #8308 #8364 #8394) run 1 | 8752 ms | 17.9 ms | 32.6 ms |
| e34af2750 run 2 | 9208 ms | 18.8 ms | 35.4 ms |
| upstream/dev 26b643ca2 | 8546 ms | 17.5 ms | 32.9 ms |
| dev + open #8385 + #8437 | 8257 ms | 16.5 ms | 32.0 ms |
| dev + #8411 branch e29e1b036 | 8843 ms | 18.0 ms | 34.8 ms |

Per query family (dev vs best of the two e34 runs): max +12% (זוהר בראשית א, בית יוסף או"ח סימן א) = noise level; no family >15%.
#8411: "גמרא שבת ב א" typed 180 ms vs 133 ms (extra literal search when a deciding word is first) — noted in prbody/8411c-qa.
=> no find-ref typing regression since 27.12.

## Release 0.9.98.3+809 (f6921637a) — NOT measured
It does not compile with Flutter 3.50.1: lib/core/windowing/multiview uses RegularWindowController (patched SDK of that time,
see .github/otzaria-sdk.json at that tag). Needs that SDK (palmoni5/flutter at the tag's revision + its engine) or the
released Linux binary. Also the harness uses AcronymCacheData.aliasRules (not in that tag): drop aliasRules/titlesByBookId there.

## next
1. Get the SDK of 0.9.98.3 (read .github/otzaria-sdk.json + .github/actions/setup-flutter at f6921637a) or compare against e34af2750
   (27.12) instead and say so.
2. Linux profile builds (release tag / dev), Xvfb, v44: launch, restore 15 tabs, text book cold/warm, tab switch, library search,
   full-text search, commentary panel, scroll 200 lines (notes/round29.md perf29-reg).
