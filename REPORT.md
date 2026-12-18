DONE

# 7781 — real-app shots (fix/default-commentators-by-generation-7781)

- Ubuntu 24.04 native (cloud), Flutter 3.50.1, WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (SHOTS.md recipe; avif/dav1d are under pool/universe on old-releases).
- Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1400x900, DPR 1. Clean profile, light theme.
- BEFORE upstream/dev 1ac6201a72814dddf3e185c1d57625a6595b57ff; AFTER = the 2 fix commits cherry-picked on it (a2a2c12ad1d53f802be6376fc2bbdf824ea69182; same content as branch head 57e02853e).
- Library v41-20261126162443 (sha256 f768b8f8… verified). No search index; auto index off; no indexing/progress/snackbar in the shots (logged).
- Biographies data as in CI's fetch-biographies action (assets/bio/biographies-app.json.gz from toldot-gedolei-yisrael latest release + author_biographies.json from otzaria-library main), in BOTH phases. Without it (a plain local build) AFTER gives מגיד משנה, השגות הראב"ד, כסף משנה (generation only; no death years).
- Book: משנה תורה, הלכות איסורי ביאה, opened at line 14 (linked to all three commentators), default selection (explicit=false), commentary pane open.
- side_by_side_panel.png: left 700 px of each window; left half = AFTER, right half = BEFORE.

## before log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
book=משנה תורה, הלכות איסורי ביאה explicit=false 
activeCommentators=[כסף משנה על משנה תורה, הלכות איסורי ביאה, מגיד משנה על משנה תורה, הלכות איסורי ביאה, השגות הראב"ד על משנה תורה, הלכות איסורי ביאה]
groups=[ראשונים: [מגיד משנה על משנה תורה, הלכות איסורי ביאה, השגות הראב"ד על משנה תורה, הלכות איסורי ביאה, ברכת אברהם על משנה תורה, הלכות איסורי ביאה, מגדל עוז על משנה תורה, הלכות איסורי ביאה], אחרונים: [כסף משנה על משנה תורה, הלכות איסורי ביאה, אבן האזל על משנה תורה, הלכות איסורי ביאה, אבן ישראל, אבני שהם]]
  rt@(1042,12) משנה תורה, הלכות איסורי ביאה
  rt@(28,222) כסף משנה על משנה תורה, הלכות איסורי ביאה
  rt@(556,52) משנה תורה, הלכות איסורי ביאה,
panel headers top→bottom: ["כסף משנה על משנה תורה, הלכות איסורי ביאה"@(28,222)]
panel indexing=[] progress=0 snackbars=0 dialogs=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready panel window=1400x900
```
## after log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
book=משנה תורה, הלכות איסורי ביאה explicit=false 
activeCommentators=[השגות הראב"ד על משנה תורה, הלכות איסורי ביאה, מגיד משנה על משנה תורה, הלכות איסורי ביאה, כסף משנה על משנה תורה, הלכות איסורי ביאה]
groups=[ראשונים: [השגות הראב"ד על משנה תורה, הלכות איסורי ביאה, מגיד משנה על משנה תורה, הלכות איסורי ביאה, ברכת אברהם על משנה תורה, הלכות איסורי ביאה, מגדל עוז על משנה תורה, הלכות איסורי ביאה], אחרונים: [כסף משנה על משנה תורה, הלכות איסורי ביאה, אבן האזל על משנה תורה, הלכות איסורי ביאה, אבן ישראל, אבני שהם]]
  rt@(1042,12) משנה תורה, הלכות איסורי ביאה
  rt@(28,222) השגות הראב"ד על משנה תורה, הלכות איסורי ביאה
  rt@(28,411) מגיד משנה על משנה תורה, הלכות איסורי ביאה
  rt@(556,52) משנה תורה, הלכות איסורי ביאה,
panel headers top→bottom: ["השגות הראב"ד על משנה תורה, הלכות איסורי ביאה"@(28,222), "מגיד משנה על משנה תורה, הלכות איסורי ביאה"@(28,411)]
panel indexing=[] progress=0 snackbars=0 dialogs=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready panel window=1400x900
```
## watch logs
```
11:16:38 watching /tmp/shots_before
11:17:18 captured panel wid=8388611 size=1400x900
11:17:19 finished
11:14:39 watching /tmp/shots_after
11:15:20 captured panel wid=8388611 size=1400x900
11:15:21 finished
```
