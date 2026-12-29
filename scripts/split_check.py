#!/usr/bin/env python3
"""Proof that a file split only moved code. Usage: split_check.py <base> <head> [path-prefix ...]
Compares the changed .dart files of base..head (run inside the repo):
 MISSING  a code line of base that is gone in head (or appears fewer times)
 ADDED    a code line of head that base did not have (imports/part/extension headers are listed apart)
 RUNS     per new file: into how many separate blocks its lines fall in the old files (order inside a block is kept)
 NAMES    top-level declarations that disappeared, appeared or were duplicated
Exit 1 when a line or a name is missing. Every ADDED line must be explained in the VERDICT."""
import collections, re, subprocess, sys

def git(*a):
    return subprocess.run(["git", *a], capture_output=True, check=True).stdout.decode("utf-8")

base, head, pre = sys.argv[1], sys.argv[2], sys.argv[3:] or ["lib", "test"]
base = git("merge-base", base, head).strip()
old, new = {}, {}
for line in git("diff", "--no-renames", "--name-status", base, head, "--", *pre).splitlines():
    st, path = line.split("\t")
    if not path.endswith(".dart"):
        continue
    if st != "A":
        old[path] = git("show", f"{base}:{path}").splitlines()
    if st != "D":
        new[path] = git("show", f"{head}:{path}").splitlines()

GLUE = re.compile(r"^(import|export|part|library)\b|^(show|hide)\b|^extension \w+ on ")
norm = lambda l: l.strip()
code = lambda l: bool(l) and l not in "{}();],[" and not l.startswith("//")
def count(files):
    return collections.Counter(n for ls in files.values() for n in map(norm, ls) if n)
co, cn = count(old), count(new)
missing = [(l, k - cn[l]) for l, k in co.items() if cn[l] < k]
added = [(l, k - co[l]) for l, k in cn.items() if co[l] < k]
def show(title, rows):
    print(f"\n{title}: {sum(k for _, k in rows)}")
    for l, k in rows[:200]:
        print(f"  x{k} {l[:160]}")
miss_code = [r for r in missing if code(r[0]) and not GLUE.search(r[0])]
show("MISSING code", miss_code)
show("MISSING imports/comments/brackets", [r for r in missing if r not in miss_code])
show("ADDED code", [r for r in added if code(r[0]) and not GLUE.search(r[0])])
show("ADDED imports/parts/extensions/comments/brackets", [r for r in added if not code(r[0]) or GLUE.search(r[0])])

print("\nRUNS")
where = collections.defaultdict(list)
for p, ls in old.items():
    seq = [n for n in map(norm, ls) if n]
    old[p] = seq
    for i, n in enumerate(seq):
        where[n].append((p, i))
for p in sorted(set(new) - set(old)):
    seq = [n for n in map(norm, new[p]) if n and not GLUE.search(n)]
    runs, i = 0, 0
    while i < len(seq):
        best = 0
        for q, j in where.get(seq[i], ())[:400]:
            k = 0
            while i + k < len(seq) and j + k < len(old[q]) and seq[i + k] == old[q][j + k]:
                k += 1
            best = max(best, k)
        runs += 1
        i += max(best, 1)
    print(f"  {p}: {len(new[p])} lines, {runs} blocks")

DECL = re.compile(r"^(?:(?:abstract|sealed|final|base|interface|mixin)\s+)*(?:class|enum|mixin|typedef|extension type)\s+(\w+)|^(?:external\s+)?(?:[\w<>?,.\[\] ]+\s)?(\w+)\s*(?:<[^>]*>)?\([^;]*$|^(?:late\s+)?(?:final|const|var)\s+(?:[\w<>?,. ]+\s)?(\w+)\s*=")
def names(getter, paths):
    c = collections.Counter()
    for p in paths:
        for l in getter(p):
            if l[:1] in " /}@)" or not l or GLUE.search(l):
                continue
            m = DECL.match(l)
            if m:
                c[next(g for g in m.groups() if g)] += 1
    return c
no = names(lambda p: git("show", f"{base}:{p}").splitlines(), old)
nn = names(lambda p: new[p], new)
gone = sorted((no - nn).elements()); more = sorted((nn - no).elements())
print(f"\nNAMES top-level: {sum(no.values())} -> {sum(nn.values())}\n  gone: {gone}\n  new: {more}")
print("\nSIZES")
for p in sorted(set(old) | set(new)):
    print(f"  {p}: {len(git('show', f'{base}:{p}').splitlines()) if p in old else 0} -> {len(new.get(p, []))}")
ok = not miss_code and not gone
print("\nRESULT:", "OK, nothing lost" if ok else "CHECK: something is missing")
sys.exit(0 if ok else 1)
