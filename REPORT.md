# 7033n — real-app shots (PR #7041, "+" icon and workspace name in one pill)
Linux build on Xvfb (1920x1080, openbox, DPR 1, LANG=he_IL.UTF-8), Flutter 3.50.1, library v41-20261126162443 + its search index.
BEFORE = feat/workspace-name-top-bar-7033 @ dbbf43b71 (name as separate text + divider). AFTER = 0051d1b02 (pill).
Two workspaces: "גמרא ברכות" (active), "שיעור ערב"; 5 tabs.
- before_/after_wide_reading(.png, _dark): reading screen, 1280x800, light / dark
- before_/after_wide_library(.png, _dark): library screen, 1280x800, light / dark
- before_/after_medium_reading.png: 700x800 — icon-only button in both (unchanged)
- topbar_<state>_before_after_2x.png: right half of the top bar (x 640-1280, y 0-56), before (top) / after (bottom), scaled 2x
- topbar_medium_reading_before_after.png: top bar at 700, before / after
Widget-tree proof: plusInsideName (the "+" icon inside ValueKey('title-bar-workspace-name')) = 0 before, 1 after at 1280; 0 at 700 in both.
