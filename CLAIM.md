claim lib8644 2026-12-31T20:53:02Z worker 00-A
instructions: FIX.md + notes/dec31.md section lib8644
will: library fix for Shaar HaTziyun heRef in SeforimLibrary
heartbeat: 2026-12-31T20:57:09Z
done so far:
- source text checked (otzaria-library tashmaToOtzaria/.../שער הציון.txt @ bbe60ff): 697 "סימן X" h2, every content line opens with "(X)" except 2 (author line, closing line); 7 starred "(X*)"; 21 (siman,letter) keys repeat (siman לו restarts 13 times, צ מה, רמג א/ב, רמח א-ה).
- plan: SeforimLibrary branch fix/shaar-hatziyun-heref-8644 off upstream/otzaria 75318fe; per-book pre-pass gives "שער הציון, <siman>, <letter>", duplicates/starred/unmarked keep "<title> <line>".
next: write SimanSeifKatanRefs + test in generator/otzariasqlite, run :otzariasqlite:jvmTest (needs JDK25 from github temurin release)
