#!/bin/bash
# usage: runtests.sh <worktree> <out>
export PATH=/root/flutter/bin:$PATH
cd $1
files=$(grep -v hidden_tab_settings /root/related.txt | while read f; do [ -f "$f" ] && echo $f; done)
[ -f test/text_book/view/text_book_hidden_tab_settings_test.dart ] && files="$files test/text_book/view/text_book_hidden_tab_settings_test.dart"
flutter test -j 3 --reporter expanded $files > $2 2>&1
echo "rc $?" >> $2
