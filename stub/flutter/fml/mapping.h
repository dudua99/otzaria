#pragma once
#include <cstdint>
#include <cstddef>
#include <vector>
namespace fml { class MallocMapping { public: MallocMapping() = default; static MallocMapping Copy(const void*, size_t){ return {}; } template<class T> static MallocMapping Copy(const T*, const T*){ return {}; } size_t GetSize() const {return 0;} const uint8_t* GetMapping() const {return nullptr;} uint8_t* Release(){return nullptr;} }; }
