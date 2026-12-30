#include <cstdio>
#include <iostream>
#include <string>
#include "flutter/fml/string_conversion.h"
// reads lines of hex: "8 <hexbytes>" or "16 <hexunits>" ; prints converted hex
int main(){ std::string kind, hex; while (std::cin >> kind >> hex) {
  if (hex == "-") hex.clear();
  if (kind == "8") { std::string in; for (size_t i=0;i<hex.size();i+=2) in.push_back((char)std::stoi(hex.substr(i,2),nullptr,16));
    auto out = fml::Utf8ToUtf16(in); for (auto c: out) printf("%04x", (unsigned)c); printf("\n"); }
  else { std::u16string in; for (size_t i=0;i<hex.size();i+=4) in.push_back((char16_t)std::stoi(hex.substr(i,4),nullptr,16));
    auto out = fml::Utf16ToUtf8(in); for (auto c: out) printf("%02x", (unsigned char)c); printf("\n"); } } }
