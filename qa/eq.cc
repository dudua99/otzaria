#include <random>
#include <cstdio>
#include <string>
#include "flutter/fml/string_conversion.h"
namespace fml_old { std::string Utf16ToUtf8(const std::u16string_view); std::u16string Utf8ToUtf16(const std::string_view); }
// Valid text only (no lone surrogates, no NUL): the new code must give exactly what the old one gave.
int main() {
  std::mt19937 rng(8338);
  long diffs = 0, n = 0;
  for (int it = 0; it < 200000; it++) {
    std::u16string s;
    int len = rng() % 40;
    for (int i = 0; i < len; i++) {
      int k = rng() % 6;
      char32_t c;
      if (k == 0) c = 1 + rng() % 0x7F;
      else if (k == 1) c = 0x80 + rng() % (0x800 - 0x80);
      else if (k == 2) c = 0x5D0 + rng() % 0x3A;        // Hebrew letters and points
      else if (k == 3) { do c = 0x800 + rng() % (0x10000 - 0x800); while (c >= 0xD800 && c <= 0xDFFF); }
      else if (k == 4) c = 0x1F300 + rng() % 0x300;      // emoji
      else c = 0x10000 + rng() % (0x110000 - 0x10000);
      if (c < 0x10000) s.push_back(c); else { c -= 0x10000; s.push_back(0xD800 + (c >> 10)); s.push_back(0xDC00 + (c & 0x3FF)); }
    }
    std::string a = fml::Utf16ToUtf8(s), b = fml_old::Utf16ToUtf8(s);
    std::u16string c = fml::Utf8ToUtf16(b), d = fml_old::Utf8ToUtf16(b);
    n++;
    if (a != b || c != d || c != s) diffs++;
  }
  printf("valid strings: %ld, differences new vs old (both directions + round trip): %ld\n", n, diffs);
  // the minidump case: 2,565 units ending with a lone high surrogate
  std::u16string big;
  while (big.size() < 2560) big += u"\u05e9\u05dc\u05d5\u05dd ";
  big.resize(2560); big += u"\U0001F44F\U0001F3FB"; big.push_back(0xD83D);
  printf("len=%zu new=%zu bytes\n", big.size(), fml::Utf16ToUtf8(big).size());
  try { fml_old::Utf16ToUtf8(big); printf("old: no throw\n"); } catch (const std::exception& e) { printf("old: throws %s\n", e.what()); }
  return diffs != 0;
}
