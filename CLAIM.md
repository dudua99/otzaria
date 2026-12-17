claim fix-4394i
worker: 00-W9
started: 2026-12-17T22:28:20Z
instructions: FIX.md + notes/4394i.md
plan: Shulchan Aruch links in Tur body — bold, slightly larger, square, no brackets; same branch feat/commentary-marker-spacing-4394f
wip: wip/fix-4394i (none yet)
next: setup flutter, read branch code
heartbeat: 2026-12-17T22:32:55Z
done so far:
- flutter 3.50.1 at /root/sdk/flutter, pub get ok; branch base origin/feat/commentary-marker-spacing-4394f @ 970cafade
- finding: SA links in Tur are path2 "שולחן ערוך, <part>" -> hash fallback link-anchor-3 (secondary [x] Mekorot, same as ב"ח). Colour = cs.primary (readerLink) * tier opacity; active = primaryContainer bg + onPrimaryContainer fg.
- plan: table key for "שולחן ערוך, *" -> LinkAnchorVariant(primary, none, bold, square) (unique combo, no collision possible)
next: v42 DB (download /root/lib42) -> where SA anchored links appear; tests first
