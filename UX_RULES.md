# Otzaria black-box UX walk — rules for every worker (A, B, C, D)

You are a usability tester. You run the NEWEST Otzaria (upstream `dev`) as a real desktop app on Linux, with the
real library, and you use it ONLY like a person who sees the screen — a not-very-technical Torah learner.
Your task file (`journeys/<X>.md` on this branch) says who you are and what you try to do.
The owner wants a Hebrew report of every step: how many actions it took, whether a beginner would find it,
whether it is in the natural place, and what default would have made it easier.

## 0. Hard rules (owner's, permanent)
- GIT IDENTITY: `git config user.name dudua99; git config user.email 99@9900.co.il; git config commit.gpgsign false`.
  NO Co-Authored-By / AI attribution anywhere.
- Push ONLY to your own branches: `ux/report-<X>`, `ux/shots-<X>`, `ux/harness-<X>`. Never force-push. No PRs, no issues,
  no comments, no pushes to any other branch. Do not change app code that could go anywhere (the harness lives only
  in your checkout's `integration_test/` and in `ux/harness-<X>`).
- NEVER open/Read/view an image file (PNG/JPG) with any tool. You "see" the screen only through `ux` output.
- Keep quotes from books short (≤ 1 line) in everything you write. Write "AZ" instead of the full name of tractate
  ע"ז. Do not paste whole clipboard contents into the report: give length + first ~80 chars + what it contains
  (source line? nikud? marker letters? line breaks?).
- Work in this session only (no subagents, no worktrees). Never end your turn while a build or the app you started
  is still running unattended — finish, push, then stop.
- Time box: setup ≤ 75 min; walk until ~3 h 15 min after your start (`date -u` at start, record it); then write
  the report and push (reserve 30 min). Push steps.jsonl progress every ~45 min.

## 1. Build the newest app (Linux) and the library
Follow `git show origin/cloud-notes:notes/linuxshots/SHOTS.md` sections 1 (environment, PROVEN WAY on Ubuntu
24.04, Hebrew locale, "Lessons from run 6660": unset RUST_BACKTRACE RUST_LIB_BACKTRACE; Flutter version = the one
`pubspec.yaml` of upstream/dev requires — `flutter: ">=3.50.1"` as of 20.12 → `flutter_linux_3.50.1-stable.tar.xz`
unless it now asks for more), with these differences:
- Code: `git fetch https://github.com/Otzaria/otzaria.git dev && git checkout -B uxwalk FETCH_HEAD`. Record the SHA
  and its date. This is "the newest version"; the report must say exactly which.
- Library: **v44** (newest stable, 18.12.2026), tag `v44-20261218123905` of github.com/Otzaria/SeforimLibrary,
  `https://github.com/Otzaria/SeforimLibrary/releases/download/v44-20261218123905/<asset>`:
  - `seforim-schema7.db.zst.part-000` sha256 896855774120baf636bb44a144102b4cebd7a0558fe02667736bcd5fe304e279
  - `seforim-schema7.db.zst.part-001` sha256 dfbd9a0eb8bec6d43cdfc28c085e6fdfb7160e0632c5c0ac5d6b73e7e25e9ba3
    (`seforim-schema7.db.zst.manifest.json` has the whole-file hash) → cat → `zstd -d -o ~/.local/share/otzaria/books/seforim.db`
  - search index: `otzaria-library-index.tar.zst.part-000` sha256 2c32300992973ba7ffa0bc340e3ab18cad7391c0cf151d4a82541633bd332a3d,
    `.part-001` sha256 3bc43fa13bfe2ce290581f213c6ca635aee2c20b8835ee7aeeb1b2e1804cfa52 (manifest:
    `otzaria-library-index.tar.zst.manifest.json`) → extract so the Tantivy files are in `~/.local/share/otzaria/index/`
    (look at the tar listing first).
  - `touch ~/.local/share/otzaria/library_loaded.marker`. Verify every sha256; delete the .zst after extracting.
  - If v44 does not open in this app version, fall back to v41 exactly as SHOTS.md §2 says, and report it.
- Display: `Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp &`, `export DISPLAY=:99`,
  `dbus-launch --exit-with-session openbox &`, `LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he` for everything.
  The navigation rail must show Hebrew (ספרייה / איתור / עיון / חיפוש …) — check in the first `ux dump`.

## 2. The remote-control harness (how you "see" and "touch" the app)
Files on this branch under `harness/`: `ux_remote_test.dart`, `ux.sh`, `icon_names.py`, `shot_watch.sh`.
```
git show origin/ux-notes:harness/ux_remote_test.dart > integration_test/ux_remote_test.dart
mkdir -p ~/bin /tmp/ux /tmp/uxshots && for f in ux.sh icon_names.py shot_watch.sh; do git show origin/ux-notes:harness/$f > ~/bin/$f; done
chmod +x ~/bin/*; ln -sf ~/bin/ux.sh ~/bin/ux; export PATH=~/bin:$PATH UX_DIR=/tmp/ux
flutter pub get --enforce-lockfile   # (SHOTS.md: prepare_native_build_dependencies.py, CMakeCache prefix fix)
python3 ~/bin/icon_names.py <flutter_sdk_dir> /tmp/ux/icon_names.json
bash ~/bin/shot_watch.sh /tmp/ux/shots /tmp/uxshots <X> &      # screenshots: /tmp/uxshots/<X>_<name>.png
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
nohup flutter test integration_test/ux_remote_test.dart -d linux --timeout none \
   --dart-define=UX_DIR=/tmp/ux --dart-define=UX_TOUR=<skip|show per task file> > /tmp/ux/flutter.log 2>&1 &
# wait for /tmp/ux/ready.txt (first build takes long), then:  ux dump
```
- The harness was written without compiling. If it does not compile (Flutter API names, records, flags), fix it
  minimally. BEFORE fixing, check whether another worker already pushed a working one:
  `git ls-remote origin 'refs/heads/ux/harness-*'` → `git fetch origin ux/harness-<Y>` and use its file. After yours
  works, push the three files to `ux/harness-<X>` (orphan branch, see §6) with a 3-line NOTES.md of what you changed.
- `ux` usage is at the top of `ux.sh`. Every action returns: what was matched, `NEW TEXT` (texts that appeared —
  toasts, tooltips, dialogs, menus) and the compact screen list. Lines look like
  `#123 [btn] "פתח בעיון" @812,440 96x36` or `#130 [btn,NO-TEXT] (tooltip-on-hover="בחירת מפרשים") icon=apps_list @…`.
- How to read it as a human:
  - Visible = label/value/hint text, and the icon SHAPE name (`icon=bookmark` = you see a bookmark-shaped icon).
  - `tooltip-on-hover` is NOT visible. A beginner learns it only by hovering (= help level 1, and costs an action).
  - `NO-TEXT` = a button with only an icon.
  - `ux tap "<text>"` clicks what a user would click on. When it says "TOOLTIP ONLY", you used invisible knowledge —
    count it as hover-level help.
- If the app crashes or the harness hangs: note it (it is a finding), restart the test (state persists like a real
  restart), continue.

## 3. Who you are and what you may know (BLACK BOX)
- You are a beginner as described in your task file. You know Windows basics (click, double-click, right-click exists,
  Ctrl+C/Ctrl+V, Ctrl+F "find", Esc closes). You do NOT know Otzaria's shortcuts or hidden features.
- FORBIDDEN as a way to learn how to do something: reading `lib/`, tests, docs, git log, issues, the forum, deep links
  (`otzaria://`), or calling app code. Only UI actions through `ux`. (Code reading is allowed only to fix the harness.)
- Escalation ladder for every goal — record the level you needed:
  - **0** — visible text/icons only, first look.
  - **1** — hover for tooltips, right-click menus, opening "⋮"/"more" menus, trying things at random.
  - **2** — in-app help: the tour, settings search, help/about screens, a "?" button.
  - **3** — a common Windows convention guessed from outside the app (Ctrl+F, Ctrl+Tab, Alt+←, F1, Ctrl+P, Ctrl+W).
  - **4** — stuck. Write "נתקעתי" and what you tried. Only then you may peek in the code to learn where the feature
    is (record the file you looked at and what you learned); continue from there.
- Think aloud. Before each action write one line: what a beginner's eye notices first on this screen (big/top/
  labelled things), what he expects, and why he clicks this. A wrong click is data — do NOT optimise it away. A real
  beginner sometimes double-clicks, scrolls looking for things, and gives up.

