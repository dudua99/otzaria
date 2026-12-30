NOT READY
NO PROVEN CAUSE: no native code of ours or of our dependencies was found that writes into Dart heap memory or writes native memory after freeing it. One real difference between 0.9.98.x and dev: the only component that used the Dart C API from native threads in 0.9.98.x (otzaria_search_engine 7.0.1 = Rust tantivy + flutter_rust_bridge 2.13.0, StreamSink -> Dart_PostCObject from tokio threads) is gone in dev (otzaria_search 0.3.5, plain FFI, no Dart API). NEEDS REPORT: count reports of this family by version (any on 0.9.99+ / native.2 builds?) and, in the next minidump, the address of the MarkingStack block the bad value came from (C heap or VM reserve).

| issue | proven cause | fixed in dev? | fix | still open |
|---|---|---|---|---|
| #5982 (+#6420, +13.12 case) | heap damage seen by the concurrent marker; source not proven | unknown. dev removed FRB/Dart-API native threads; Dart 3.14.0 adds one GC-visible fix (2b627d3379b), not marker-related | none (no reproduction) | see table in BODY.md; which component, by version count and the next minidump |
| #6269 | released layer in ContainerLayer::PrerollChildren on arm64 raster thread, stock engine deb2874 | not checked | none | engine layer lifetime, not Dart heap; needs a minidump |
