NOT READY
NEEDS SYMBOLS: Dart symbols of CI run ci-52081562296 (artifact otzaria-dart-symbols-x64, file otzaria-dart-symbols-windows-x64.debug, build-id f436e35de38069fdc956b7648b907371). Decode: `llvm-symbolizer --obj=otzaria-dart-symbols-windows-x64.debug 0x2d0bc4e 0x13fc0fa 0x2cf9334 0x15077c0 0x15076b4 0x1fb7b3b 0x1fb77d5 0x2cfb9ab 0x13d5dc5 0x13e57cf 0x13e569f 0x13c3b18 0x13c380b 0x13c3782 0x13bff4a 0x13bfe04 0x13bfdca 0x2d0b99e` (return address - 1). The engine side is decoded: the UI thread is inside a Dart RegExp match that runs in a microtask. Not accessibility, not GC.

| issue | proven cause | fixed in dev? | fix | still open |
|---|---|---|---|---|
| #8514 | UI isolate runs a Dart `RegExp` (irregexp bytecode interpreter, `RawMatch`) from a microtask for 33 s. Engine frames decoded with the exact PDB of native.2. | unknown: the regex and its caller are in the 18 undecoded app.so frames | none (no reproduction; no guessing) | which RegExp / which caller: needs the CI Dart symbols above |
