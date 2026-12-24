claim: btn-settings2
started: 2026-12-24T21:53:01Z
worker: 99-U8
instructions: notes/btn-areas.md section btn-settings2 + notes/round24.md + notes/btn.md
next: read notes, start ledgers
2026-12-24T21:56:51Z progress:
 - engine read: every write into the Hive settings box (by anyone) -> SettingsBloc ExternalSettingChanged -> readSettings + _stateFromSettings + Equatable compare: 0.58 ms/event in JIT test (readSettings alone 0.03 ms). One switch = 1 event: negligible.
 - running: dev build with a LOCAL debugPrint of every settings-box write (never committed), examples scenario normal, --idle 30 -> /tmp/w/s2res (counts writes per real action)
next: count writes per action; FILES.tsv/ACTIONS.tsv of what was read; PARTIAL verdict
2026-12-24T22:08:44Z done: prbody/btn-settings2-fix e2936360a (PARTIAL: engine read, no win; continue from lib/settings/widgets/settings_card.dart)
