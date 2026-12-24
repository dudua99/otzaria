#!/usr/bin/env python3
"""Summarises action-probe TSV files (tool/perf_probe/run_action_probe.sh).

    compare_action_probe.py out.tsv                  # median [min..max] per action
    compare_action_probe.py before.tsv after.tsv     # before/after, delta and noise

Rows are grouped by (cpu, action, phase); phase is cold (first time in the
process), warm (later repetitions) or builds (the rebuild-counting repetition,
whose times are not used). Noise of a metric = the larger spread (max - min) of
the two sides. A delta inside the noise is printed in parentheses.
"""
import csv
import statistics
import sys

TIME_METRICS = ["reaction_ms", "content_ms", "quiet_ms", "ui_block_ms", "cpu_ms"]
COUNT_METRICS = ["frames", "frames_over16", "frames_over50", "read_kb", "syscr", "rss_mb"]


def load(path):
    groups = {}
    with open(path, newline="", encoding="utf-8") as stream:
        for row in csv.DictReader(stream, delimiter="\t"):
            if row.get("cpu") == "cpu":  # header repeated by appends
                continue
            key = (row["cpu"], row["action"], row["phase"])
            groups.setdefault(key, []).append(row)
    return groups


def values(rows, metric):
    out = []
    for row in rows:
        try:
            out.append(float(row[metric]))
        except (KeyError, TypeError, ValueError):
            pass
    return out


def stat(rows, metric):
    v = values(rows, metric)
    if not v:
        return None
    return statistics.median(v), min(v), max(v), len(v)


def fmt(s):
    if s is None:
        return "-"
    med, lo, hi, n = s
    return f"{med:.0f} [{lo:.0f}..{hi:.0f}]"


def errors(rows):
    return sorted({row["error"] for row in rows if row.get("error")})


def builds(groups, cpu, action):
    rows = groups.get((cpu, action, "builds"), [])
    v = values(rows, "rebuilds")
    return f"{statistics.median(v):.0f}" if v else "-"


def summary(groups):
    metrics = TIME_METRICS + COUNT_METRICS
    print("| cpu | action | phase | n | " + " | ".join(metrics) + " | rebuilds | errors |")
    print("|" + "---|" * (len(metrics) + 6))
    for (cpu, action, phase), rows in groups.items():
        if phase == "builds":
            continue
        cells = [fmt(stat(rows, m)) for m in metrics]
        print(f"| {cpu} | {action} | {phase} | {len(rows)} | " + " | ".join(cells)
              + f" | {builds(groups, cpu, action)} | {'; '.join(errors(rows)) or ''} |")


def compare(before, after):
    metrics = TIME_METRICS + COUNT_METRICS
    print("| cpu | action | phase | metric | before | after | delta | noise |")
    print("|---|---|---|---|---|---|---|---|")
    for key in sorted(set(before) | set(after)):
        cpu, action, phase = key
        if phase == "builds":
            continue
        for metric in metrics:
            b = stat(before.get(key, []), metric)
            a = stat(after.get(key, []), metric)
            if b is None or a is None:
                continue
            delta = a[0] - b[0]
            noise = max(b[2] - b[1], a[2] - a[1])
            shown = f"{delta:+.0f}" if abs(delta) > noise else f"({delta:+.0f})"
            print(f"| {cpu} | {action} | {phase} | {metric} | {b[0]:.0f} | {a[0]:.0f} | {shown} | {noise:.0f} |")
        rb, ra = builds(before, cpu, action), builds(after, cpu, action)
        if rb != "-" or ra != "-":
            print(f"| {cpu} | {action} | {phase} | rebuilds | {rb} | {ra} | | |")


def main(argv):
    if len(argv) == 2:
        summary(load(argv[1]))
    elif len(argv) == 3:
        compare(load(argv[1]), load(argv[2]))
    else:
        print(__doc__)
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
