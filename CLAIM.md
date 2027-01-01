claim: qa-wincheck0101
time: 2027-01-01T18:53:45Z
worker: 00-F
what: independent QA (QA.md) of prbody/wincheck0101-fix, the proposal branch wip/wincheck-8485 @ c7917c2c2 (installer Lowercase of Hebrew names, #8485)
instructions: QA.md + notes/jan01.md section wincheck0101
heartbeat: 2027-01-01T18:56:39Z
done so far:
- Inno evidence read: tmp/wc0101-out-53179766367-inno p8485/diag.inno.log shows Lowercase('תלמוד בבלי')='????? ????' on Inno 6.7.1; root commit ee684120f
next: flutter test test/installer on qa (c7917c2c2) and on dev b4e720777 with fpc 3.2.2; merge-tree vs upstream/dev
done: prbody/wincheck0101-qa bf0fdb64e41cc0498f1b08af6006aa2e63a9de55 (READY, no new commits on wip/wincheck-8485 @ c7917c2c2) 2027-01-01T19:05:13Z
