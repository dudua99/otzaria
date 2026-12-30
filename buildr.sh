#!/bin/bash
# usage: build.sh <srcroot> <out> <test.cc>
set -e
S=$1/engine/src; O=$2; T=$3
mkdir -p $O
A=$S/flutter/third_party/accessibility
SRCS=$(find $A/ax $A/base $A/gfx -name '*.cc' ! -name '*_win*' ! -name '*_mac*' ! -name '*unittest*' ! -name '*_unittests.cc' ! -path '*/test/*' ! -path '*/win/*' ! -path '*/mac/*' ! -name 'test_*')
SRCS="$SRCS $S/flutter/shell/platform/common/accessibility_bridge.cc $S/flutter/shell/platform/common/flutter_platform_node_delegate.cc $S/flutter/shell/platform/common/test_accessibility_bridge.cc $T"
FLAGS="-DNDEBUG -include /tmp/w/stub/flutter/fml/logging.h -include cstdint -include cstring -include cmath -include algorithm -include limits -std=c++20 -g -O0 -fsanitize=address -fno-omit-frame-pointer -I$S -I$A -I/tmp/w/stub -DFLUTTER_ENGINE_NO_PROTOTYPES -w"
objs=""
for f in $SRCS; do o=$O/$(echo $f | md5sum | cut -c1-12).o; if [ ! -f $o ] || [ $f -nt $o ]; then g++ $FLAGS -c $f -o $o || { echo "FAIL $f"; exit 1; }; fi; objs="$objs $o"; done
g++ -fsanitize=address $objs -ldouble-conversion -o $O/test
