SCOUT DONE
no code change: every win needs otzaria_library_updater (Otzaria) or a decision on a safety check → QUESTION.md

# size-download — worker 99-U9, 24.12 (library v44-20261218123905, app upstream/dev 4d8293300, updater 90067a37)

## Summary
- FIRST-INSTALL.md: every step of the in-app first installation with exact bytes read/written and CPU measured on one core (weak = ÷0.4), peak disk, behaviour after a cut; the weekly update path; the prebuilt index.
- After the download bar reaches 100%: 8.86 GB read, 6.69 GB written, 20 s CPU (50 s on weak). Peak disk 6.61 GB (joined archive + DB).
- Wins found, none implemented (all in otzaria_library_updater or a safety decision):
  A. unpack straight from the verified parts (same bytes, measured with cmp): -4.34 GB I/O, -5.7 s CPU on weak (~25% of the post-download wait);
  B. unpack while downloading: the post-download wait becomes ~quick_check only;
  C. drop quick_check after a fresh, sha256 + XXH64 verified unpack: -21 s CPU on weak, -4.44 GB read (it is the only guard against a local write error).
  D. lexical rename instead of copy+hash: ~77 MB, too small alone. E. `--long=27`: rejected (see prbody/size-db-fix).
- NOT measured (honest gaps): the on-device index build on weak (only a user report: 8,270 books in 6 min on a normal machine, notes/7676r.md); the weekly patch's logical-hash verification of changed tables on weak. Both need the action probe (btn-harness) with a real library.

## Files
FIRST-INSTALL.md, QUESTION.md (Hebrew, one question), BODY.md, measure_first_install.sh.
