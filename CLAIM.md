claimed: 2026-12-21T21:03:33Z worker U10
item: 7967 bug — RenderFlex overflow in ResponsiveActionBar (maxWidth 220)
instructions: FIX.md + notes/7967.md
wip: wip/fix-fix-7967 (none yet)
next: read notes, reproduce on dev
heartbeat: 2026-12-21T21:04:37Z
wip: none (no code yet; branch fix/action-bar-narrow-overflow-7967 not pushed)
done so far (code reading on upstream/dev a1ec75174):
- overflow line responsive_action_bar.dart:496 = the Row of _buildNewMode; partitionToolbarActionsForWidth decides by ESTIMATED widths (action.toolbarWidth ?? BarButton.toolbarWidth), so a visible widget wider than its estimate overflows.
- prime suspect: text_book_screen.dart _buildCompanionBookAction (~line 2584-2600, from 8d5db0628 abaye 19.10 "Biur Halacha toggle") — BarButton.icon with label companionLabelOf(title) and a HARD-CODED toolbarWidth: 132. In the combined view the companion is open -> selected: true -> bar_button.dart:176 makes the label FontWeight.bold -> wider than 132 (9.4px matches a bold Hebrew label "ביאור הלכה" with icon+padding). Twin: _buildTurShulchanAruchAction (~2627-2648, b5eda3de5 palmoni5) also toolbarWidth: 132 with label 'שולחן ערוך'/'טור'.
- fix idea (not done): compute the labelled-button width from the label (TextPainter with the same TextStyle incl. bold, + icon + FilledButton padding + outerHorizontalPadding), e.g. a static BarButton.labeledToolbarWidth(...), and use it in both twins instead of 132; or reserve the bold width. Verify the 9.4 in a widget test with maxWidth 220 and the real actions (test fonts differ from real fonts — assert no overflow exception rather than the exact number).
interrupted: 2026-12-21T21:04:37Z worker U10 stopped (run time budget)
next: widget test (TextBookScreen toolbar or ResponsiveActionBar with the companion action selected, maxWidth 220) that throws the RenderFlex overflow on base; then the fix above; check other toolbarWidth constants (git grep -n "toolbarWidth:" lib).
resumed: 2026-12-21T21:04:51Z worker U10 (same worker, time left) — continuing from next:
heartbeat: 2026-12-21T21:10:55Z
wip: wip/fix-7967 e0df57eab (branch fix/action-bar-narrow-overflow-7967 pushed)
running: suites (test/widgets + importers of text_book_screen/bar_button/responsive_action_bar, 58 paths) branch vs ../base
next: counts, ui_lint, prbody/7967-fix
heartbeat: 2026-12-21T21:20:12Z
wip: wip/fix-7967 251cb6c42 (ui_lint baseline fix commit added)
done: prbody/7967-fix (READY, branch @ 251cb6c42) 2026-12-21T21:52:13Z
