DONE
#8167 real-app captures. Linux (Ubuntu 24.04 container), Flutter 3.50.1, profile build of the real app on Xvfb 1280x800, openbox, Hebrew UI (LANG=he_IL.UTF-8), library v44 (v44-20261218123905), DPR 1.
BEFORE = upstream/dev 6e64afe725. AFTER = the same + 265bc3dadd + 6686b87a8a cherry-picked (local f80e72dc3c, 26dda2205e).
Driver: shots8167_test.dart (action-probe engine of perf/action-probe-btn, local only): offline mode on, consent granted, SemanticSearchRepository.enableAndDownload() (= the "הורד" button), Settings → מערכת, scroll to "נתוני חיפוש חכם".
State proof: shots-before.log / shots-after.log (availability failed/offline, the tile texts, Hebrew nav, no indexing toast).
