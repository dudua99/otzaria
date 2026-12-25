claim fix-8192
worker: 00-F
start: 2026-12-25T09:03:39Z
instructions: FIX.md + notes/in/8192.md
next: investigate personal-note marking/hover in links + commentary panels
update 2026-12-25T09:08:24Z:
wip: wip/fix-8192 97be8e8f9
done so far:
- part A (hover on personal-note mark in CommentaryContent shows PersonalNotesListView): test e100a.. fails on dev (onAnchorHover null), fix in panel_anchor_links.handleAnchorPreview(personalNotes:) + commentary_content; panel_anchor_links_test 30/30
next: part B — LinksListView does not mark personal notes at all (PanelAnchoredText renders raw html, no notes loader). Needs a notes loader (like commentary_list_base._personalNotesForGroup / personalNotesLoader) passed into LinksListView + buildAnnotatedLineHtml + hover/tap, or ship A as Refs with B left.
update 2026-12-25T09:11:40Z:
wip: wip/fix-8192 eab68d7fc (4 commits: test A, fix A, test B, fix B)
done so far: part B links list marks notes (personalNotesLoader in LinksListView, 3 call sites pass loadStoredPersonalNotes); new test test/widgets/commentary/links_list_personal_notes_test.dart passes
next: related tests branch vs base (/tmp/rel8192.txt = test/widgets/commentary + importers of links_list_view/panel_anchor_links/commentary_content/selected_line_links_view/talmud_daf_strategy/pdf_commentary_panel), real-app shots (visual), prbody
update 2026-12-25T09:15:16Z: fixed own regression (note tap set _anchorHandledTap and swallowed the next item tap; real-tap test added). wip 23e906074. running related suite on branch (/tmp/br8192.log, 59 files). next: base suite, merge checks, prbody; real shots likely NEEDED (time)
heartbeat: 2026-12-25T09:18:21Z (loop)
heartbeat: 2026-12-25T09:33:21Z (loop)
done: prbody/8192-fix 7a3270016a66d75538d1976b5982ed9bd5778811 (READY, REAL SHOTS NEEDED) branch fix/personal-notes-in-panels-8192 @ ee6d88385
