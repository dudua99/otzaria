# Real Linux app frame log (QA 8038h)
Ubuntu 24.04 native build, Xvfb, Flutter 3.50.1, WPE 2.48.7 (+ lunar icu72/avif15/dav1d6, libjpeg-turbo 2.1.5), library v41-20261126162443 (sha256 verified), he_IL locale, window 1280x960. No plugin.
BEFORE = upstream/dev 4badfe05e (branch base). AFTER = a05d1cec0 (branch head). Harness: real_app_frames_test.dart (local only).

## before
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
rail labels [ספרייה=2, חיפוש=1, הגדרות=1]
first search: FindRefSuccess rows=5 interactive=5 spinners=[]
round 1: result opened, dialog closed
round 1 reopen frames (consecutive identical frames collapsed):
  FindRefSuccess rows=5 interactive=5 spinners=[] x3
  FindRefLoading rows=0 interactive=0 spinners=[12] x1
  FindRefSuccess rows=5 interactive=5 spinners=[] x26
round 1 reopen final refs=32 first=בראשית פרק א
round 2: result opened, dialog closed
round 2 reopen frames (consecutive identical frames collapsed):
  FindRefSuccess rows=5 interactive=5 spinners=[] x3
  FindRefLoading rows=0 interactive=0 spinners=[12] x1
  FindRefSuccess rows=5 interactive=5 spinners=[] x23
round 2 reopen final refs=32 first=בראשית פרק א
finished

## after
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
rail labels [ספרייה=1, חיפוש=1, הגדרות=1]
first search: FindRefSuccess rows=5 interactive=5 spinners=[]
round 1: result opened, dialog closed
round 1 reopen frames (consecutive identical frames collapsed):
  FindRefLoading rows=5 interactive=5 spinners=[] x1
  FindRefLoading rows=5 interactive=0 spinners=[12] x2
  FindRefSuccess rows=5 interactive=5 spinners=[] x35
round 1 reopen final refs=32 first=בראשית פרק א
round 2: result opened, dialog closed
round 2 reopen frames (consecutive identical frames collapsed):
  FindRefLoading rows=5 interactive=5 spinners=[] x1
  FindRefLoading rows=5 interactive=0 spinners=[12] x3
  FindRefSuccess rows=5 interactive=5 spinners=[] x32
round 2 reopen final refs=32 first=בראשית פרק א
finished

Note: in both runs the app started indexing in the background (auto index update was switched off only after start); it did not affect the dialog.
