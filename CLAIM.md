claim: 2027-01-01T06:13Z worker 00-B
instructions: FIX.md + notes/jan01.md uploads0101
wip: wip/fix-uploads0101 51c554699
done so far:
- test ae5fe9419 fails on dev (folder name lacks -uid), fix 51c554699 (pluginUserTempDir in plugin_path_safety.dart, uploads + remote cache)
running: flutter test -j 2 on 14 related test files, branch and base (dev+test), logs /tmp/tb.log /tmp/tbase.log
next: compare counts, two-user real repro (useradd alice/bob), merge-tree, prbody
heartbeat: 2027-01-01T06:21:28Z
done: prbody/uploads0101-fix ffdbeb9e3 (branch fix/plugin-uploads-private-temp @ 51c554699) 2027-01-01T06:27:07Z
