#pragma once
#include <iostream>
#include <cstdlib>
namespace fmlstub { struct Sink { bool fatal; ~Sink(){ std::cerr<<std::endl; if(fatal) std::abort(); } template<class T> Sink& operator<<(const T& v){ std::cerr<<v; return *this; } }; struct Null { template<class T> Null& operator<<(const T&){ return *this; } }; }
#define FML_LOG(sev) ::fmlstub::Sink{false}
#define FML_DLOG(sev) ::fmlstub::Null{}
#define FML_CHECK(c) if(!(c)) ::fmlstub::Sink{true} << "CHECK " #c " "
#define FML_DCHECK(c) if(true){} else ::fmlstub::Null{}
#define FML_UNREACHABLE() std::abort()
#define FML_DISALLOW_COPY_AND_ASSIGN(T) T(const T&)=delete; T& operator=(const T&)=delete
