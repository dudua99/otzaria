"""time to embed one query, one thread, as the engine does (no padding, <=128 tokens, [QUERY] prefix). python3 -I embedtime.py model_dir queries.jsonl N"""
import json, sys, time, numpy as np, onnxruntime as ort
from tokenizers import Tokenizer
mdir, src, N = sys.argv[1], sys.argv[2], int(sys.argv[3])
tok = Tokenizer.from_file(f"{mdir}/tokenizer.json"); tok.no_padding(); tok.enable_truncation(max_length=128)
so = ort.SessionOptions(); so.intra_op_num_threads = 1; so.inter_op_num_threads = 1
s = ort.InferenceSession(f"{mdir}/model.onnx", so)
texts = ["[QUERY] " + json.loads(l)["embedding_text"] for l in open(src, encoding="utf-8")][:N]
for t in texts[:5]:
    e = tok.encode(t); s.run(None, {"input_ids": np.array([e.ids], np.int64), "attention_mask": np.ones((1, len(e.ids)), np.int64)})
ts = []; lens = []
for t in texts:
    a = time.perf_counter(); e = tok.encode(t)
    s.run(None, {"input_ids": np.array([e.ids], np.int64), "attention_mask": np.ones((1, len(e.ids)), np.int64)})
    ts.append((time.perf_counter() - a) * 1e3); lens.append(len(e.ids))
ts = np.array(ts); print(json.dumps({"n": len(ts), "tokens_p50": float(np.median(lens)), "embed_ms_p50": round(float(np.median(ts)), 2), "embed_ms_p95": round(float(np.percentile(ts, 95)), 2), "embed_ms_mean": round(float(ts.mean()), 2)}))
