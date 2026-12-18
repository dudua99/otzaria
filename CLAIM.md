2026-12-18T10:18:51Z worker 00-D: claimed fix-7398c (research per notes/7398a.md ROUND C; result prbody/7398c-fix)
instructions: FIX.md + notes/7398a.md ROUND C
done so far: claimed
next: read notes, start
2026-12-18T10:22:59Z progress
wip: wip/fix-7398c ab1f5dc
instructions: FIX.md + notes/7398a.md ROUND C
done so far:
- data: v41 release DB (sha f768b8f8..., schema7, zstd dict in zstd_dict) -> extract.py -> data.json (30 tractates, Meiri+Bavli lines, links incl. link_range). sefaria.org blocked (403).
- match2.py/eval2.py: same-amud trigram evidence, earliest-quoted segment; LOO exact precision ~95% only for n>=5 shared trigrams, starts within first 5 tokens, no rival (~5% of paragraphs).
next: improve recall (prefix stripping, content bigrams), then calibrate buckets on Pesachim/BB/BM, write CSVs for Chullin pilot + other partial tractates.
2026-12-18T10:26:49Z done: prbody/7398c-fix 7e7627fa9399de22c5aa585f1ffe18f460badc83 (READY; main bucket 96.2% on Pesachim/BB/BM, 267 links, Chullin 25)
