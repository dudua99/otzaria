claim fix-7976s
worker: 99-U7
started: 2026-12-23T12:27:37Z
instructions: notes/linkrep.md (stages A+B only) + FIX.md
wip: wip/7976s e2c37be5d (2nd parent = earlier series; final series after test-lint fixup: site1 head 581a1143, site2 head 1d503079 — rebuilt locally from same trees + unused-import cleanup)
done so far:
- A + B code/tests/contract/fixture; full npm test green (4492 node/5501 vitest vs master 4464/5498); eslint/tsc clean; next build EXIT 0
- live API run next dev + mongod: master vs patched table (in BODY)
- BODY-site1.md / BODY-site2.md written; after-captures of admin header (local only so far)
next: before-capture on master build, push qa-shots/7976s-real, write prbody/7976s-fix (patches + BODY + VERDICT)

done: prbody/7976s-fix a9899cec1 (shots qa-shots/7976s-real 421fd97c8; wip/7976s f0776370d)
