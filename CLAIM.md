claim fix-7662 by worker 00-D at 2026-12-17T13:07:06Z
instructions: FIX.md + notes/7662.md
wip: wip/fix-7662 (none yet)
next: recheck issue, read code

heartbeat 2026-12-17T13:10:33Z
wip: wip/fix-7662 6c31a4339 (implementation only, on upstream/dev e0293da15)
done so far: buttons in PersonalNoteEditorDialog (onMoveToSidePanel, savedResult) + InlineNoteEditor (onMoveToDialog); wired in create_personal_note (panel closed + openNotesPanel), sidebar new-note inline, note_tile edit
next: tests (dialog<->inline both directions, draft kept, save from both), then split commits tests-first, real shots
