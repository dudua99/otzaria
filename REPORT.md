DONE

Environment: Ubuntu 24.04 native (no chroot), Flutter 3.50.1, rustup stable preinstalled, WPE SDK 2.48.7 (+ lunar libicu72/libavif15/libdav1d6, libjpeg.so.62 from libjpeg-turbo 2.1.5), Xvfb 1920x1080x24 + openbox, LANG he_IL.UTF-8.
BEFORE = upstream/dev e0293da15 (worktree). AFTER = feat/note-editor-move-7662 7065dceb4 (= e0293da15 + cc3146c91 + 7065dceb4).
Library v41-20261126162443 (DB sha256 verified), no prebuilt index (first BEFORE run showed the indexing toast; BEFORE was re-run after indexing finished — the shots used are from run 2). Window 1536x864, DPR 1.
qa-shots/7662-real @ 4fae235cdc6b08df6e386df50cf3e82d2296e2c4

## [SHOTS] BEFORE (run 2)
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
rail [ספרייה=2, חיפוש=1, הגדרות=1]
book loaded ברכות
shot 1_dialog: dialog=1 inline=0 toSide=0 toDialog=0 progress=0 indexTexts=[]
  editor text="הערה לדוגמה שעוברת בין החלון הצף לחלונית"
ready 1_dialog window=1536x864
phase hasMoveButton=false
shot 2_side: dialog=0 inline=1 toSide=0 toDialog=0 progress=0 indexTexts=[]
  editor text="הערה לדוגמה שעוברת בין החלון הצף לחלונית"
ready 2_side window=1536x864
finished
13:35:38 watching /tmp/claude-0/shots/s_before
13:36:25 captured 1_dialog wid=8388611 size=1536x864
13:36:41 captured 2_side wid=8388611 size=1536x864
13:36:41 finished
```
## [SHOTS] AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
rail [ספרייה=2, חיפוש=1, הגדרות=1]
book loaded ברכות
shot 1_dialog: dialog=1 inline=0 toSide=1 toDialog=0 progress=0 indexTexts=[]
  editor text="הערה לדוגמה שעוברת בין החלון הצף לחלונית"
ready 1_dialog window=1536x864
phase hasMoveButton=true
shot 2_side: dialog=0 inline=1 toSide=0 toDialog=1 progress=0 indexTexts=[]
  editor text="הערה לדוגמה שעוברת בין החלון הצף לחלונית"
ready 2_side window=1536x864
shot 3_dialog_again: dialog=1 inline=0 toSide=1 toDialog=0 progress=0 indexTexts=[]
  editor text="הערה לדוגמה שעוברת בין החלון הצף לחלונית"
ready 3_dialog_again window=1536x864
finished
13:31:30 watching /tmp/claude-0/shots/s_after
13:34:29 captured 1_dialog wid=8388611 size=1536x864
13:34:37 captured 2_side wid=8388611 size=1536x864
13:34:44 captured 3_dialog_again wid=8388611 size=1536x864
13:34:44 finished
```
## PNGs
```
after_1_dialog.png 1536x864 214839B
after_2_side.png 1536x864 208018B
after_3_dialog_again.png 1536x864 183564B
before_1_dialog.png 1536x864 214192B
before_2_side.png 1536x864 207992B
```
