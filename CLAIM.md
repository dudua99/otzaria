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
update 2026-12-21T06:10:25Z:
wip: wip/fix-7404r 069dbc3d5d (2 commits: test 896981d974, fix 069dbc3d5d on upstream/dev a1ec75174)
done so far:
- MEASURED real app (Linux debug, Xvfb, lib v41, book 418 line 940): h3 'דף טו' span color #805610 (readerLink) underline decorationColor #201b13 (theme DefaultTextStyle onSurface). Line HTML = <h3><a class="section-source" href=otzaria://anchor...>דף טו</a></h3> since df879a6226 (#6011)
- root: <a href> CSS sets color but not text-decoration-color; Flutter inherits decorationColor from theme. Fix: 'text-decoration-color: currentcolor' in smart_text_css (+ markdown a twin) + decorationColor in continuous linkStyle
- test test/widgets/smart_text/link_underline_color_test.dart fails 3/3 on dev, passes on branch
next: related suites branch vs base running (/tmp/w/suite.sh, list = smart_text + text_book + importers); then analyze/ui_lint, merge-tree vs open PRs, real-app before/after shots, prbody
heartbeat: 2026-12-21T06:24:11Z (loop)
update 2026-12-21T06:34:39Z:
- real-app BEFORE/AFTER measured: underline row y=175 under 'דף טו' #201b13 (59/59) -> #805610 (59/59); shots qa-shots/7404-real 75d1e3856a
- analyze clean, format clean, ui_lint 0 new, merge-tree vs 22 open PRs: no new conflicts
next: wait suites (/tmp/w/suite_branch.log, suite_base.log), push fix/heading-underline-color-7404, write prbody/7404r-fix
heartbeat: 2026-12-21T06:39:14Z (loop)
done: prbody/7404r-fix e390c6f6b50bf28735a441bd8cf9899464bad9cd (branch fix/heading-underline-color-7404 @ 069dbc3d5d) 2026-12-21T06:48:30Z
