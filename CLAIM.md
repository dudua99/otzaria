claim: fix-7949
time: 2026-12-22T09:06:33Z
worker: 99-U9
what: FIX.md flow for #7949 (search scope menu closes only with Esc), resume from wip/fix-7949 @ a9febdf34
instructions: FIX.md + notes/7949.md + notes/in/7949.md
wip: wip/fix-7949 a9febdf34
done so far: - (previous run: probe test commit a9febdf34)
next: run the probe test, find which outside taps do not close the menu
heartbeat: 2026-12-22T09:10:56Z
done so far: probe test (wip a9febdf34) run on dev f4a5074dc — ALL outside taps close the menu (dialog empty area, search field, title, footer, barrier, frame corners); only tap inside the menu keeps it open. Needs apt libgtk-3-dev for native hooks.
next: run the same probe on 60c4127d6^ (before onTapOutside moved from overlay TapRegion to field TapRegion) to see if pre-fix code fails
done: prbody/7949-fix 5e417eb6b2430577d56161fd2a2626db68bed174 (NOT READY, NEEDS REPORT; probe also passes on 60c4127d6^)
time: 2026-12-22T09:14:32Z
