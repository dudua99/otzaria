# p24-leaks — objects in lib/ that are never disposed (memory that grows while the app is open)

Read notes/round24.md first. This was never checked systematically: the repo has no `leak_tracker` use in test/.

**What the user feels:** the app stays open for days with many tabs; every opened and closed book/dialog that leaves a controller, focus node, stream subscription, timer, notifier or bloc behind adds memory and work.

1. In a local, uncommitted `flutter_test_config.dart` change, turn on `LeakTesting.enable()` (package `leak_tracker_flutter_testing`, already comes with flutter_test) for `notDisposed` (and `notGCed` where it works) and run test/ directory by directory (`-j 4`). Collect: class, creation stack (`LeakTesting.settings.withCreationStackTrace()`), first frame inside `package:otzaria/`.
2. Separate the reports: (a) created by the test itself → ignore (tests-only PRs are not wanted now); (b) created in lib/ by an object that lives as long as the app (singletons) → ignore; (c) created in lib/ by a widget/state/bloc/dialog that goes away → a real leak.
3. leak_tracker sees only ChangeNotifier-like Flutter objects. For the rest search by hand: `StreamSubscription`, `Timer.periodic`, `StreamController`, `addListener` without `removeListener`, `Bloc`/`Cubit` created without `close()`, `ValueNotifier` fields in State classes, `ReceivePort`, isolates, `AnimationController`.
4. For each real leak: prove it with a count in the real action (open + close the book / dialog / tab 20 times → number of live listeners, subscriptions or objects before and after) and say what it holds (a FocusNode is bytes; a bloc with the text of a book is megabytes). Rank by what is held.
5. Fix the real ones (dispose at the right owner; no wrapper classes). One branch, 2 commits per independent group (a count test that fails on dev, then the fix). Small fixes of the same kind may share one test file.

Out of scope: PDF engine, plugin bridge, files in notes/perf-avoid-files.md (list the leaks found there in VERDICT.md, do not fix). Result prbody/p24-leaks-fix with the full table, also of what was rejected.
