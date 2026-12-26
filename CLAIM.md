claim: shots-8278
when: 2026-12-26T22:53:27Z
worker: 00-W2
plan: real-app before/after captures of the branch in prbody/8278-fix VERDICT (newest head) per notes/linuxshots/SHOTS.md -> qa-shots/8278-real, then prbody/shots-8278-fix
instructions: WORKER.md + notes/linuxshots/SHOTS.md + prbody/8278-fix BODY.md REAL SHOTS comment
progress 2026-12-26T22:58:08Z: env ready (flutter 3.50.1, apt deps, WPE 2.48.7 + lunar libs + libjpeg62 in /opt/wpe-sdk/lib, library v41 db). BEFORE=29ee380c6 (dev), AFTER=067f8821a (branch head; base==dev so no cherry-pick needed).
harness: /tmp/w/shots_8278_test.dart (personal folder $HOME/otzaria-8278-books with 2 txt + .כותרות.csv, opens each with left pane on 'כותרות')
next: prepare_native_build_dependencies + CMakeCache prefix, Xvfb, run before/after, push qa-shots/8278-real + prbody/8278-shots + prbody/shots-8278-fix
done: prbody/shots-8278-fix 6c1c48e55 (shots qa-shots/8278-real 4362a05ff, report prbody/8278-shots 315536e54) 2026-12-26T23:11:04Z
