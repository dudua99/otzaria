# regex8514 wip
- extract.py: all literal RegExp( in lib/ + packages/ (867) + dynamic (8) -> regs.json / dyn.json
- redos.py: regexploit static check (only cubic hits: error_log ^===\s+(.*?)\s+(\S+)\s+===\s*$, both run in Isolate.run per hang8514)
- fuzz.dart: empirical growth n=1.5k vs 6k pumped inputs, `dart run fuzz.dart regs.json`
