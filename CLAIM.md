claim: fix-lib8187 by 00-D at 2026-12-27T05:36:13Z
instructions: FIX.md + notes/ms27.md section lib8187 + prbody/8187-fix
plan: patch SeforimAcronymizer to drop bare ordinary-word forms ('עיר') of עמודי ירושלים books; tests + counts; nothing pushed upstream.
wip: wip/fix-lib8187 14589a2
done so far:
- root: SeforimLibrary AcronymizerLookup.sanitizeTerm drops ״ (keeps "), so 'עי״ר' -> book_acronym 'עיר' (v44: 1565,1540,1543,1544); app normalizeForFindRefMatch strips all quotes anyway, so 'עי"ר' (1545) = 'עיר' too.
- SeforimAcronymizer patch (2 commits on dcbce5e) in wip: drop bare עי"ר/עי״ר (5 books) and ע"י (חגיגה), add עי"ר קידושין / עי"ר ראש השנה; validate-db + ownership/literal/alias_rules checks pass; ownership case fails before.
next: real find-ref on v44 vs patched book_acronym (probe from wip/fix-8187 / fv_harness from wip/fix-8301), wide query comparison; then prbody/lib8187-fix.
heartbeat: 2026-12-27T05:46:36Z running fv harness base (/tmp/l8187/run.sh <app> <db> <out>, qall.txt 5443 queries = q8187 + 8301 q1/wide); patched run next
done: prbody/lib8187-fix 6c0d0cd (wip/fix-lib8187 65a35bf) 2026-12-27T05:52:09Z
