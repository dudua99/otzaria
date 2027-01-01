set -e
cd "$1"
cp /work/m/measure/idle_counters.dart lib/idle_counters_local.dart
python3 - <<'PY'
p='lib/main.dart'; s=open(p).read()
s=s.replace("void main(List<String> args) async {","void main(List<String> args) => runZoned(\n  () { _realMain(args); },\n  zoneSpecification: idleCounterZone(),\n);\n\nFuture<void> _realMain(List<String> args) async {",1)
s=s.replace("  _maybeScheduleDebugSecondWindow();\n\n  runApp(","  _maybeScheduleDebugSecondWindow();\n  startIdleCounterDump();\n\n  runApp(",1)
i=s.index("\nimport ")
s=s[:i]+"\nimport 'package:otzaria/idle_counters_local.dart';"+s[i:]
open(p,'w').write(s)
PY
grep -n 'idleCounterZone\|startIdleCounterDump\|idle_counters_local' lib/main.dart
