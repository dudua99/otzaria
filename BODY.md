# offB — old files that stay on the drive (Otzaria_Offline_update #443 #444 #421 #427 #436 #445)

No code change is proposed: the plugin part is already fixed on main after v0.30.0, the smart-search part is fixed in Otzaria itself, and the rest is policy. Details and evidence: VERDICT.md. Ready-to-post replies: REPLY-<N>.md.

## #436 — options (only if the maintainers want more than the Otzaria fix)
Facts: the tool installs vectors through the engine (`SemanticSearchAssets.install` → native engine install); the engine keeps `CURRENT` + `PREVIOUS` (two full sets, ~2 GB each) until `retire_previous_semantic_generation` is called. Otzaria dev calls it after its session opened the live generation without fallback (bae402b4e).
- A (recommended): no tool change. The retirement happens at the moment the engine documentation names (after a successful open in Otzaria), and the fallback stays until Otzaria proved it can read the new set — on an offline machine there is no way to download it again.
- B: the tool retires right after its own install + verify. Frees the space at once also for Otzaria versions without bae402b4e, but removes the fallback before the Otzaria on that machine (possibly an older engine) opened the set.
- C: B only when the Otzaria on the machine is known to lack bae402b4e (needs a capability flag in `otzaria_capabilities.json`; more code for a temporary state).

## #427 / #421 — policy numbers
- Plugins: main keeps the build each drive Otzaria version needs, plus a replaced build for 7 days, plus a build that only an older Otzaria can use for 60 days after it was last chosen.
- Library: the last 10 releases, one step patch each (no jump patches since #386), plus one full DB of the newest version.
Recommendation: keep these rules; release main (the reporters are on v0.30.0, which keeps every replaced plugin build for 60 days).

## #445 — options
- A (recommended): no. Otzaria refuses installing an older build over a newer one (plugin_installer_service.dart:142), and a history on the drive is what #443/#444/#421 ask to remove.
- B: show older builds only for plugins that are not installed — needs the history kept on the drive (against #421) and new UI.
