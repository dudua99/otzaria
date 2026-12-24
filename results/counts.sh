#!/bin/bash
# prints action total SmartTextWidget ReaderItemBox from a count run's app.log
for f in "$@"; do grep -a ": built " $f | while read -r l; do
 a=$(echo "$l" | sed -E 's/.*\] [0-9:.]+ (.+): built ([0-9]+):.*/\1/'); t=$(echo "$l" | sed -E 's/.*: built ([0-9]+):.*/\1/')
 s=$(echo "$l" | grep -oE '(^|, )SmartTextWidget=[0-9]+' | grep -oE '[0-9]+$'); r=$(echo "$l" | grep -oE '(^|, )ReaderItemBox=[0-9]+' | grep -oE '[0-9]+$')
 echo -e "$a\ttotal=$t\tSmartTextWidget=$s\tReaderItemBox=$r"; done; done
