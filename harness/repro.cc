// Mirrors TextInputPlugin::TextHook (windows/text_input_plugin.cc): AddText, then SendStateUpdate -> GetText.
#include <cstdio>
#include "flutter/shell/platform/common/text_input_model.h"
using flutter::TextInputModel; using flutter::TextRange;
int main(int argc, char** argv) {
  // "Hebrew words + clap+tone + grinning" = 15 UTF-16 units, as in the widget test.
  std::string text = "\xD7\xAA\xD7\x95\xD7\x93\xD7\x94 \xD7\xA8\xD7\x91\xD7\x94 \xF0\x9F\x91\x8F\xF0\x9F\x8F\xBB\xF0\x9F\x98\x80";
  int caret = argc > 1 ? atoi(argv[1]) : 14;
  TextInputModel m;
  bool ok = m.SetText(text, TextRange(caret), TextRange(0));   // setEditingState from the framework
  std::printf("SetText(caret=%d) accepted=%d\n", caret, ok); std::fflush(stdout);
  m.AddText(std::u16string(u"x"));                              // TextHook: a typed character
  std::string out = m.GetText();                                // SendStateUpdate
  std::printf("GetText ok, %zu bytes\n", out.size());
}