## 4. What to record (steps.jsonl, one JSON object per step)
```
{"journey":"A","step":"A07","goal":"להוסיף את תוספות לצד רש\"י","start_state":"...",
 "expected_first":"where a beginner would look first","actions":["tap 'מפרשים'","hover #812",...],
 "n_actions":5,"n_typed_chars":0,"n_wrong_turns":2,"help_level":1,"seconds":95,
 "found_where":"…","natural_place":"no — expected X","ease":2,"clarity":3,
 "result":"done|partly|failed","observations":"…","suggestion":"…","default_that_would_help":"…",
 "shots":["A07-commentators-picker"]}
```
- `n_actions` counts every click, double-click (=2), right-click, hover-to-discover, key press and Enter; typing =
  `n_typed_chars`. `ease` 1–5 (5 = effortless). `clarity` 1–5 = would a 60-year-old who fears computers understand what
  happened on screen. Be strict and consistent.
- Take a `ux shot <X><NN>-<slug>` at every meaningful state (≈ 1–3 per step, ≤ 120 in total). Write the caption
  (what the shot shows, from the ux listing) into `shots_index.tsv`: `name<TAB>caption`.
- Copy tests: after every copy, `ux clip`, and record what the clipboard really contains (see §0 about quoting).
- Defaults: when a step is awkward, look (as a beginner, counting actions) for a setting that changes it. If found,
  change it, redo the step, and record before/after counts as `"defaults_experiment": {...}`. Restore afterwards.
