"""Parallel f32 embedding (same recipe as size-vectors-fix scripts/embed.py: no padding, truncation, L2-normalised).
usage: emb.py model_dir in.jsonl out.f32 max_tokens prefix nproc"""
import json, sys, os, numpy as np, multiprocessing as mp
mdir, src, out, maxt, prefix, P = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4]), sys.argv[5], int(sys.argv[6])
def work(k):
    import onnxruntime as ort
    from tokenizers import Tokenizer
    tok = Tokenizer.from_file(f"{mdir}/tokenizer.json"); tok.no_padding(); tok.enable_truncation(max_length=maxt)
    so = ort.SessionOptions(); so.intra_op_num_threads = 1; so.inter_op_num_threads = 1
    sess = ort.InferenceSession(f"{mdir}/model.onnx", so)
    lines = [l for i, l in enumerate(open(src, encoding="utf-8")) if i % P == k]
    texts = [prefix + json.loads(l)["embedding_text"] for l in lines]
    enc = tok.encode_batch(texts, add_special_tokens=True)
    order = sorted(range(len(enc)), key=lambda i: len(enc[i].ids))
    res = np.zeros((len(texts), 256), np.float32); B = 32
    for s in range(0, len(order), B):
        idx = order[s:s + B]; L = max(len(enc[i].ids) for i in idx)
        ids = np.zeros((len(idx), L), np.int64); am = np.zeros_like(ids)
        for r, i in enumerate(idx):
            n = len(enc[i].ids); ids[r, :n] = enc[i].ids; am[r, :n] = 1
        v = sess.run(None, {"input_ids": ids, "attention_mask": am})[0]
        res[idx] = v / np.linalg.norm(v, axis=1, keepdims=True)
        if k == 0 and (s // B) % 100 == 0: print(s, len(order), flush=True)
    res.tofile(f"{out}.{k}")
    return len(texts)
if __name__ == "__main__":
    with mp.Pool(P) as p: ns = p.map(work, range(P))
    n = sum(ns); res = np.zeros((n, 256), np.float32)
    for k in range(P):
        part = np.fromfile(f"{out}.{k}", np.float32).reshape(-1, 256); res[k::P] = part; os.remove(f"{out}.{k}")
    res.tofile(out); print("done", n)
