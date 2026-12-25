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
