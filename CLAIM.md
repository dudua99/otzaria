claim: fix-speed60
time: 2027-01-01T06:24:29Z
worker: 00-B
instructions: notes/jan01.md sections speed58/59/60 + speed43-45 rules; older TABLE.tsv (speed52, speed53, perf29, perf30)
plan: plugins at start and while reading; counting test failing on dev, remove real work only; branch perf/plugins-0101
done so far:
- read load-plugins LOADS.tsv (27.12) and current dev code: reader location tracker, calendar plugin read per book switch, startup contributions KV writes, per-line section sync (sha256 x2 + stripHtml x2)
next: micro-measure per-line section sync cost on long lines; decide SCOUT DONE or fix
heartbeat: 2027-01-01T06:26:30Z
aot probe: tool script = sha256.convert(utf8.encode(line)) x2 over 2000 synthetic Hebrew lines of 200/1000/5000 chars, dart compile exe
done: prbody/speed60-fix d56954d (SCOUT DONE, no change) 2027-01-01T06:29:03Z
