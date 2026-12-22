# audit22 — which open 0.9.99 issues are ALREADY SOLVED on upstream/dev?
Issues: 1478 2835 4278 5538 6033 6793 6826 6987 7033 7119 7254 7834 7878 7907 7923 7928 7934 7950 7974 7976 7984.
For each: read notes/in/<N>.md fully; list EVERY separate request/symptom in the issue; for each say: fixed on dev (sha, #PR, release that contains it or "0.9.99"), not fixed, or waiting (who/what). Check the CODE on upstream/dev, not only comments; where a test or a short run can prove it, do it.
Verdict per issue: CLOSE-FIXED (everything reported is fixed) / CLOSE-ANSWERED (a question that was answered or already exists: where) / CLOSE-DUP #M / KEEP (what exactly is still missing, one line) / FIX-NOW (small clear bug left → describe it).
Never recommend closing when part of the bug remains or a maintainer explicitly asked to keep it open. Quote the deciding maintainer line.
Result prbody/audit22-fix: VERDICT.md first line READY, then a table (issue | symptoms | evidence | verdict), BODY.md with a ready Hebrew closing comment (2-4 plain sentences, starting "(בוט) ") for each CLOSE-*. No code branch, no PR, no comments.
