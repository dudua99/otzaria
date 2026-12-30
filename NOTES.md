# crash8463 harness
Engine sources: git archive of flutter/flutter tag 3.47.7 and palmoni5/flutter 6d5933c (native.2 sourceCommit), paths listed in build.sh.
One harness-only edit in both copies: gfx/native_widget_types.h gets Linux typedefs NativeView/NativeWindow (void*).
buildr.sh <srcroot> <out> <test.cc>  (g++ ASan, -DNDEBUG like release)
t1.cc: rejected update (child never sent) -> stale delegate -> GetName (stock: ASan UAF at ax_platform_node_delegate_base.cc:269; native.2: dropped)
tf.cc <seed> <rounds> [call]: random trees/updates; native.2: 0 stale / 12300 commits x5 seeds; stock 6680; native.2 minus patch 100: 8280.
