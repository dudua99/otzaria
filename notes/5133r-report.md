# #5133 — report 8914333d-ebe8-4475-bffd-645c8a6fa91f

## Request
errors.txt/minidump around the paste into the personal-note editor (flutter_quill / note editor exception,
render/GPU error, or process crash); clipboard content (text length, formats); whole window black or note area only.

## Evidence (sanitised)
- App `0.9.98+99803`, `buildCommit: 463030539460`, Windows 11 Pro 26200, 7.9 GB RAM; collected
  `2026-11-12T15:50:53Z`. No minidump. No exception/FlutterError at that time — the log shows UI-thread hangs.
- Hang stacks symbolized with `tool/symbolize_hang_report.dart` + release asset
  `otzaria-dart-symbols-windows-x64.debug` of 0.9.98.3+809 (Dart build-id matched, 0 mismatches). 12.11 timeline:
  ```
  15:29:37Z App hang 141.6 s  private 1828MB
     TextPainter.layout ← RenderParagraph.performLayout ← RenderEditableTextLine.performLayout ← RenderEditor.performLayout
  15:32:16Z App hang 9 s      private 11573MB (!), system load 88%
     jsonEncode ← PersonalNoteDraftService.saveDraft ← _InlineNoteEditorState._persistDraft
       ← _InlineNoteEditorState._scheduleDraftSave.<closure>;   then Hive BinaryWriterImpl.writeFrame
  15:32:26Z App hang — never "recovered"; next entry is a new launch (heartbeat delay at 4 s after launch,
     stack: Hive FrameIoHelper.framesFromFile / BinaryReaderImpl.readFrame / Crc32.compute)
  15:33:38Z App hang 164 s, detected 42 s after the new launch — same RenderEditor layout stack
  15:36:23Z App hang 12 s: jsonEncode ← saveDraft ← _persistDraft ← _InlineNoteEditorState.dispose; Hive write
  15:36:37Z App hang 272 s (private 8617MB) and 15:41:13Z App hang 224 s (private 11084MB) — RenderEditor layout
  15:49:58Z / 15:50:03Z new launch again: 3 s and 8 s startup stalls reading Hive frames (Utf8Decoder, Crc32)
  ```
- #5131 is the automatic report of the 164 s hang of this same episode (same jsonEncode signature, same OS/build).
- NOT in the report: clipboard formats or the pasted text length (never collected); whether the screen was black
  (a UI-thread hang freezes the whole window — the log cannot say what Windows painted).
- Fixes on upstream/dev, both absent from 463030539460 (`merge-base --is-ancestor` → false):
  `e3f8dfc8e` (PR #5152, 16.11) — `personalNoteMaxLength = 50000`, growth beyond it is refused with a message
  (`lib/personal_notes/widgets/personal_note_editor.dart:743-775`); `8d37466aa` (20.11) — drafts above
  `largeDraftLength = 10000` are saved with a long debounce, without decoding the previous draft
  (`lib/personal_notes/widgets/inline_note_editor.dart:21,255`).

## Conclusion
Proven: the "black screen" is the UI thread blocked for minutes by an extremely large text in the inline note
editor — Quill layout of the whole document and the JSON encode + synchronous Hive write of the draft, with the
process reaching 11.5 GB private memory. The oversized draft is persisted in the settings Hive box, so after each
restart Hive re-reads it (startup stalls) and the restored editor hangs again ~40 s later — restarting did not help.
The paste content itself is not recorded, but its effect is unambiguous. The trigger (unbounded paste + per-change
draft encoding) is already addressed on dev by #5152 and 8d37466aa.
Remaining gap (code): a draft that is already oversized is still restored as-is — `PersonalNoteDraftService.loadDraft`
/ `_readDraft` (`lib/personal_notes/services/personal_note_draft_service.dart`) has no length guard, and the cap
deliberately lets existing oversized text open. A user upgrading with such a draft in Hive would still hang.

## Next step: ALREADY FIXED (e3f8dfc8e #5152 + 8d37466aa) — plus a small CODE FIX POSSIBLE for legacy drafts
Code: in `PersonalNoteDraftService._readDraft`/`loadDraft`, treat a draft whose content exceeds
`personalNoteMaxLength` as not restorable (drop it, or offer discard in `note_draft_decision_dialog.dart`).
Ask the reporter after the next release:
> האם אחרי העדכון לגרסה החדשה התוכנה עדיין נתקעת כשפותחים את אותה הערה (או מיד אחרי ההפעלה)? ואם אפשר —
> מה בערך היה אורך הטקסט שהודבק (כמה עמודים)?
