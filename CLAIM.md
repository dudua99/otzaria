claim qa-fresh0101g
start: 2027-01-01T09:05:36Z
worker: 00-A
what: independent QA of prbody/fresh0101g-fix (review of merges 01.12-10.12, no code)
instructions: QA.md + notes/jan01.md (fresh0101g -> fresh0101f -> fresh0101c)
next: read BODY.md/VERDICT.md, reproduce scan, re-read merges marked clean
progress 2027-01-01T09:11:07Z: suspicion #6502 proven on dev 1eb40eb62: filterTocEntriesForSearch('עמוד ב') returns only 'דף קכ:' (עמוד = 120 as a Hebrew numeral). test in /home/user/base/test/fresh/toc_amud_word_test.dart, will push wip/freshg-qa-1. library v45 downloaded to check #6533 (seif letter with geresh).
next: count v45 data for both, push wip, write prbody/fresh0101g-qa
done: prbody/fresh0101g-qa 68fbcbe (2027-01-01T09:13:29Z); wip/freshg-1 9f0fadc23
