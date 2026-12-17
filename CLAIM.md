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
heartbeat: 2026-12-17T22:39:58Z
- KEY FINDING: in the Tur the SA links are NOT letter markers: 11,235 LINKER *ranges* (v42), 11,233 inside the library generator tag <b data-otzaria-tur-seif="true">[סעיף א]</b> (11,128 tags; 194 are "[סעיפים ...]"). Rendered as bold "[סעיף א]" in reading font, full size, "סעיף א" in link colour (light #805610, dark #F4BD6F). The 4394h shots log listed them as [א] link-anchor-3 because it logged every anchored link incl. ranges -> premise of the reviewer's request is wrong.
- probe: injectLinkAnchorMarkers on Tur line 13 (real v42 html+links) -> 6 link-anchor-range around "סעיף X", 0 SA point markers.
next: write prbody/4394i-fix NOT READY / MAINTAINER DECISION
done: prbody/4394i-fix 171cd38a612a451831b1fcdc3c9a39a97df64627 (NOT READY / MAINTAINER DECISION)
2026-12-17T22:40:55Z
