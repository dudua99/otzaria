#!/bin/bash
# wait for the first branch run, then dev, branch2, dev2 (swap the 9 files that differ)
wt=/home/user/wt-br
FILES="lib/core/focus_repository.dart lib/library/view/library_browser.dart lib/widgets/misc/first_tap_now.dart test/core/focus_repository_dialog_keeps_focus_test.dart test/core/focus_repository_per_window_test.dart test/library/view/library_multi_select_open_test.dart test/library/view/library_search_result_links_test.dart test/text_book/view/text_book_screen_actions_test.dart test/widgets/misc/first_tap_now_test.dart"
while pgrep -f "run.sh /home/user/wt-br br-weak " >/dev/null; do sleep 10; done
side(){ cd $wt; for f in $FILES; do if git cat-file -e $1:$f 2>/dev/null; then git show $1:$f > $f; else rm -f $f; fi; done; }
side cd5783445; /tmp/w/xdo/run.sh $wt dev-weak weak 100
side 631751877; /tmp/w/xdo/run.sh $wt br-weak2 weak 100
side cd5783445; /tmp/w/xdo/run.sh $wt dev-weak2 weak 100
side 631751877; echo CHAIN DONE > /tmp/w/xdo/chain.done
