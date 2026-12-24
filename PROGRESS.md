# size-vectors4 WIP (99-U8, 24.12)
Setup in /tmp/w (recreate): release vectors-daas-p256-keyed-v44-20261218123905 base parts + keys.olk; model-daas-p256-e4l8-v2 (model.onnx, tokenizer.json, model.json);
seforim-schema7.db v44 parts; SeforimSemanticSearch @53fe822 `cargo build --release -p build-plan`; build-plan --seforim-db db/seforim.db --library-version 44 --model model/model.json --out plan --keys plan/keys.olk (keys.olk identical to release).
pip: faiss-cpu==1.16.1, tokenizers<0.23 (1.0 lacks no_padding), onnxruntime, numpy.
Steps: scripts/mkq.py (3000 queries) -> emb.py queries 128 "[QUERY] " -> pick.py/extract.py (30 most-probed lists, 95,810 windows) -> emb.py universe 512 "[PASSAGE] " (~80 min, 4 procs) -> train.jsonl = every 2400th line of embed.jsonl (5,044) -> ev.py bound | encB | mixed | rabitq | recall '<json specs>' | speed.
FINDING: CPU re-embedding != base codes (median cos 0.755 with the base's decoded SQ8 of the same key).
