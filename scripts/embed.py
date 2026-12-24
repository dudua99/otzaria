"""Embed texts (one per line of a JSON-lines file, field 'text') with the Daas-P256 ONNX graph.
usage: embed.py model_dir in.jsonl out.f32 max_tokens prefix [threads]  (prefix "[PASSAGE] " or "[QUERY] ")"""
import json, sys, numpy as np, onnxruntime as ort
from tokenizers import Tokenizer
mdir, src, out, maxt = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
prefix = sys.argv[5]
threads = int(sys.argv[6]) if len(sys.argv) > 6 else 4
tok = Tokenizer.from_file(f"{mdir}/tokenizer.json")
tok.no_padding(); tok.enable_truncation(max_length=maxt)  # the engine: with_padding(None), truncation to max_tokens
so = ort.SessionOptions(); so.intra_op_num_threads = threads
sess = ort.InferenceSession(f"{mdir}/model.onnx", so)
texts = [prefix + json.loads(l)["embedding_text"] for l in open(src, encoding="utf-8")]
enc = tok.encode_batch(texts, add_special_tokens=True)
order = sorted(range(len(enc)), key=lambda i: len(enc[i].ids))
res = np.zeros((len(texts), 256), np.float32)
B = 64; done = 0
for s in range(0, len(order), B):
    idx = order[s:s + B]; L = max(len(enc[i].ids) for i in idx)
    ids = np.zeros((len(idx), L), np.int64); am = np.zeros_like(ids)
    for r, i in enumerate(idx):
        n = len(enc[i].ids); ids[r, :n] = enc[i].ids; am[r, :n] = 1
    v = sess.run(None, {"input_ids": ids, "attention_mask": am})[0]
    v /= np.linalg.norm(v, axis=1, keepdims=True)
    res[idx] = v; done += len(idx)
    if (s // B) % 200 == 0: print(done, len(texts), L, flush=True)
res.tofile(out)
