NOT READY
MAINTAINER DECISION: what label should the companion-book toggle in the reader bar show, so it doesn't look like the name of the open book? (e.g. "הבית הקצר" while "תורת הבית הארוך" is open)

The issue is a UI wording proposal, and the reporter writes "I have no solution". In the thread (notes/in/7442.md) there are no maintainer comments, no decision and no open PR.
Code (upstream/dev 4a51d40eb): `_buildCompanionBookAction` in lib/text_book/view/text_book_screen.dart:2494. BarButton.icon with the split_vertical icon, label = companionLabelOf(title) (the short name of the OTHER book, lib/text_book/companion/companion_books.dart:51), selected = open != null, tooltip "הצג את X לצד הספר" / "הסתר את X". The label has not changed since the feature (ab4c3da69 #6675, f04e5fc5a palmoni5, abcb77e84 Y-PLONI).
Options without a new setting (each one is small, ~1–3 lines):
 א. A verb prefix on the label: "+ הבית הקצר" / "לצד: הבית הקצר" (the bar width, toolbarWidth: 132, may need to grow).
 ב. Show the label only when the companion is closed; when it is open, icon only (selected) + tooltip "הסתר את X".
 ג. Icon only, no name at all (the name stays in the tooltip). Saves width but loses discoverability.
 ד. Keep as is (by design: the button is a toggle, selected = the pane is visible).
It is a wording/design choice (Nathaniel-260 decides design), so I did not pick one myself. No branch was created and no code was pushed.
