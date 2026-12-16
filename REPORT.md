DONE

# 7514sh — real-app shots for 7514dd-qa (fix/pdf-scrollbar-text-look-7514 @ 96337f3e7)

- Ubuntu 24.04 native (cloud), 4 CPU, Flutter 3.50.1, rustc 1.100.1 (20ddd0171 2026-11-25), WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (SHOTS.md recipe; nothing new).
- Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8, Noto Sans Hebrew; window 1280x800 at (0,0), DPR 1.
- BEFORE upstream/dev 161265224cc22a5cebbee951a316c2c9efdc8552; AFTER local shots-after b29654cd0e4219decfc95dc894133ecad71c4727 = 401834f87 + c16a1ecdc + 96337f3e7 cherry-picked cleanly on the same dev.
- Library v41-20261126162443 (sha256 of parts and archive verified). No search index; auto index off; no indexing toast/progress in any shot (logged).
- PDF: 40 pages generated with package:pdf ('Page N'), opened as PdfBookTab at page 12. Text book: בראשית (index 0).
- Shots: qa-shots/7514-real @ cb78e8a5db492ca18e1b2448bfcf3de103a9b2a5 (all 12 raw URLs 200).

## Not as planned
- 1st BEFORE run: the app started indexing (auto-index was set off only after start, and a partial index was left). Removed index/ and index.in_flight.json and reran; auto-index stayed off from then on.
- 1st BEFORE run: my test skipped PdfScrollbar because it fills the whole Stack (not Positioned); fixed the finder.
- 1st AFTER drag shot: tester.createGesture down events make LiveTestWidgetsFlutterBinding paint a green pointer crosshair over the label. Re-ran AFTER with the drag done by the real X mouse (xdotool mousedown/mousemove, binding.shouldPropagateDevicePointerEvents=true). No green pixels in any final PNG; the 4 other AFTER shots of the re-run are pixel-identical (AE=0) to the first AFTER run. The BEFORE drag shot was dropped (task asks AFTER only).

## pixel checks (row through the thumb, x 1182..1211)
```
before_pdf_light y=300: 1x#C7C2BE 1x#D0CAC7 1x#D9D3D0 1x#E1DBD7 1x#E8E2DE 1x#EEE7E4 1x#F2EBE8 2x#977339 1x#D4C5AD 1x#FBFAF8 1x#F5F2EC 1x#FFFFFF 1x#99753C 1x#AF9366 1x#FFFEFE 1x#EEE8DF 1x#CDBB9F 1x#F6F3EF 1x#FCFBFA 1x#9D7B45 2x#977339 1x#D3C4B4 6x#F3E6DA 
after_pdf_light y=300: 1x#A09C99 1x#A9A4A2 1x#B3AEAB 1x#BDB8B5 1x#C7C2BE 1x#D1CBC8 1x#D9D3D0 1x#E1DBD7 1x#E8E2DE 1x#EEE7E4 1x#F2EBE8 2x#FFF8F4 8x#8C847A 2x#FFF8F4 1x#D3C4B4 6x#F3E6DA 
before_pdf_dark y=300: 1x#1C1C1C 1x#1D1D1D 1x#1F1F1F 1x#202020 1x#212121 2x#222222 2x#CEA161 1x#99733B 1x#5A3D0F 1x#6A4B1A 1x#452B00 1x#CDA060 1x#BC9254 1x#4A2F04 1x#775623 1x#A07941 1x#674818 1x#573A0D 1x#CA9D5E 2x#CEA161 1x#4F4539 6x#2F2921 
after_pdf_dark y=300: 1x#171717 1x#181818 1x#191919 1x#1B1B1B 1x#1C1C1C 1x#1E1E1E 1x#1F1F1F 1x#202020 1x#212121 2x#222222 2x#242424 8x#7C746C 2x#242424 1x#4F4539 6x#2F2921 
before_text_light y=113: 13x#FFF8F4 8x#8C847A 2x#FFF8F4 1x#D3C4B4 6x#F3E6DA 
after_text_light y=113: 13x#FFF8F4 8x#8C847A 2x#FFF8F4 1x#D3C4B4 6x#F3E6DA 
text_light before vs after AE=0; text_dark AE=0
drag label (#362F27) pixels in crop_after_pdf_drag_label: 1057
```

