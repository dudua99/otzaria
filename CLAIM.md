claimed: 2026-12-29T07:25:10Z
worker: 00-B
what: QA of prbody/8405-fix (branch fix/in-book-search-around-open-place-8405 @ 6415911fa) per QA.md
instructions: QA.md + notes/new29b.md section 8405
next: read QA.md, check branch vs dev, run tests, own edge cases
heartbeat: 2026-12-29T07:27:48Z
done so far:
- diff read; new tests fail on base (4 + compile), pass on branch 8/8; own QA tests 5/5 pass (contiguity with multi-hit lines, anchor before range, <500 after anchor, no anchor)
next: related suites branch vs base (/tmp/rel.txt) running
done: prbody/8405-qa 6d23a8e (READY, no new commits; own tests wip/qa-8405 9fd79691a)
