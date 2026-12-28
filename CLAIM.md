claim fix-8372
started: 2026-12-28T08:05:06Z
worker: 00-W5
what: fix #8372 per FIX.md + notes/new28.md section 8372

heartbeat: 2026-12-28T08:16:35Z
wip: wip/fix-8372 fb1b9a428
instructions: FIX.md + notes/new28.md section 8372
done so far:
- failing tests 63ac0dbcd (test/navigation/hebrew_title_in_ltr_chrome_test.dart + custom_title_bar_test '#8372'), fail on dev
- fix fb1b9a428: context.contentText (FSI isolate, settings_text.dart) on tab titles/tooltips/workspace name/context menu/drag placeholder
- root cause 1060b0572 (ChromeDirectionality)
next: run test/navigation test/settings branch vs base, ui_lint, merge-tree, real shots, prbody

heartbeat: 2026-12-28T08:20:25Z
wip: wip/fix-8372 4db91e82a
next: full suites running (/home/user/w/run.sh: flutter test -j 2 on test/navigation test/settings test/tabs test/core/windowing test/design_system/responsive test/workspaces + every test file with SettingsLanguage.english), branch vs base; then real shots (English UI), prbody

heartbeat: 2026-12-28T08:26:13Z
next: real shots (English UI) building in /home/user/shotwt (BEFORE=upstream/dev 68c5cad04), harness integration_test/shots_8372_test.dart (local only); tests branch vs base running

done: prbody/8372-fix 5d4c500 (branch fix/hebrew-title-direction-8372 @ 77f8a77fc, shots qa-shots/8372-real @ 4f197ed60, prbody/8372-shots)
