"""The whole smart-search action in one process: embed the query (ORT, 1 thread) + IVF search (today's mmap lists, or compressed lists).
python3 -I action.py libsv3.so model_dir queries.jsonl base.ivf.faiss X.cvl N THREADS SLEEP_MS"""
import ctypes, json, sys, time, numpy as np, onnxruntime as ort
from tokenizers import Tokenizer
lib, mdir, src, base, cvl, N, T, sl = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5], int(sys.argv[6]), int(sys.argv[7]), int(sys.argv[8])
import os; COLD = os.environ.get("COLD") == "1"
L = ctypes.CDLL(lib); L.sv3_open(base.encode(), cvl.encode(), T)
tok = Tokenizer.from_file(f"{mdir}/tokenizer.json"); tok.no_padding(); tok.enable_truncation(max_length=128)
so = ort.SessionOptions(); so.intra_op_num_threads = 1; so.inter_op_num_threads = 1
s = ort.InferenceSession(f"{mdir}/model.onnx", so)
texts = ["[QUERY] " + json.loads(l)["embedding_text"] for l in open(src, encoding="utf-8")][:N]
k = 320; D = np.zeros(k, np.float32); I = np.zeros(k, np.int64)
def act(t, which):
    a = time.perf_counter(); e = tok.encode(t)
    v = s.run(None, {"input_ids": np.array([e.ids], np.int64), "attention_mask": np.ones((1, len(e.ids)), np.int64)})[0][0]
    v = np.ascontiguousarray(v / np.linalg.norm(v), np.float32); b = time.perf_counter()
    if COLD: L.sv3_prefetch(which, v.ctypes.data_as(ctypes.c_void_p))
    L.sv3_search(which, v.ctypes.data_as(ctypes.c_void_p), k, D.ctypes.data_as(ctypes.c_void_p), I.ctypes.data_as(ctypes.c_void_p))
    c = time.perf_counter(); return (c - a) * 1e3, (c - b) * 1e3
if COLD: L.sv3_drop(base.encode(), cvl.encode())
for t in texts[:20]: act(t, 0); act(t, 1)   # warm: model + lists
res = {0: [], 1: []}
for t in texts:
    for w in (0, 1):
        if COLD: L.sv3_drop(base.encode(), cvl.encode())
        time.sleep(sl / 1000); res[w].append(act(t, w))
out = {}
for w, name in ((0, "today"), (1, "new")):
    a = np.array(res[w]); out[name] = {"action_ms_p50": round(float(np.median(a[:, 0])), 1), "action_ms_mean": round(float(a[:, 0].mean()), 1), "search_part_ms_p50": round(float(np.median(a[:, 1])), 1)}
out["added_ms_p50"] = round(out["new"]["action_ms_p50"] - out["today"]["action_ms_p50"], 1)
out["added_pct_mean"] = round(100 * (out["new"]["action_ms_mean"] / out["today"]["action_ms_mean"] - 1), 1)
print(json.dumps({"n": N, "threads": T, "cold": COLD, **out}))
