QA probe speed52: copy to test/tabs/bloc/. On dev, replace refFromDbLine( in _resolveTextTabLocationTitle by TextBookTab.locationTitleResolver( (local only) so both sides use the same hook.
Results: same decisions dev vs branch; reads same=false dev [10,25,25] branch [10,25]; slow dev [11,11] branch [11].
