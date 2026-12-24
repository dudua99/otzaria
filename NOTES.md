# size-growth WIP (99-U9)
- updater @97a89be, chain v40 fresh -> patches 40-41,41-42,42-43,43-44 applied with PatchApplier.apply (verifyToHash true, hash matches).
- after ONE patch (40-41, 14.6 MB zst): +105.8 MB vs fresh v41 (data/cmp-v41.txt). Indexes of link: leaves 8-13% empty vs 0% fresh.
- p40-41: link upserts 67,771 = 10,096 new ids + 57,675 existing ids where ONLY targetLineIndex changed (line inserts shift lineIndex). line_ref: 34,432 of 53,498 deletes come back with the same (bookId,lineIndex)... 
- cause: fresh file = indexes built by CREATE INDEX after data -> leaves 100% packed -> the first insert in a leaf splits it.
