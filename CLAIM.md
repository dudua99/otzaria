claim fix-hang-webview
started: 2026-12-29T16:07:26Z
worker: U10
instructions: FIX.md + notes/hang29.md section hang-webview
heartbeat: 2026-12-29T16:09:28Z
wip: wip/fix-hang-webview (not yet)
done so far:
- reporter build 463030539 (0.9.98.3) pins fork 4b3ed7333: frame pool via Create (dispatcher-bound) -> FrameArrived + CopyResource on UI thread (matches #8462 stack: coremessaging->DispatchMessage->FirePresentEvent->CopyResource)
- fork b57058908 (#6934) = CreateFreeThreaded + agile handler + SetMultithreadProtected; in app dev since abb5a3b41 (9.12, pin fece9ff3e); dev pin 7db7001ed has fork gtest CaptureBridge.DeliversChangedAndResizedPixelsOffTheOwnerThread/Warp
next: standalone WARP measurement on windows-2025 (Create vs CreateFreeThreaded, device lock held 1.5s, UI stall + handler thread); #8340: offsets not decodable without PDB of the -dirty build
wip: wip/fix-hang-webview af0f9f0f1
done: prbody/hang-webview-fix 3a0eb141c (NOT READY / ALREADY FIXED #8462 abb5a3b41; #8340 undecodable)
