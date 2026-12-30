#pragma once
#include <string>
#include <codecvt>
#include <locale>
namespace fml {
inline std::u16string Utf8ToUtf16(const std::string_view s){ std::wstring_convert<std::codecvt_utf8_utf16<char16_t>,char16_t> c; return c.from_bytes(s.data(), s.data()+s.size()); }
inline std::string Utf16ToUtf8(const std::u16string_view s){ std::wstring_convert<std::codecvt_utf8_utf16<char16_t>,char16_t> c; return c.to_bytes(s.data(), s.data()+s.size()); }
}
