claim qa-noteedge0101 2027-01-01T05:46:38Z worker 00-A
what: independent QA of prbody/noteedge0101-fix (fix/note-anchor-opening-bracket @ 74354dfba) per QA.md + notes/jan01.md noteedge0101
instructions: WORKER.md + QA.md + notes/jan01.md noteedge0101
progress 2027-01-01T05:50:19Z: review done; found: literal '>' before the word made the backward tag skip jump to an earlier open tag and swallow words ('(<i>א ב>שלום)'). pushed to fix/note-anchor-opening-bracket: 794ed3e61 (test, fails before) + 72e714eb0 (fix: indexOf('>', open) == at-1). 
running: flutter test -j 2 -r expanded $(cat /home/user/filesE.txt) in /home/user/qaE (72e714eb0) then /home/user/base55 (dev 1c6c0fe91 + note_anchor_utils_test copied), logs /home/user/tE-{branch,base}.log
next: counts by name, analyze/format, merge-tree vs open PRs (#3036 #8337 already conflict with dev), prbody/noteedge0101-qa
done: prbody/noteedge0101-qa c0ec0a2 (READY, fix/note-anchor-opening-bracket @ 72e714eb0, +2 QA commits) 2027-01-01T06:02:48Z
