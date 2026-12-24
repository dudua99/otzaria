// thin C API over proto.cpp for timing the whole action (embed in python + search here) in one process
#define main proto_main
#include "proto.cpp"
#undef main
static faiss::Index *g_ref=nullptr, *g_new=nullptr; static Cvl *g_cvl=nullptr; static faiss::SearchParametersIVF g_p;
extern "C" int sv3_open(const char*base,const char*cvl,int threads){ omp_set_num_threads(1); g_ref=faiss::read_index(base,faiss::IO_FLAG_MMAP_IFC|faiss::IO_FLAG_READ_ONLY);
  g_new=faiss::read_index(base,faiss::IO_FLAG_MMAP_IFC|faiss::IO_FLAG_READ_ONLY); g_cvl=new Cvl(cvl); dynamic_cast<faiss::IndexIVF*>(g_new)->replace_invlists(new CompressedIL(*g_cvl,threads),true); g_p.nprobe=64; return 0; }
extern "C" int sv3_search(int which,const float*q,int k,float*D,int64_t*I){ (which?g_new:g_ref)->search(1,q,k,D,(faiss::idx_t*)I,&g_p); return 0; }
static Mapped *g_mb=nullptr, *g_mc=nullptr;
extern "C" int sv3_drop(const char*base,const char*cvl){ if(!g_mb){ g_mb=new Mapped(base); g_mc=new Mapped(cvl);} g_mb->drop(); g_mc->drop();
  if(getenv("CENTROIDS_HOT")){ // lists cold, centroids in cache (the engine reads them once, prefetch_centroids)
    std::vector<float> x(256,0.0625f), d(64); std::vector<faiss::idx_t> i(64); for(auto*ix:{g_ref,g_new}) dynamic_cast<faiss::IndexIVF*>(ix)->quantizer->search(1,x.data(),64,d.data(),i.data()); }
  return 0; }
extern "C" int sv3_prefetch(int which,const float*q){ // the engine's MADV_WILLNEED of the probed lists before the search
  auto *ivf=dynamic_cast<faiss::IndexIVF*>(which?g_new:g_ref); std::vector<float> cd(64); std::vector<faiss::idx_t> ci(64); ivf->quantizer->search(1,q,64,cd.data(),ci.data());
  if(which){ ivf->invlists->prefetch_lists(ci.data(),0); return 0; } static BaseLists *bl=nullptr; if(!bl) bl=new BaseLists(*g_mb);
  for(int j=0;j<64;j++){ size_t l=ci[j]; g_mb->willneed(bl->offs[l], bl->offs[l]+bl->sizes[l]*(CS+8)); } return 0; }
