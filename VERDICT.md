READY
patch for Otzaria/opentype_shaper main e51083c: 0001-fix-pdf-reject-fonts-without-outlines-and-truncated-.patch (git am); author dudua99; no PR opened.
Behavior change for the maintainer to know about: bitmap-only fonts (e.g. NotoColorEmoji, CBDT) now throw FormatException, so Otzaria embeds the full file (its existing fallback) instead of an empty-outline subset. All 15 Otzaria fonts: byte-identical output before and after.
Commands: export OPENTYPE_SHAPER_TEST_FONT=<NotoSerifHebrew[wdth,wght].ttf>; dart format lib test; dart analyze; flutter test (Flutter 3.50.1): 79 pass, 1 skip.
