# wip/fix-size-vectors
scripts/embed.py — embeds plan windows ([PASSAGE] ) / queries ([QUERY] ) with model-daas-p256-e4l8-v2 (ONNX)
scripts/measure_vectors.py — part A lossless download transforms, part B lossy candidates; pilot or full-file mode
queries.jsonl — 550 queries (300 quotations from sampled windows, 250 headings from tocText), seed 20261224
Pilot: build-plan (SeforimSemanticSearch 53fe822) on seforim.db v44 -> embed.jsonl (12,104,852 windows); awk 'NR%300==11' -> 40,350 windows
