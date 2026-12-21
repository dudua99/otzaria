claim fix-7404r
started: 2026-12-21T05:47:58Z
worker: 99-U8
instructions: FIX.md + QUEUE line 7404r + notes/in/7404.md + prbody/7404s15-fix
next: investigate
update 2026-12-21T05:54:05Z:
done so far:
- env: Flutter 3.50.1 /opt/flutter, WPE SDK + lunar libs per SHOTS.md, library v41 in ~/.local/share/otzaria/books
- code reading: default seed = AppSeedColors.darkBrown (brown theme by default); headings use onSurfaceVariant; links readerLink + underline; no explicit decorationColor found yet
next: real-app probe (integration_test/probe_7404_test.dart, local only) on upstream/dev a1ec75174: open book 418 at 'דף טו', log every underlined span (color/decorationColor) + bordered boxes, sample pixels
heartbeat: 2026-12-21T06:09:08Z (loop)
