claim fix-8411 by worker 00-C
time: 2026-12-29T05:26:56Z
will do: FIX.md + notes/new29.md section 8411 (find-ref deciding word mishna/gemara)
instructions: FIX.md + notes/new29.md#8411
wip: wip/fix-8411 (none yet)
next: read the issue, reproduce
heartbeat: 2026-12-29T05:33:39Z
done so far:
- env: flutter 3.50.1 at /root/flutter, v44 db (/root/lib44/seforim.db), harness = wip/fix-8385q:wip-8385q/fv_harness_test.dart
- dev 8b45a5be5: "שבת כג ב בגמרא/גמרא/גמ'/במשנה/מתניתין/בסוגיה" all give both mishna+bavli as partial; "מתני'/גמרא/סוגיית/מתניתין שבת כג ב" give nothing
- plan: strip deciding word (first/last token), run normal path, drop opposite kind by top category (משנה vs תלמוד בבלי/ירושלמי)
next: implement in _findRefs (find_ref_repository.dart), failing test first
