#!/bin/bash
# builds fml string_conversion + common TextInputModel unit tests natively (gtest), from the flutter-src working tree
set -e
E=/tmp/w/flutter-src/engine/src/flutter; N=/tmp/w/native; G=/tmp/w/gtest/googletest
rm -rf $N/b && mkdir -p $N/b/inc/flutter/fml $N/b/inc/flutter/shell/platform/common
cp $E/fml/string_conversion.h $E/fml/build_config.h $N/b/inc/flutter/fml/
cp $E/shell/platform/common/text_range.h $E/shell/platform/common/text_input_model.h $N/b/inc/flutter/shell/platform/common/
cp $N/inc/flutter/fml/logging.h $N/b/inc/flutter/fml/
[ -f $N/gtest-all.o ] || g++ -std=c++20 -I$G/include -I$G -c $G/src/gtest-all.cc -o $N/gtest-all.o
[ -f $N/gtest_main.o ] || g++ -std=c++20 -I$G/include -I$G -c $G/src/gtest_main.cc -o $N/gtest_main.o
g++ -std=c++20 -Wno-deprecated-declarations -I$N/b/inc -I$G/include $E/fml/string_conversion.cc $E/shell/platform/common/text_input_model.cc \
  $E/fml/string_conversion_unittests.cc $E/shell/platform/common/text_input_model_unittests.cc $N/gtest-all.o $N/gtest_main.o -lpthread -o $N/b/tests
