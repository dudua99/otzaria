claim: 2026-12-30T07:55:12Z worker 99-U8
task: crash8463 per notes/pal30.md section crash8463
instructions: WORKER.md + FIX.md + notes/new29d.md crash8463
heartbeat: 2026-12-30T07:57:45Z
done so far:
- engine source: palmoni5/flutter 6d5933c (native.2 sourceCommit) vs flutter/flutter tag 3.47.7 (stock)
- finding: crash frame = FlutterPlatformNodeDelegate::GetData() on freed AXNode (ax_node_ dangling). Stock CommitUpdates leaves delegates of nodes destroyed by a REJECTED AXTree update (no OnNodeDeleted) -> COM get_accName passes COM_OBJECT_VALIDATE (delegate_ alive) -> GetName reads freed node. Patch 100 (flutter#198221, RemoveDelegatesOfDestroyedNodes) erases them -> delegate dtor -> AXPlatformNodeWin::Destroy -> delegate_=nullptr -> E_FAIL.
next: standalone Linux build of ax + accessibility_bridge (stock and patched) with ASan, test: rejected update then stale delegate->GetName()
heartbeat: 2026-12-30T08:13:12Z
wip: wip/fix-crash8463 (harness + NOTES.md)
- PROVEN: stock 3.47.7 ASan heap-use-after-free at ax_platform_node_delegate_base.cc:269 (GetName) on stale delegate after rejected update; native.2 0 stale (fuzz 5x12300 commits); native.2 minus patch 100 -> 8280 stale. Covered by patch 100.
next: symbolize hang sample 3 with 3.47.7 pdb (does patch 110 cover it?), then write prbody/crash8463-fix
done: prbody/crash8463-fix 006db167e 2026-12-30T08:15:09Z