## before log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7514/מסמך לדוגמה.pdf pages=40; text book=בראשית
theme=light brightness=Brightness.light
pdf_light pdfScrollbars=1
pdf_light pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=16.0
pdf_light  thumb rect=Rect.fromLTRB(1189.0, 277.8, 1205.0, 327.8) color=Color(alpha: 0.8200, red: 0.5020, green: 0.3373, blue: 0.0627, colorSpace: ColorSpace.sRGB)
pdf_light  texts on thumb=[12]
pdf_light indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_light window=1280x800
text_light indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_light window=1280x800
theme=dark brightness=Brightness.dark
pdf_dark pdfScrollbars=1
pdf_dark pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=16.0
pdf_dark  thumb rect=Rect.fromLTRB(1189.0, 277.8, 1205.0, 327.8) color=Color(alpha: 0.8200, red: 0.9569, green: 0.7412, blue: 0.4353, colorSpace: ColorSpace.sRGB)
pdf_dark  texts on thumb=[12]
pdf_dark indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_dark window=1280x800
text_dark indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_dark window=1280x800
drag from thumb=Rect.fromLTRB(1189.0, 277.8, 1205.0, 327.8)
pdf_drag pdfScrollbars=1
pdf_drag pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=16.0
pdf_drag  thumb rect=Rect.fromLTRB(1189.0, 437.8, 1205.0, 487.8) color=Color(alpha: 0.8200, red: 0.5020, green: 0.3373, blue: 0.0627, colorSpace: ColorSpace.sRGB)
pdf_drag  texts on thumb=[21]
pdf_drag labels with "עמוד": []
pdf_drag indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_drag_light window=1280x800
after release labels with "עמוד": []
finished
12:47:11 watching /tmp/shots_before
12:48:11 captured pdf_light wid=8388611 size=1280x800
12:48:25 captured text_light wid=8388611 size=1280x800
12:48:42 captured pdf_dark wid=8388611 size=1280x800
12:48:57 captured text_dark wid=8388611 size=1280x800
12:49:16 captured pdf_drag_light wid=8388611 size=1280x800
12:49:18 finished
```
## after log (first run; its drag shot was replaced)
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7514/מסמך לדוגמה.pdf pages=40; text book=בראשית
theme=light brightness=Brightness.light
pdf_light pdfScrollbars=1
pdf_light pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=12.0
pdf_light  thumb rect=Rect.fromLTRB(1195.0, 277.8, 1203.0, 327.8) color=Color(alpha: 0.6500, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB)
pdf_light  texts on thumb=[]
pdf_light indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_light window=1280x800
text_light indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_light window=1280x800
theme=dark brightness=Brightness.dark
pdf_dark pdfScrollbars=1
pdf_dark pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=12.0
pdf_dark  thumb rect=Rect.fromLTRB(1195.0, 277.8, 1203.0, 327.8) color=Color(alpha: 0.5000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB)
pdf_dark  texts on thumb=[]
pdf_dark indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_dark window=1280x800
text_dark indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_dark window=1280x800
drag from thumb=Rect.fromLTRB(1195.0, 277.8, 1203.0, 327.8)
pdf_drag pdfScrollbars=1
pdf_drag pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=12.0
pdf_drag  thumb rect=Rect.fromLTRB(1195.0, 437.8, 1203.0, 487.8) color=Color(alpha: 0.8000, red: 0.5020, green: 0.3373, blue: 0.0627, colorSpace: ColorSpace.sRGB)
pdf_drag  texts on thumb=[]
pdf_drag labels with "עמוד": [עמוד 21]
pdf_drag indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_drag_light window=1280x800
after release labels with "עמוד": []
finished
12:51:19 watching /tmp/shots_after
12:53:28 captured pdf_light wid=8388611 size=1280x800
12:53:43 captured text_light wid=8388611 size=1280x800
12:54:00 captured pdf_dark wid=8388611 size=1280x800
12:54:15 captured text_dark wid=8388611 size=1280x800
12:54:35 captured pdf_drag_light wid=8388611 size=1280x800
12:54:37 finished
```
## after2 log (real-mouse drag; source of after_pdf_drag_light.png)
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7514/מסמך לדוגמה.pdf pages=40; text book=בראשית
theme=light brightness=Brightness.light
pdf_light pdfScrollbars=1
pdf_light pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=12.0
pdf_light  thumb rect=Rect.fromLTRB(1195.0, 277.8, 1203.0, 327.8) color=Color(alpha: 0.6500, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB)
pdf_light  texts on thumb=[]
pdf_light indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_light window=1280x800
text_light indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_light window=1280x800
theme=dark brightness=Brightness.dark
pdf_dark pdfScrollbars=1
pdf_dark pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=12.0
pdf_dark  thumb rect=Rect.fromLTRB(1195.0, 277.8, 1203.0, 327.8) color=Color(alpha: 0.5000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB)
pdf_dark  texts on thumb=[]
pdf_dark indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_dark window=1280x800
text_dark indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_dark window=1280x800
drag from thumb=Rect.fromLTRB(1195.0, 277.8, 1203.0, 327.8)
pdf_drag pdfScrollbars=1
pdf_drag pdfTrack rect=Rect.fromLTRB(0.0, 96.0, 1205.0, 800.0) trackThickness=12.0
pdf_drag  thumb rect=Rect.fromLTRB(1195.0, 437.8, 1203.0, 487.8) color=Color(alpha: 0.8000, red: 0.5020, green: 0.3373, blue: 0.0627, colorSpace: ColorSpace.sRGB)
pdf_drag  texts on thumb=[]
pdf_drag labels with "עמוד": [עמוד 21]
pdf_drag indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_drag_light window=1280x800
after release labels with "עמוד": []
finished
12:56:32 watching /tmp/shots_after2
12:58:45 captured pdf_light wid=8388611 size=1280x800
12:59:00 captured text_light wid=8388611 size=1280x800
12:59:16 captured pdf_dark wid=8388611 size=1280x800
12:59:31 captured text_dark wid=8388611 size=1280x800
12:59:49 captured pdf_drag_light wid=8388611 size=1280x800
12:59:52 finished
win X=0 Y=0 W=1280 H=800 thumb=1199,303
down+moved to 1199,463
```
## PNGs
```
after_pdf_dark.png 1280x800
after_pdf_drag_light.png 1280x800
after_pdf_light.png 1280x800
after_text_dark.png 1280x800
after_text_light.png 1280x800
before_pdf_dark.png 1280x800
before_pdf_light.png 1280x800
before_text_dark.png 1280x800
before_text_light.png 1280x800
crop_after_pdf_drag_label.png 400x160
crop_after_pdf_left_text_right.png 324x262
crop_pdf_light_before_left_after_right.png 324x262
```
Files: shots_7514_test.dart and drag_driver.sh next to this report (local only, never committed to any app branch).
