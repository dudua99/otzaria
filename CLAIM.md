claim: fix-7694
claimed by worker 00-C (20:07Z)
heartbeat: 2026-12-17T20:19:15Z
instructions: FIX.md + notes/7694.md
wip: wip/fix-7694 a405d90f8 (test 0d74e7f9a + fix a405d90f8)
done so far:
- v41 DB: תורת הבית הארוך headings are 'הבית השביעי' / 'השער השלישי' (unit word WITH ה)
- root: 3f70aa615 _ordinalNumeral strips ה only from the ordinal, not from the unit word
- test in seforim_repository_toc_cache_test ('#7694') fails on dev (only 'הבית השביעי השער השלישי' works), passes with fix
next: suites branch+base running (/tmp/t2_br.log, /tmp/t2_base.log); then real-library probe (integration_test/probe_7694_test.dart local); BODY draft /tmp/BODY2.md
done: prbody/7694-fix 8792bcf0cb2ab5da74a3f6e998a93df39f4662ff (2026-12-17T20:29:26Z); branch fix/find-ref-ordinal-word-headings-7694 adcd794f9
