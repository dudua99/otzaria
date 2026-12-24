# size-vectors3 WIP (99-U10)
- base downloaded by exact name, decompressed: sha256 ceb76334…a8b = manifest (scripts/unz.py)
- tools: zstd (facebook/zstd libzstd.a), htscodecs (rans4x16/rans32x16), FiniteStateEntropy (huf/fse), FAISS prefix faiss-v1.16.1-4bef910a86e6 x86_64 (the engine's exact build) for a C++ InvertedLists prototype
- model-daas-p256-e4l8-v2 model.onnx/tokenizer.json downloaded (for query embedding time)
## numbers so far (24.12 ~15:10Z)
- huf B=256 full file: codes 2,961,221,120 -> 2,444,970,418 (-17.4%); CVL file with raw ids 2,539,000,438 (+ IVF header 4.2 MB) vs 3,057,988,584 today
- search warm, 1 thread, 200 queries, k=320 nprobe=64: today p50 7.42 ms; huf256 serial decode p50 67.3 ms (after buffer pool + SSE transpose; 95 ms before). ids+scores identical 200/200
- query embedding (model.onnx MatMulNBits, ORT 1.29, 1 thread, 16 tokens p50): 299 ms p50
## 15:35Z
- codec matrix (results/m_B*.json, sample 1/8 lists): order-0 coders plateau at 0.822-0.836 of the codes; entropy bound per (list,dim) 0.811, mixed 0.819; pcodec 0.8246. rANS 32x16 (AVX2) fastest ~1.5 GB/s decode.
- full file CVLs: r32x16o0 B256 codes 2,441,994,640; B64 2,475,774,619; huf B256 2,444,970,418; zstd1 B512 2,445,955,079. All 4096 lists byte-identical after decode (decodeall).
- warm search 500 q (results/warm.log): today ~6 ms; r32 B256 41 ms 1 core, 17 ms 4 cores. ids+scores identical 500/500.
- cold (truly cold: every mapping of the file dropped + fadvise, engine-like MADV_WILLNEED on probed lists): today 100 ms, new 82 ms 1 core / 46 ms 4 cores; 100 MB/s disk (blkio): today 495 ms (52 MB read), new 402 ms (43 MB).
- whole action (embed+search, one process): normal 1 core 221.5 -> 260.1 ms (+38.6, +16%); weak 508.8 -> 606.7 (+97.9, +18%).
- ids: raw 92.5 MB; 24-bit ordinals 34.7 MB; delta varint per list 17.0 MB; ordinal->key for every probed slot 12.5 ms/query, for final 320 only 0.021 ms.
