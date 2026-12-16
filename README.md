wip for lib7317 (+ shared build with lib7315; claim/lib-lib7317, claim/lib-lib7315).
Fork dudua99/SeforimLibrary: fix/seifim-undeclared-sa-commentaries-7317 (test, fix on otzaria 1ccca151) and fix/declared-base-per-section-7315.
work/ = shared pipeline (pipeline3.sh, resumable via done.* markers in /home/user/work; trees v1=beabce5f+wa.diff, v2=beabce5f+7315(4)+7317(2)+wa.diff).
Setup: dl.sh into /home/user/work/in (unzip exits 1 on filename-encoding warnings; extraction is complete), seed: unzstd in/seed.buildstate.zst -> v1/build/seforim.db.buildstate,
acronymizer.db -> <tree>/generator/otzariasqlite/build/acronymizer/, gradle.properties + google-mirror.gradle -> ~/.gradle (init.d), JDK temurin 25.0.1+8 (github) symlinked as /home/user/jdk/jdk-25.0.5.1.
