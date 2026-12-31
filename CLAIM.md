claim lib8644 2026-12-31T20:53:02Z worker 00-A
instructions: FIX.md + notes/dec31.md section lib8644
will: library fix for Shaar HaTziyun heRef in SeforimLibrary
heartbeat: 2026-12-31T20:57:09Z
done so far:
- source text checked (otzaria-library tashmaToOtzaria/.../שער הציון.txt @ bbe60ff): 697 "סימן X" h2, every content line opens with "(X)" except 2 (author line, closing line); 7 starred "(X*)"; 21 (siman,letter) keys repeat (siman לו restarts 13 times, צ מה, רמג א/ב, רמח א-ה).
- plan: SeforimLibrary branch fix/shaar-hatziyun-heref-8644 off upstream/otzaria 75318fe; per-book pre-pass gives "שער הציון, <siman>, <letter>", duplicates/starred/unmarked keep "<title> <line>".
next: write SimanSeifKatanRefs + test in generator/otzariasqlite, run :otzariasqlite:jvmTest (needs JDK25 from github temurin release)
heartbeat: 2026-12-31T21:16:48Z
wip: dudua99/seforimlibrary fix/shaar-hatziyun-heref-8644 7b7bcee (test 8b7a615 fails on 75318fe, passes after)
done so far: SimanSeifKatanRefsTest 4/4 after, 1 fail before; real book probe 17796 addressed / 187 default, key for "שטז יח" resolves.
next: full :otzariasqlite:jvmTest + :generator-common:jvmTest (local build needs JDK25 from github temurin, android plugin + compose stub removed locally only), then prbody/lib8644-fix
done: prbody/lib8644-fix 93377330a (2026-12-31T21:25:32Z); library branch dudua99/SeforimLibrary fix/shaar-hatziyun-heref-8644 @ 7b7bcee
