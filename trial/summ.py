#!/usr/bin/env python3
# summary of a series dir: per kind/action/phase median [min..max] of content/reaction/ui_cpu/max_build; commits; books
import csv, glob, os, re, statistics as st, sys, collections
M = sys.argv[1]
def fmt(v):
    v = sorted(v)
    return f"{st.median(v):.0f} [{v[0]:.0f}..{v[-1]:.0f}] n={len(v)}" if v else "-"
rows = collections.defaultdict(lambda: collections.defaultdict(list))
for k in ("B", "P"):
    f = f"{M}/S-{k}.tsv"
    if not os.path.exists(f): continue
    for r in csv.DictReader(open(f), delimiter="\t"):
        if r.get("error"): 
            rows[(r["action"], r["phase"])][k + "_err"].append(1); continue
        for col in ("content_ms", "reaction_ms", "ui_cpu_ms", "max_build_ms", "lag_ms"):
            try: rows[(r["action"], r["phase"])][k + ":" + col].append(float(r[col]))
            except (ValueError, KeyError): pass
for (a, p), d in rows.items():
    print(f"## {a} / {p}")
    for col in ("content_ms", "reaction_ms", "ui_cpu_ms", "max_build_ms", "lag_ms"):
        b, q = d.get("B:" + col, []), d.get("P:" + col, [])
        delta = f"{100*(st.median(q)/st.median(b)-1):+.0f}%" if b and q and st.median(b) else ""
        print(f"  {col:13s} B {fmt(b):30s} P {fmt(q):30s} {delta}")
    if d.get("B_err") or d.get("P_err"): print("  errors B", len(d.get("B_err", [])), "P", len(d.get("P_err", [])))
# commits and indexing progress from app logs
for k in ("B", "P"):
    cm, books = [], []
    for log in sorted(glob.glob(f"{M}/S-{k}.work/run-*/app.log")):
        pass
    for lf in sorted(glob.glob(f"{M}/S-{k}[0-9]*.log")):
        pass
    print(f"{k}: see commits below")
