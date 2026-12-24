p='/tmp/w/a2/integration_test/support/action_probe.dart'
s=open(p).read()
old="""  sample.frames = after0.length;
"""
new="""  sample.frames = after0.length;
  probeLog(
    '${action.name}: frame builds us '
    '${after0.map((f) => f.buildDuration.inMicroseconds).join(',')} '
    'sum=${after0.fold<int>(0, (s, f) => s + f.buildDuration.inMicroseconds)}',
  );
"""
assert s.count(old)==1
s=s.replace(old,new)
open(p,'w').write(s)
