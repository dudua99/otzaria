claim: lib-lib7315r
started: 2026-12-17T02:54:37Z
instructions: cloud-notes LIB_BUILD.md + notes/lib7315r.md (+ notes/lib7315.md, prbody/lib7315)
wip: wip/lib7315r (not yet)
done so far:
- claimed
next: clone dudua99/SeforimLibrary, fetch upstream otzaria head, cherry-pick 4 commits of 88bd3a37 onto it as fix/declared-base-per-section-7315r
heartbeat: 2026-12-17T02:58:50Z
done so far:
- fork branch fix/declared-base-per-section-7315r @58047717 = 4 commits cherry-picked cleanly onto upstream otzaria 616a2ab9 (also wip/lib7315r in the fork)
- code reading: otzaria links get baseProvenance 0 (Generator.kt insertLinkStable default), so 5966/7919 links are never narrowed; synthesizeSeifimAltToc mustRunAfter seedAllMetadata; #6029 adds Tur to Taz CM (3842) bases
running: :sefariasqlite:jvmTest in /home/user/work/t (log /home/user/work/test_fix.log)
next: test counts; before-fix failures; decide rebuild (likely yes: newest inputs needed for #225)
