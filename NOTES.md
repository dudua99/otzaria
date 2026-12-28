zstd: ln -s /lib/x86_64-linux-gnu/libzstd.so.1 ~/zlib/libzstandard_linux_plugin.so; LD_LIBRARY_PATH=~/zlib
run: LD_LIBRARY_PATH=~/zlib PROBE_DB=~/v44/seforim.db PROBE_DIR=<dir>/library PROBE_MODE=build flutter test test/_probe/probe_8367_test.dart
run1 (v44 fresh build, Linux, no economy): books 08:18-08:24:19, merge 08:24:19-08:26:04; peak 4,142,485,815 B; final 1.92 GB, 9 files, 1 segment, no leftovers
