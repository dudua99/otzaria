#!/usr/bin/env python3
# for each 'search results' sample: books indexed, content ms, and whether a commit overlapped it
import glob, re, sys, datetime as dt
M = sys.argv[1]
def t(s): return dt.datetime.strptime(s, "%H:%M:%S.%f")
for k in ("B", "P"):
    for lf in sorted(glob.glob(f"{M}/S-{k}[0-9]*.log")):
        L = open(lf, errors="replace").read()
        acts = re.findall(r"\[action-probe\] (\S+) search results: act", L)
        res = re.findall(r"\[action-probe\] \S+ search results (cold|warm)#\d+ reaction=(\S+) content=(\S+)", L)
        books = re.findall(r"search results: indexing \S+ (\S+)/", L)
        # commits of this launch: app log whose birth is closest before the first probe line
        commits = []
        for af in glob.glob(f"{M}/app-{k}-*.log"):
            for end, secs in re.findall(r"\[\S+T(\d\d:\d\d:\d\d)Z INFO  search_engine::api::search_engine\] commit: ([\d.]+)(ms|s)", open(af, errors="replace").read()) and [] or []:
                pass
            for m in re.finditer(r"\[\S+T(\d\d:\d\d:\d\d)Z INFO  search_engine::api::search_engine\] commit: ([\d.]+)(ms|s) ", open(af, errors="replace").read()):
                d = float(m.group(2)) / (1000 if m.group(3) == "ms" else 1)
                e = dt.datetime.strptime(m.group(1), "%H:%M:%S")
                commits.append((e - dt.timedelta(seconds=d), e + dt.timedelta(seconds=1), d))
        for i, (ph, rx, ct) in enumerate(res):
            a = t(acts[i]) if i < len(acts) else None
            cms = float(ct) if ct != "null" else 45000.0
            ov = [round(c[2], 2) for c in commits if a and c[0] <= a + dt.timedelta(milliseconds=cms) and c[1] >= a]
            print(f"{lf.rsplit('/',1)[1]:10s} {ph} act={acts[i] if i < len(acts) else '?'} books={books[i] if i < len(books) else '?'} content={ct} commit_overlap={ov}")
