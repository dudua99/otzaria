DONE

# #6550 real-app shots
- Env: Ubuntu 24.04.5 native (no chroot), 4 CPU, 15G RAM; Flutter 3.47.9; Rust stable (rustup); WPE runtime 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib
- BEFORE = upstream/dev 13492a654e25a1bdcae560f30a7fecf56e896f2c; AFTER = 4e9bd77fea93f28323c9aff6a36b766219d51c83 (fix branch head, 2 commits on that base); same worktree, same build dir
- Library v41-20261126162443 (DB + index, all sha256 verified); window 1536x864 on Xvfb 1920x1080x24, openbox, LANG=he_IL.UTF-8
- Output: qa-shots/6550-real b86f5d7688474c017044777973438b1773e26f87
- Not as planned: 1st BEFORE attempt aborted (links pane closed by default → test now toggles the pane via toggleCommentatorsPaneNotifier) and that attempt started indexing, so the data dir was wiped and the v41 index installed before the real runs.

## [SHOTS] before
```
paths lib=/root/.local/share/otzaria/books
rail: {ספרייה, עיון, חיפוש, כלים, הגדרות}
pane closed: toggling commentary pane
links tab found: 1
links=60 titles=[אבודרהם, אבן האזל על משנה תורה, הלכות קריאת שמע, אגרא דכלה, אגרא דכלה, אהל יעקב על התורה, אור זרוע, ארץ חמדה, ארץ חמדה, אשל אברהם על שולחן ערוך אורח חיים, בועז על משנה תמיד, ביאור הגר"א על שולחן ערוך אורח חיים, ביאור הגר"א על שולחן ערוך אורח חיים, בית יוסף, בן יהוידע על בבא קמא, בן יהוידע על בבא קמא, בן יהוידע על נזיר, בן יהוידע על סנהדרין, בן יהוידע על עבודה זרה, בן יהוידע על שבת, בניהו על ראש השנה, ברית משה, הון עשיר על משנה ברכות, הסולם על ספר הזהר, העמק שאלה על שאילתות דרב אחאי גאון, חיים וחסד, טור, יכין מדות, יערות דבש חלק א, ירמיהו, ליקוטי מוהר"ן, ליקוטי מוהר"ן, נצח ישראל, ערוך השולחן, פירוש שלמה סיריליו על תלמוד ירושלמי שביעית, פירושים והערות מהרב יהושע הרטמן על דרוש על התורה, פירושים והערות מהרב יהושע הרטמן על נצח ישראל, פירושים והערות מהרב יהושע הרטמן על נצח ישראל, פלא יועץ, פרדס יוסף, פרישה, צדקת הצדיק, ציון לנפש חיה על ברכות, ציון לנפש חיה על ברכות, רא"ה על ברכות, רבינו יונה על ברכות, רד"ק על בראשית, רש"י על ברכות, רש"י על יומא, רש"ש על עירובין, רשב״א על ברכות, רש״ש על משנה עירובין, שבת, שולחן ערוך, אורח חיים, שולחן ערוך, אורח חיים, שיחת מלאכי השרת, שני לוחות הברית, תולדות יעקב יוסף, תולדות יעקב יוסף, תולדות יעקב יוסף, תועפות ראם]
query many="ברכות" (7) single="אבודרהם" (1)
state many navigator=1/7 tiles=7 expanded=0 emptyMsg=0 busy=0
ready many window=1536x864
state many_enter navigator=2/7 tiles=3 expanded=1 emptyMsg=0 busy=0
ready many_enter window=1536x864
state single navigator=<none> tiles=1 expanded=0 emptyMsg=0 busy=0
ready single window=1536x864
state none navigator=<none> tiles=0 expanded=0 emptyMsg=1 busy=0
ready none window=1536x864
finished
```
## [SHOTS] after
```
paths lib=/root/.local/share/otzaria/books
rail: {ספרייה, עיון, חיפוש, כלים, הגדרות}
pane closed: toggling commentary pane
links tab found: 1
links=60 titles=[אבודרהם, אבן האזל על משנה תורה, הלכות קריאת שמע, אגרא דכלה, אגרא דכלה, אהל יעקב על התורה, אור זרוע, ארץ חמדה, ארץ חמדה, אשל אברהם על שולחן ערוך אורח חיים, בועז על משנה תמיד, ביאור הגר"א על שולחן ערוך אורח חיים, ביאור הגר"א על שולחן ערוך אורח חיים, בית יוסף, בן יהוידע על בבא קמא, בן יהוידע על בבא קמא, בן יהוידע על נזיר, בן יהוידע על סנהדרין, בן יהוידע על עבודה זרה, בן יהוידע על שבת, בניהו על ראש השנה, ברית משה, הון עשיר על משנה ברכות, הסולם על ספר הזהר, העמק שאלה על שאילתות דרב אחאי גאון, חיים וחסד, טור, יכין מדות, יערות דבש חלק א, ירמיהו, ליקוטי מוהר"ן, ליקוטי מוהר"ן, נצח ישראל, ערוך השולחן, פירוש שלמה סיריליו על תלמוד ירושלמי שביעית, פירושים והערות מהרב יהושע הרטמן על דרוש על התורה, פירושים והערות מהרב יהושע הרטמן על נצח ישראל, פירושים והערות מהרב יהושע הרטמן על נצח ישראל, פלא יועץ, פרדס יוסף, פרישה, צדקת הצדיק, ציון לנפש חיה על ברכות, ציון לנפש חיה על ברכות, רא"ה על ברכות, רבינו יונה על ברכות, רד"ק על בראשית, רש"י על ברכות, רש"י על יומא, רש"ש על עירובין, רשב״א על ברכות, רש״ש על משנה עירובין, שבת, שולחן ערוך, אורח חיים, שולחן ערוך, אורח חיים, שיחת מלאכי השרת, שני לוחות הברית, תולדות יעקב יוסף, תולדות יעקב יוסף, תולדות יעקב יוסף, תועפות ראם]
query many="ברכות" (7) single="אבודרהם" (1)
state many navigator=נמצאו 7 תוצאות tiles=7 expanded=0 emptyMsg=0 busy=0
ready many window=1536x864
state many_enter navigator=1/7 tiles=1 expanded=1 emptyMsg=0 busy=0
ready many_enter window=1536x864
state single navigator=נמצאו 1 תוצאות tiles=1 expanded=0 emptyMsg=0 busy=0
ready single window=1536x864
state none navigator=אין תוצאות tiles=0 expanded=0 emptyMsg=1 busy=0
ready none window=1536x864
finished
```
## watch.log
```
12:07:56 watching /tmp/shots_before
12:10:10 captured many wid=8388611 size=1536x864
12:10:17 captured many_enter wid=8388611 size=1536x864
12:10:23 captured single wid=8388611 size=1536x864
12:10:30 captured none wid=8388611 size=1536x864
12:10:33 finished
12:10:48 watching /tmp/shots_after
12:13:08 captured many wid=8388611 size=1536x864
12:13:15 captured many_enter wid=8388611 size=1536x864
12:13:22 captured single wid=8388611 size=1536x864
12:13:29 captured none wid=8388611 size=1536x864
12:13:31 finished
```
## PNGs
- after_many.png 1536x864
- after_many_enter.png 1536x864
- after_none.png 1536x864
- after_single.png 1536x864
- before_many.png 1536x864
- before_many_enter.png 1536x864
- before_none.png 1536x864
- before_single.png 1536x864
