# 8367b probe
DB: YairDaniel11/Otzarya-Unofficial-Books release db-v58, otzarya-unofficial-books-58.db.zst (sha256 of db 77365fec..., 3,378 books, 6,567,884 lines, 1,648,832,512 B)
dump: python3 -I dump.py ub58.db texts  -> 3,378 txt, 3,475,691,261 B text
needs: apt libgtk-3-dev pkg-config (super_native_extensions hook); ln -s /lib/x86_64-linux-gnu/libzstd.so.1 ~/zlib/libzstandard_linux_plugin.so
run: copy probe to test/_probe/; LD_LIBRARY_PATH=~/zlib PROBE_TEXTS=~/ubdb/texts PROBE_OPTIMIZE=0|1 PROBE_ECONOMY=0|1 PROBE_CHANGE=20 flutter test test/_probe/probe_8367b_test.dart -r expanded
