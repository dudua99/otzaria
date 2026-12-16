claim qa-6988g
worker 00-A, started 16:58Z, heartbeat 2026-12-16T17:36:46Z
instructions: QA.md + notes/6988g.md
wip: QA commit a1e259092 pushed on fix/plugin-runtime-permission-prompt-6988
done so far:
- repro tests: branch 34/34 (incl. new iframe test); on 3d4403c32 they fail to compile (new API)
- finding fixed: handler rejects !data.isMainFrame (iframes get bridge on Windows)
- analyze clean
next: branch suite done 5000/17/1 (root-only plugin_bridge_adapter_test); dev suite running (log /home/user/base.log); then prbody/6988g-qa