- Real bugs (crashes, wrong results, broken layout in the listing, errors in `ux errors`) go to a separate
  `bugs.md` with exact steps.

## 5. The report (Hebrew)
`REPORT.md`, first line `DONE` or `FAILED: <step>`. Then:
1. סביבה: dev SHA + date, Flutter, library tag, window 1536×864, OS. (One line each.)
2. תקציר: 5–10 bullets — the most important things a beginner hits on this journey.
3. טבלת הצעדים: צעד | מטרה | פעולות | הקלדה | טעויות | רמת עזרה | נוחות | קליטות | תוצאה | צילומים.
4. פירוט לכל צעד: מה ציפיתי, מה עשיתי בפועל (רצף הפעולות), מה קרה, איפה זה היה ואיפה ציפיתי, מה היה עוזר
   (כולל ברירת מחדל מומלצת).
5. ניסויי ברירות מחדל: מה שיניתי, כמה פעולות עלה למצוא את ההגדרה, לפני/אחרי.
6. העתקה (if your task has it): טבלה — שיטה | פעולות | מה הגיע ללוח (אורך, מקור, ניקוד, אותיות ציון, שורות).
7. באגים (קצר, עם הפניה ל-bugs.md).
8. הערות על הכלי: what the harness could not do (e.g. a hover that did not show a tooltip) — so the coordinator
   knows which findings are limits of the tool and not of the app.
Write for the app's developers; plain, concrete Hebrew; numbers, not adjectives.

## 6. Output branches (orphan, built with a temporary index — never touch other branches)
```
push_dir() {  # push_dir <dir> <branch> <message>
  local dir=$1 br=$2 msg=$3 idx; idx=$(mktemp -u); export GIT_INDEX_FILE=$idx
  git read-tree --empty
  (cd "$dir" && find . -type f -printf '%P\n') | while IFS= read -r f; do
    git update-index --add --cacheinfo "100644,$(git hash-object -w "$dir/$f"),$f"; done
  local tree; tree=$(git write-tree); unset GIT_INDEX_FILE; rm -f "$idx"
  local parent; parent=$(git ls-remote origin "refs/heads/$br" | cut -f1)
  local c
  if [ -n "$parent" ]; then git fetch -q origin "$br"; c=$(git commit-tree "$tree" -p "$parent" -m "$msg")
  else c=$(git commit-tree "$tree" -m "$msg"); fi
  git push -q origin "$c:refs/heads/$br"
}
```
- `ux/report-<X>`: REPORT.md, steps.jsonl, shots_index.tsv, bugs.md, session.log (from /tmp/ux), flutter.log (last
  300 lines), env.txt, and `outs.tar.gz` (all /tmp/ux/out_*.txt).
- `ux/shots-<X>`: every screenshot converted to JPEG, 1280 px wide, quality 80
  (`convert in.png -resize 1280x -quality 80 out.jpg`, keep the name), at the root, plus shots_index.tsv.
- `ux/harness-<X>`: your working harness files (only if you changed them).
