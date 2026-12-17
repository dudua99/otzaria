claimed 2026-12-17T22:51:45Z by worker 00-E: fix #7699 per FIX.md + notes/7699.md
wip: wip/fix-7699 (none yet)
instructions: FIX.md + notes/7699.md
next: setup flutter, reproduce on upstream/dev
heartbeat 2026-12-17T23:06:43Z
wip: wip/fix-7699 4fca4a7cd (draft widget test, not yet failing on the right thing)
done so far:
- dev 796a8aa69: _CommentaryPane._loadCommentary already hides (persist:false) a column whose commentator is not in availableCommentators unless it is a super-commentator (guard since 8326c859b). So on dev a category choice from או"ח does NOT render in אבה"ע unless discovery marks it super.
next: check real library v41 DB: does מג"א/משנ"ב/בה"ל get a super-commentator parent in אבה"ע (virtual-source links to an אבה"ע commentator)? decide fix vs NOT READY.
