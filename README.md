home7892 evidence: widget test run on upstream/dev bcaafd11b (copy to test/library/view/ and run flutter test). Output:
EVID מחשבת ישראל w=300.0 scale=1.0 lines=1 exceeded=false textW=194.0
EVID מחשבת ישראל w=300.0 scale=1.3 lines=1 exceeded=true textW=194.0   (Ahem test font: 11 glyphs x 18.2px; real Hebrew font is ~half)
EVID מחשבת ישראל w=440.0 scale=1.0 lines=1 exceeded=false textW=334.0
EVID מחשבת ישראל w=440.0 scale=1.3 lines=1 exceeded=false textW=334.0
long title -> lines=1, ellipsis + tooltip (maxLines: 1), never two lines.
