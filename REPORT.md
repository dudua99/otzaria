# 7384u real shots

Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libs + libjpeg62 (SHOTS.md), Xvfb 3000x2000 + openbox, GDK_SCALE=2, LANG=he_IL.UTF-8, window 1280x800 DPR2, library v41 (DB + index, sha256 verified).
BEFORE upstream/dev e9d50c3de; AFTER 1f638d4d56db09b76fc5af6a39621d6981ce2cd9. Shots qa-shots/7384u-real @ 44c8e36b9. Crop 880x800+300+620 (physical px); diff bbox before/after menu 444x148+340+1198, submenu 781x183+346+1158 — both inside the crop.

## before log
```
phase=before paths lib=/root/.local/share/otzaria/books
book: בראשית cat=תנ״ך, תורה
active=[רש"י על בראשית] links=20272
items=6 first rect=Rect.fromLTRB(28.0, 297.0, 318.0, 396.0) text="תהו ובהו. תֹּהוּ לְשׁוֹן תֵּמַהּ וְשִׁמָּמוֹן, שֶׁ"
dark=false
menu at=Offset(173.0, 327.0) texts=[בראשית, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, מפרשים, קישורים, הערות, רש"י על בראשית, פרק א, פסוק ב, פרק א, פסוק ד, בראשית, , פרק א, חיפוש, העתקה, הערה, קישור, העתק את כל הפסקה, מפרשים, קישורים, פתח ועבור לכרטיסייה, פתח בכרטיסייה חדשה, דווח על טעות בספר, דווח על יעד הקישור]
rows: old book=1 old target=1 new=0
ready menu_light window=1280x800 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
dark=true
menu at=Offset(173.0, 327.0) texts=[בראשית, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, מפרשים, קישורים, הערות, רש"י על בראשית, פרק א, פסוק ב, פרק א, פסוק ד, בראשית, , פרק א, חיפוש, העתקה, הערה, קישור, העתק את כל הפסקה, מפרשים, קישורים, פתח ועבור לכרטיסייה, פתח בכרטיסייה חדשה, דווח על טעות בספר, דווח על יעד הקישור]
rows: old book=1 old target=1 new=0
ready menu_dark window=1280x800 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
finished
19:58:18 watching /tmp/shots_before
19:59:21 captured menu_light wid=12582915 size=2560x1600
19:59:33 captured menu_dark wid=12582915 size=2560x1600
19:59:35 finished
```
## after log
```
phase=after paths lib=/root/.local/share/otzaria/books
book: בראשית cat=תנ״ך, תורה
active=[רש"י על בראשית] links=20272
items=6 first rect=Rect.fromLTRB(28.0, 297.0, 318.0, 396.0) text="תהו ובהו. תֹּהוּ לְשׁוֹן תֵּמַהּ וְשִׁמָּמוֹן, שֶׁ"
dark=false
menu at=Offset(173.0, 327.0) texts=[בראשית, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, מפרשים, קישורים, הערות, רש"י על בראשית, פרק א, פסוק ב, פרק א, פסוק ד, בראשית, , פרק א, חיפוש, העתקה, הערה, קישור, העתק את כל הפסקה, מפרשים, קישורים, פתח ועבור לכרטיסייה, פתח בכרטיסייה חדשה, דווח]
rows: old book=0 old target=0 new=1
ready menu_light window=1280x800 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
submenu: book=1 target=1
ready submenu_light window=1280x800 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
dark=true
menu at=Offset(173.0, 327.0) texts=[בראשית, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, מפרשים, קישורים, הערות, רש"י על בראשית, פרק א, פסוק ב, פרק א, פסוק ד, בראשית, , פרק א, חיפוש, העתקה, הערה, קישור, העתק את כל הפסקה, מפרשים, קישורים, פתח ועבור לכרטיסייה, פתח בכרטיסייה חדשה, דווח]
rows: old book=0 old target=0 new=1
ready menu_dark window=1280x800 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
submenu: book=1 target=1
ready submenu_dark window=1280x800 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
finished
19:59:41 watching /tmp/shots_after
20:02:46 captured menu_light wid=12582915 size=2560x1600
20:02:52 captured submenu_light wid=12582915 size=2560x1600
20:03:04 captured menu_dark wid=12582915 size=2560x1600
20:03:10 captured submenu_dark wid=12582915 size=2560x1600
20:03:14 finished
```
