claim: qa-hl8552
time: 2026-12-31T08:16:39Z
worker: 00-B
instructions: QA.md + prbody/hl8552-fix + queue row (real shots)
branch: fix/in-book-partial-highlight-final-letter-8552 @ 10e5b4d4a
next: read fix, own scenarios, tests vs dev, shots
heartbeat: 2026-12-31T08:20:52Z
done so far: found regression: primed (engine) highlight pattern missed when partialWordMatch adds the regular-letter alternative (test 2nd commit). Fix pushed on the branch.
next: related tests branch vs dev, merge-tree, shots
heartbeat: 2026-12-31T08:24:08Z
running: related tests (153 files importing text_manipulation/literal_search_pattern) branch /tmp/br8552.log, dev /tmp/dev8552.log; Windows shots runs 52930736226 (tmp/hl8552q-dev) + 52930743312 (tmp/hl8552q-fix) -> tmp/hl8552q-out-*
next: collect counts + shots -> qa-shots/8552-real, prbody/hl8552-qa
heartbeat: 2026-12-31T08:44:26Z tests done (branch 3248/0/5, dev 3247/1/5 = new test), ui_lint clean; waiting for windows runs
done: prbody/hl8552-qa 48eed1e09 (READY, branch @ 02a266660, shots qa-shots/8552-real)
