released 2026-12-14T20:55:13Z by worker 99-U2 — superseded, NO result from me.
Another worker pushed 444f48e10 + 45eb927a7 (_TearOutGate, 24px/200ms) to feat/tab-drag-chrome-like-7121 at 20:44Z while this claim was live (claimed 20:14Z).
I did not push my own alternative (overlay catcher, 28px/200ms) to avoid two implementations on one branch.
Independent check of their head 45eb927a7: my own threshold test (small excursion stays reorder RTL/LTR, far+short no tear-out + return cancels, far+long tears out with a STATIONARY pointer and splits) passes 4/4; related suites (20 files) 578 pass, 0 fail.
The worker that pushed those commits should write prbody/7121t-fix (BODY section + GIFs).
