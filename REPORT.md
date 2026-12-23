DONE

#8074 (8074s) real-app shots. Ubuntu 24.04 native build, x86_64, 4 cpu; Flutter 3.50.1; rustc 1.97.0 (2d8144b78 2026-07-07); WPE 2.48.7 + lunar icu72/avif15/dav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62) in /opt/wpe-sdk/lib.
BEFORE: 4ba95a19da952f1d9c168ff41dce15c30a1289e3 (upstream/dev). AFTER: 660e4b5f4f6735daf4d5a1416be31fe8d2284ee1 (dev + ab72439bf, 4f01e633e, e96a7bedd cherry-picked).
Library v41-20261126162443 (DB only, no index; auto index update turned off by the harness). Window 1280x900, DPR 1. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". Plugin: docs/plugin-sdk/examples/design-gallery with permissions app.startup_contributions, reader.toolbar, reader.context_menu, installed as a development plugin (LoadDevelopmentPluginRequested) -> real install dialog, then showPluginSettingsDialog.
BEFORE ran twice (1st run: harness had no auto-index switch, 2 progress widgets on screen); only the 2nd run is used.

## before log
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
rail labels [ספרייה=2, חיפוש=1, הגדרות=1]
requesting dev install from /tmp/w/plugin
install label "הוספת רכיבים לתוכנה" found=1
install row rect=384,543,512x135 label height=24
install description shown=1 len=234: התוסף יכול להוסיף לאוצריא כפתורים, פריטי תפריט ומידע, שמוצגים כבר כשהתוכנה נפתחת. אוצריא היא שמפעילה אותם, ולכן חלק מהפעולות יתבצעו בלי לפתוח את דף התוסף. למשל: פריט בתפריט שנפתח בלחיצה ימנית על טקסט בספר, או כפתור בסרגל הכלים של הספר
ready install window=1280x900 dpr=1.0 indexing/progress widgets=0
confirm buttons: 1
installed=true
permissions label "הוספת רכיבים לתוכנה" found=1
permissions row rect=384,314,500x135 label height=24
permissions description shown=1 len=234: התוסף יכול להוסיף לאוצריא כפתורים, פריטי תפריט ומידע, שמוצגים כבר כשהתוכנה נפתחת. אוצריא היא שמפעילה אותם, ולכן חלק מהפעולות יתבצעו בלי לפתוח את דף התוסף. למשל: פריט בתפריט שנפתח בלחיצה ימנית על טקסט בספר, או כפתור בסרגל הכלים של הספר
ready permissions window=1280x900 dpr=1.0 indexing/progress widgets=0
finished
15:25:36 watching /tmp/w/shots_before
15:26:23 captured install wid=8388611 size=1280x900
15:26:35 captured permissions wid=8388611 size=1280x900
15:26:40 finished

## after log
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
rail labels [ספרייה=2, חיפוש=1, הגדרות=1]
requesting dev install from /tmp/w/plugin
install label "רכיבים בפתיחת התוכנה" found=1
install row rect=384,543,512x97 label height=24
install description shown=1 len=113: כפתורים ופריטי תפריט שמופיעים עוד לפני שפתחת את התוסף. אחרי שפתחת אותו, זה תלוי בהרשאות לשורת העיון ולתפריט הטקסט
ready install window=1280x900 dpr=1.0 indexing/progress widgets=0
confirm buttons: 1
installed=true
permissions label "רכיבים בפתיחת התוכנה" found=1
permissions row rect=384,355,512x97 label height=24
permissions description shown=1 len=113: כפתורים ופריטי תפריט שמופיעים עוד לפני שפתחת את התוסף. אחרי שפתחת אותו, זה תלוי בהרשאות לשורת העיון ולתפריט הטקסט
ready permissions window=1280x900 dpr=1.0 indexing/progress widgets=0
finished
15:28:10 watching /tmp/w/shots_after
15:30:13 captured install wid=8388611 size=1280x900
15:30:25 captured permissions wid=8388611 size=1280x900
15:30:29 finished

## PNGs (qa-shots/8074s-real @ 67ce3aa61)
8074s_install_row_after_before.png 1080x151
8074s_permissions_row_after_before.png 1068x151
after_install.png 1280x900
after_permissions.png 1280x900
before_install.png 1280x900
before_permissions.png 1280x900
