claim offA — worker 99-U7
started: 2026-12-23T10:27:52Z
instructions: WORKER.md + notes/off23.md section offA + notes/in/offl_<N>.md
plan: check #479 #470 #454 #302 #417 #471 in Otzaria_Offline_update main; patches + VERDICT on prbody/offA-fix
wip: wip/offA (none yet)
next: clone upstream, read inputs

heartbeat: 2026-12-23T10:32:19Z
done so far:
- upstream main 3dd8c81 cloned; open PRs checked via refs/pull (480 486 487 424): none covers offA issues (#486 = #484 stale scan, related to #470 only by symptom)
- #479: FIX in launcher_app: category chip counts follow the search (countIn in PluginsModuleController); widget test in plugin_store_test.dart
- #470 #454 #302 #417: NEEDS REPORT (diagnostics fields identified); #454 message is the Otzaria app's PluginSystemBloc catch (lib/plugins/bloc/plugin_system_bloc.dart:285)
- #471: store app Otzaria/otzaria-plugin-store strings.js is Hebrew-only by decision since fde2354, in v6 AND v7 -> DECISION / question
next: run flutter test for the new test (fail on base, pass after), analyze, format-patch, write prbody/offA-fix

done: prbody/offA479-fix 3385f9aff0120e06351eed6772c213995acf9688 (only #479 patch; prbody/offA-fix by the worker of claim/fix-offA holds the group analysis)
note: my claim key should have been claim/fix-offA (WORKER 2b) - parallel duplicate run
