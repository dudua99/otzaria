# size-vectors3 WIP (99-U10)
- base downloaded by exact name, decompressed: sha256 ceb76334…a8b = manifest (scripts/unz.py)
- tools: zstd (facebook/zstd libzstd.a), htscodecs (rans4x16/rans32x16), FiniteStateEntropy (huf/fse), FAISS prefix faiss-v1.16.1-4bef910a86e6 x86_64 (the engine's exact build) for a C++ InvertedLists prototype
- model-daas-p256-e4l8-v2 model.onnx/tokenizer.json downloaded (for query embedding time)
## numbers so far (24.12 ~15:10Z)
- huf B=256 full file: codes 2,961,221,120 -> 2,444,970,418 (-17.4%); CVL file with raw ids 2,539,000,438 (+ IVF header 4.2 MB) vs 3,057,988,584 today
- search warm, 1 thread, 200 queries, k=320 nprobe=64: today p50 7.42 ms; huf256 serial decode p50 67.3 ms (after buffer pool + SSE transpose; 95 ms before). ids+scores identical 200/200
- query embedding (model.onnx MatMulNBits, ORT 1.29, 1 thread, 16 tokens p50): 299 ms p50
