#include "flutter/shell/platform/common/text_input_model.h"
#include "flutter/fml/string_conversion.h"
#include "gtest/gtest.h"
namespace flutter { namespace testing {
static bool NoLone(const std::string& u8) {
  std::u16string s = fml::Utf8ToUtf16(u8);
  for (char16_t c : s) if (c == 0xFFFD) return false;
  return true;
}
// 11 UTF-16 units: "שלום " (0-4) + clap (5-6) + skin tone + grin (9-10), caret placed by the framework inside the last pair.
static const char* kText = "\xD7\xA9\xD7\x9C\xD7\x95\xD7\x9D \xF0\x9F\x91\x8F\xF0\x9F\x8F\xBB\xF0\x9F\x98\x80";
TEST(Own8338, BackspaceAfterSnapDeletesWholeEmojiBefore) {
  TextInputModel m;
  ASSERT_TRUE(m.SetText(kText, TextRange(10), TextRange(0)));  // 10 = inside the skin tone pair
  EXPECT_EQ(m.selection(), TextRange(9));
  EXPECT_TRUE(m.Backspace());
  EXPECT_TRUE(NoLone(m.GetText()));
  EXPECT_EQ(m.selection(), TextRange(7));
}
TEST(Own8338, DeleteAfterSnapDeletesWholeEmoji) {
  TextInputModel m;
  ASSERT_TRUE(m.SetText(kText, TextRange(8), TextRange(0)));
  EXPECT_EQ(m.selection(), TextRange(7));
  EXPECT_TRUE(m.Delete());
  EXPECT_EQ(fml::Utf8ToUtf16(m.GetText()).size(), 9u);
  EXPECT_TRUE(NoLone(m.GetText()));
}
TEST(Own8338, CursorMovesStayOnPairBoundaries) {
  TextInputModel m;
  ASSERT_TRUE(m.SetText(kText, TextRange(10), TextRange(0)));
  EXPECT_TRUE(m.MoveCursorForward());
  EXPECT_EQ(m.selection(), TextRange(11));
  EXPECT_TRUE(m.MoveCursorBack());
  EXPECT_EQ(m.selection(), TextRange(9));
}
TEST(Own8338, TypingOverSelectionThatEndsInsidePairReplacesWholePair) {
  TextInputModel m;
  ASSERT_TRUE(m.SetText(kText, TextRange(5, 8), TextRange(0)));  // ends inside the clap
  EXPECT_EQ(m.selection(), TextRange(5, 9));
  m.AddText(u"x");
  EXPECT_TRUE(NoLone(m.GetText()));
  EXPECT_EQ(m.GetCursorOffset(), 10);  // 4 Hebrew letters (8 bytes) + space + x
}
TEST(Own8338, CursorOffsetInsidePairDoesNotAbort) {
  // GetCursorOffset converts text_.substr(0, extent): a cut pair before the fix.
  TextInputModel m;
  m.SetText(kText);
  EXPECT_TRUE(m.SetSelection(TextRange(8)));
  EXPECT_EQ(m.selection(), TextRange(7));
  EXPECT_EQ(m.GetCursorOffset(), 13);  // 8 + 1 + clap (4)
}
TEST(Own8338, ManyFastInsertsAtSameTapStayValid) {
  TextInputModel m;
  std::string t = kText;
  for (int i = 0; i < 1000; i++) {
    ASSERT_TRUE(m.SetText(t, TextRange(fml::Utf8ToUtf16(t).size() - 1), TextRange(0)));
    m.AddText(u"\u05D0");
    t = m.GetText();
  }
  EXPECT_TRUE(NoLone(t));
  EXPECT_EQ(fml::Utf8ToUtf16(t).size(), 11u + 1000u);
}
TEST(Own8338, ComposingSnapKeepsSelectionInsideEditableRange) {
  TextInputModel m;
  ASSERT_TRUE(m.SetText(kText, TextRange(10), TextRange(8, 11)));
  EXPECT_EQ(m.composing_range(), TextRange(7, 11));
  EXPECT_EQ(m.selection(), TextRange(9));
  EXPECT_TRUE(m.composing_range().Contains(m.selection()));
}
}}
