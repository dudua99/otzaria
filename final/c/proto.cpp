// size-vectors3 prototype: IVF lists kept compressed ON DISK (A2 residual per list, transposed, per-block codec),
// decoded only when probed, through FAISS's own InvertedLists extension point. FAISS 1.16.1 (engine's prefix).
//  proto build BASE CODEC B OUT.cvl
//  proto search BASE CVL QUERIES.f32 NQ THREADS(0=serial decode) [cold] [k] [nprobe]
//  proto filter BASE CVL QUERIES.f32 NQ SLOT_BOOK.u16 BOOK_CODES.bin [cold]
#include <faiss/IndexIVF.h>
#include <faiss/IndexScalarQuantizer.h>
#include <faiss/index_io.h>
#include <faiss/invlists/InvertedLists.h>
#include <faiss/impl/AuxIndexStructures.h>
#include <omp.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/resource.h>
#include <unistd.h>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <vector>
#include <thread>
#include <mutex>
#include <condition_variable>
#include <unordered_map>
#include <deque>
#include <atomic>
#include <chrono>
#include <algorithm>
#include <random>
#include <memory>
#include <numeric>
#include <string>
extern "C" {
size_t enc(int c, const uint8_t *src, size_t n, uint8_t *dst, size_t cap);
void dec(int c, const uint8_t *src, size_t clen, uint8_t *dst, size_t n);
void post(const uint8_t *t, size_t nb, const uint8_t *md, uint8_t *rows, int z);
void median(const uint8_t *c, size_t n, uint8_t *md);
size_t enc_bound(size_t n);
}
static const char *names[]={"raw","zstd1","zstd3","zstd10","huf","fse","r4x16o0","r4x16o1","r32x16o0","r32x16o1","for","pfor"};
static int codec_id(const char*s){for(int k=0;k<12;k++) if(!strcmp(s,names[k])) return k; fprintf(stderr,"codec?\n"); exit(1);}
static int isz(int c){return c==10||c==11;}
static const int CS=256;
static double now(){return std::chrono::duration<double>(std::chrono::steady_clock::now().time_since_epoch()).count();}
struct Mapped { const uint8_t *p=nullptr; size_t n=0; int fd=-1; std::string path;
  explicit Mapped(const char*f):path(f){ fd=open(f,O_RDONLY); struct stat st; fstat(fd,&st); n=st.st_size; p=(const uint8_t*)mmap(0,n,PROT_READ,MAP_SHARED,fd,0);} 
  void drop() const { // unmap the pages of EVERY mapping of this file in the process (FAISS's own too), then evict
    char rp[4096]; if(!realpath(path.c_str(),rp)) strcpy(rp,path.c_str()); FILE*mf=fopen("/proc/self/maps","r"); char line[8192];
    while(fgets(line,sizeof line,mf)){ if(!strstr(line,rp)) continue; unsigned long a,b; if(sscanf(line,"%lx-%lx",&a,&b)==2) madvise((void*)a,b-a,MADV_DONTNEED); } fclose(mf);
    posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED); }
  double resident() const { size_t pg=4096, np=(n+pg-1)/pg; std::vector<unsigned char> v(np); mincore((void*)p,n,v.data()); size_t r=0; for(auto c:v) r+=c&1; return (double)r/np; }
  void willneed(size_t a,size_t b) const { size_t pg=4096; a=a/pg*pg; madvise((void*)(p+a),b-a,MADV_WILLNEED); } };
struct BaseLists { std::vector<uint64_t> sizes, offs; uint64_t nl;
  explicit BaseLists(const Mapped&m){ const uint8_t*il=(const uint8_t*)memmem(m.p,m.n,"ilar",4); nl=*(uint64_t*)(il+4);
    sizes.resize(nl); memcpy(sizes.data(),il+32,8*nl); offs.resize(nl); uint64_t pos=(il-m.p)+32+8*nl;
    for(uint64_t l=0;l<nl;l++){offs[l]=pos; pos+=sizes[l]*(CS+8);} if(pos!=m.n){fprintf(stderr,"bad base\n");exit(1);} }
  const uint8_t* codes(const Mapped&m,size_t l) const {return m.p+offs[l];}
  const uint8_t* ids(const Mapped&m,size_t l) const {return m.p+offs[l]+sizes[l]*CS;} };
// ---- CVL file: "CVL1" u32 codec u32 B u64 nl | sizes[nl] | med[nl*256] | first_block[nl+1] | boff[nb+1] (rel. data) | data | ids (raw, list order)
struct Cvl { Mapped m; int codec; uint32_t B; uint64_t nl; const uint64_t *sizes,*fb,*boff; const uint8_t *med,*data; const int64_t *ids; std::vector<uint64_t> idoff;
  explicit Cvl(const char*f):m(f){ const uint8_t*p=m.p; if(memcmp(p,"CVL1",4)){fprintf(stderr,"bad cvl\n");exit(1);} codec=*(uint32_t*)(p+4); B=*(uint32_t*)(p+8); nl=*(uint64_t*)(p+12);
    size_t o=20; sizes=(const uint64_t*)(p+o); o+=8*nl; med=p+o; o+=nl*CS; fb=(const uint64_t*)(p+o); o+=8*(nl+1); uint64_t nb=fb[nl]; boff=(const uint64_t*)(p+o); o+=8*(nb+1);
    data=p+o; o+=boff[nb]; ids=(const int64_t*)(p+o); idoff.resize(nl+1); idoff[0]=0; for(uint64_t l=0;l<nl;l++) idoff[l+1]=idoff[l]+sizes[l]; }
  size_t bs(size_t l) const { return B?B:sizes[l]; }
  // decode block j of list l into rows (n codes)
  void block(size_t l, size_t j, uint8_t *tmp, uint8_t *rows) const { size_t b=fb[l]+j; size_t s=j*bs(l); size_t n=std::min<size_t>(bs(l),sizes[l]-s);
    dec(codec,data+boff[b],boff[b+1]-boff[b],tmp,n*CS); post(tmp,n,med+l*CS,rows,isz(codec)); }
  void list(size_t l, uint8_t *out, uint8_t *tmp) const { size_t nbk=fb[l+1]-fb[l]; for(size_t j=0;j<nbk;j++) block(l,j,tmp,out+j*bs(l)*CS); } };

struct Entry { std::mutex mu; std::condition_variable cv; int state=0; uint8_t *buf=nullptr; };
struct CompressedIL : faiss::ReadOnlyInvertedLists {
  const Cvl &c; int threads; mutable std::mutex mu; mutable std::unordered_map<size_t,std::shared_ptr<Entry>> cache;
  mutable std::deque<std::pair<size_t,std::shared_ptr<Entry>>> q; mutable std::condition_variable qcv; std::vector<std::thread> pool; bool stop=false;
  size_t maxn=0; mutable std::atomic<long> decoded{0};
  CompressedIL(const Cvl&cv,int T):faiss::ReadOnlyInvertedLists(cv.nl,CS),c(cv),threads(T){
    for(uint64_t l=0;l<c.nl;l++) maxn=std::max<size_t>(maxn,c.sizes[l]);
    for(int i=0;i<T;i++) pool.emplace_back([this]{ std::vector<uint8_t> tmp(maxn*CS+64); for(;;){ std::pair<size_t,std::shared_ptr<Entry>> job;
        { std::unique_lock<std::mutex> lk(mu); qcv.wait(lk,[this]{return stop||!q.empty();}); if(stop&&q.empty()) return; job=q.front(); q.pop_front(); }
        run(job.first,*job.second,tmp.data()); } }); }
  ~CompressedIL(){ { std::lock_guard<std::mutex> lk(mu); stop=true;} qcv.notify_all(); for(auto&t:pool) t.join(); }
  void run(size_t l, Entry &e, uint8_t *tmp) const { { std::lock_guard<std::mutex> lk(e.mu); if(e.state) return; e.state=1; }
    uint8_t *b=getbuf(); c.list(l,b,tmp); decoded++;
    { std::lock_guard<std::mutex> lk(e.mu); e.buf=b; e.state=2; } e.cv.notify_all(); }
  size_t list_size(size_t l) const override { return c.sizes[l]; }
  bool advise=getenv("PREFETCH")!=nullptr;
  void prefetch_lists(const faiss::idx_t *ls, int n) const override {
    if(advise||n==0) for(int i=0;i<(n?n:64);i++) if(ls[i]>=0){ size_t l=ls[i]; c.m.willneed((c.data-c.m.p)+c.boff[c.fb[l]], (c.data-c.m.p)+c.boff[c.fb[l+1]]); }
    if(!threads||n==0) return; std::lock_guard<std::mutex> lk(mu);
    for(int i=0;i<n;i++){ if(ls[i]<0) continue; size_t l=ls[i]; if(cache.count(l)) continue; auto e=std::make_shared<Entry>(); cache[l]=e; q.emplace_back(l,e);} qcv.notify_all(); }
  const uint8_t* get_codes(size_t l) const override {
    std::shared_ptr<Entry> e; { std::lock_guard<std::mutex> lk(mu); auto it=cache.find(l); if(it!=cache.end()) e=it->second; }
    static thread_local std::vector<uint8_t> tmp; if(tmp.size()<maxn*CS+64) tmp.resize(maxn*CS+64);
    if(!e){ uint8_t *b=getbuf(); c.list(l,b,tmp.data()); decoded++; return b; }
    run(l,*e,tmp.data());
    std::unique_lock<std::mutex> lk(e->mu); e->cv.wait(lk,[&]{return e->state==2;}); return e->buf; }
  void release_codes(size_t l, const uint8_t *codes) const override {
    std::lock_guard<std::mutex> lk(mu); auto it=cache.find(l); if(it!=cache.end() && it->second->buf==codes){ cache.erase(it);} pool_free.push_back(const_cast<uint8_t*>(codes)); }
  mutable std::vector<uint8_t*> pool_free; mutable std::mutex pmu;
  uint8_t* getbuf() const { { std::lock_guard<std::mutex> lk(mu); if(!pool_free.empty()){ uint8_t*b=pool_free.back(); pool_free.pop_back(); return b; } } uint8_t*b=new uint8_t[maxn*CS+64]; memset(b,0,maxn*CS+64); return b; }
  const faiss::idx_t* get_ids(size_t l) const override { return c.ids+c.idoff[l]; }
};

static void build(const char*base,const char*codec,int B,const char*out){
  Mapped m(base); BaseLists bl(m); int cd=codec_id(codec); size_t nl=bl.nl; FILE*f=fopen(out,"wb");
  std::vector<uint8_t> med(nl*CS); std::vector<uint64_t> fb(nl+1,0), boff(1,0); std::vector<uint8_t> data; data.reserve(3ull<<30);
  size_t maxn=0; for(auto s:bl.sizes) maxn=std::max<size_t>(maxn,s);
  std::vector<uint8_t> tb(maxn*CS), cb(enc_bound(maxn*CS)); double t0=now();
  for(size_t l=0;l<nl;l++){ const uint8_t*c=bl.codes(m,l); size_t n=bl.sizes[l]; median(c,n,&med[l*CS]); size_t bs=B?B:n; fb[l]=boff.size()-1;
    for(size_t s=0;s<n;s+=bs){ size_t nb=std::min(bs,n-s); const uint8_t*md=&med[l*CS];
      for(size_t r=0;r<nb;r++) for(int d=0;d<CS;d++){ uint8_t x=(uint8_t)(c[(s+r)*CS+d]-md[d]); if(isz(cd)){int8_t sx=(int8_t)x; x=(uint8_t)((sx<<1)^(sx>>7));} tb[d*nb+r]=x; }
      size_t cl=enc(cd,tb.data(),nb*CS,cb.data(),cb.size()); data.insert(data.end(),cb.begin(),cb.begin()+cl); boff.push_back(data.size()); } }
  fb[nl]=boff.size()-1; double tenc=now()-t0;
  uint32_t u; fwrite("CVL1",1,4,f); u=cd; fwrite(&u,4,1,f); u=B; fwrite(&u,4,1,f); uint64_t n64=nl; fwrite(&n64,8,1,f);
  fwrite(bl.sizes.data(),8,nl,f); fwrite(med.data(),1,med.size(),f); fwrite(fb.data(),8,nl+1,f); fwrite(boff.data(),8,boff.size(),f); fwrite(data.data(),1,data.size(),f);
  size_t idb=0; for(size_t l=0;l<nl;l++){ fwrite(bl.ids(m,l),8,bl.sizes[l],f); idb+=8*bl.sizes[l]; }
  long tot=ftell(f); fclose(f);
  size_t hdr=bl.offs[0]; // IVF header (quantizer etc.) still needed from the base file
  printf("{\"codec\":\"%s\",\"block\":%d,\"codes_compressed\":%zu,\"block_table\":%zu,\"medians\":%zu,\"ids_raw\":%zu,\"cvl_file\":%ld,\"ivf_header\":%zu,\"today_file\":%zu,\"encode_s\":%.1f}\n",
    codec,B,data.size(),8*boff.size()+8*(nl+1),med.size(),idb,tot,hdr,m.n,tenc);
}
static std::vector<float> loadq(const char*f,int nq){ std::vector<float> q((size_t)nq*256); FILE*fp=fopen(f,"rb"); size_t r=fread(q.data(),4,q.size(),fp); fclose(fp); if(r!=q.size()){fprintf(stderr,"queries short\n");exit(1);} return q; }
static double pct(std::vector<double> v,double p){ std::sort(v.begin(),v.end()); return v[std::min(v.size()-1,(size_t)(p*v.size()))]; }
static long rss(){ struct rusage r; getrusage(RUSAGE_SELF,&r); return r.ru_maxrss/1024; }

static void search(int argc,char**argv){
  const char*base=argv[2],*cvlf=argv[3],*qf=argv[4]; int nq=atoi(argv[5]), T=atoi(argv[6]); bool cold=argc>7&&!strcmp(argv[7],"cold"); int k=argc>8?atoi(argv[8]):320, np=argc>9?atoi(argv[9]):64;
  bool only_new = getenv("ONLY_NEW")!=nullptr, only_ref=getenv("ONLY_REF")!=nullptr;
  omp_set_num_threads(1);
  auto q=loadq(qf,nq); Mapped mb(base);
  faiss::Index *ref=faiss::read_index(base,faiss::IO_FLAG_MMAP_IFC|faiss::IO_FLAG_READ_ONLY);
  faiss::Index *neu=faiss::read_index(base,faiss::IO_FLAG_MMAP_IFC|faiss::IO_FLAG_READ_ONLY);
  BaseLists bl(mb); auto *ivf_ref=dynamic_cast<faiss::IndexIVF*>(ref);
  Cvl cvl(cvlf); auto *ivf=dynamic_cast<faiss::IndexIVF*>(neu); auto *il=new CompressedIL(cvl,T); ivf->replace_invlists(il,true);
  faiss::SearchParametersIVF p; p.nprobe=np;
  std::vector<float> D1(k),D2(k); std::vector<faiss::idx_t> I1(k),I2(k); std::vector<double> tr,tn; long ident=0, idsame=0;
  // warm-up pass (warm mode): touch everything once
  if(!cold){ for(int i=0;i<std::min(nq,50);i++){ if(!only_new) ref->search(1,&q[i*256],k,D1.data(),I1.data(),&p); if(!only_ref) neu->search(1,&q[i*256],k,D2.data(),I2.data(),&p);} }
  int sleep_ms=getenv("SLEEP_MS")?atoi(getenv("SLEEP_MS")):0;
  for(int i=0;i<nq;i++){ const float*x=&q[(size_t)i*256];
    if(sleep_ms) usleep(sleep_ms*1000);
    if(!only_new){ if(cold){ mb.drop(); if(i==0) fprintf(stderr,"base resident after drop %.4f\n",mb.resident()); } double a=now();
      if(getenv("PREFETCH")){ std::vector<float> cd(np); std::vector<faiss::idx_t> ci(np); ivf_ref->quantizer->search(1,x,np,cd.data(),ci.data()); for(int j=0;j<np;j++){ size_t l=ci[j]; mb.willneed(bl.offs[l], bl.offs[l]+bl.sizes[l]*(CS+8)); } }
      ref->search(1,x,k,D1.data(),I1.data(),&p); tr.push_back((now()-a)*1e3); }
    if(sleep_ms&&!only_new) usleep(sleep_ms*1000);
    if(!only_ref){ if(cold){ cvl.m.drop(); if(i==0) fprintf(stderr,"cvl resident after drop %.4f\n",cvl.m.resident()); } double a=now(); neu->search(1,x,k,D2.data(),I2.data(),&p); tn.push_back((now()-a)*1e3); }
    if(!only_new&&!only_ref){ if(!memcmp(I1.data(),I2.data(),8*k)) idsame++; if(!memcmp(I1.data(),I2.data(),8*k)&&!memcmp(D1.data(),D2.data(),4*k)) ident++; } }
  printf("{\"mode\":\"%s\",\"threads\":%d,\"nq\":%d,\"k\":%d,\"nprobe\":%d,", cold?"cold":"warm",T,nq,k,np);
  if(!tr.empty()) printf("\"today_ms\":{\"p50\":%.3f,\"p95\":%.3f,\"mean\":%.3f},",pct(tr,.5),pct(tr,.95),std::accumulate(tr.begin(),tr.end(),0.0)/tr.size());
  if(!tn.empty()) printf("\"new_ms\":{\"p50\":%.3f,\"p95\":%.3f,\"mean\":%.3f},",pct(tn,.5),pct(tn,.95),std::accumulate(tn.begin(),tn.end(),0.0)/tn.size());
  printf("\"identical_ids_and_scores\":%ld,\"identical_ids\":%ld,\"lists_decoded\":%ld,\"peak_rss_mb\":%ld}\n",ident,idsame,il->decoded.load(),rss());
}
// filtered search: the engine scores runs of a filter's codes itself (layout.rs score_runs); emulate it on mmap (today) vs decoded blocks (new)
struct Run { uint32_t list, off, cnt; };
static void filter(int argc,char**argv){
  const char*base=argv[2],*cvlf=argv[3],*qf=argv[4]; int nq=atoi(argv[5]); const char*sbf=argv[6]; bool cold=argc>7&&!strcmp(argv[7],"cold");
  auto q=loadq(qf,nq); Mapped mb(base); BaseLists bl(mb); Cvl cvl(cvlf); Mapped sb(sbf); const uint16_t*slotbook=(const uint16_t*)sb.p; size_t nslots=sb.n/2;
  faiss::Index *ref=faiss::read_index(base,faiss::IO_FLAG_MMAP_IFC|faiss::IO_FLAG_READ_ONLY); auto *ivf=dynamic_cast<faiss::IndexIVFScalarQuantizer*>(ref);
  const float*vmin=ivf->sq.trained.data(), *vdiff=vmin+256; faiss::Index*quant=ivf->quantizer; size_t nl=bl.nl;
  std::vector<uint64_t> lstart(nl+1,0); for(size_t l=0;l<nl;l++) lstart[l+1]=lstart[l]+bl.sizes[l];
  std::vector<uint32_t> bc(8372,0); for(size_t s=0;s<nslots;s++) bc[slotbook[s]]++;
  std::mt19937 rng(20261224); std::vector<std::pair<std::string,std::vector<int>>> filters;
  auto nearest_book=[&](uint32_t want){ int best=-1; for(int b=0;b<8372;b++) if(best<0||std::labs((long)bc[b]-(long)want)<std::labs((long)bc[best]-(long)want)) best=b; return best; };
  for(uint32_t w: {300u,1500u,6000u,18000u}){ int b=nearest_book(w); filters.push_back({"1 book "+std::to_string(bc[b]),{b}}); }
  { std::vector<int> v; for(uint32_t w:{1500u,1499u,1501u}){ int b=nearest_book(w); while(std::find(v.begin(),v.end(),b)!=v.end()) b++; v.push_back(b);} uint32_t t=0; for(int b:v)t+=bc[b]; filters.push_back({"3 books "+std::to_string(t),v}); }
  { std::vector<int> v; for(int b=3000;b<5000;b++) v.push_back(b); uint32_t t=0; for(int b:v)t+=bc[b]; filters.push_back({"2000 consecutive books "+std::to_string(t),v}); }
  { std::vector<int> all(8372); for(int i=0;i<8372;i++) all[i]=i; std::shuffle(all.begin(),all.end(),rng); std::vector<int> v(all.begin(),all.begin()+2000); uint32_t t=0; for(int b:v)t+=bc[b]; filters.push_back({"2000 random books "+std::to_string(t),v}); }
  std::vector<uint8_t> tmp(32768*CS), rows(32768*CS);
  printf("[\n");
  for(size_t fi=0; fi<filters.size(); fi++){ auto &F=filters[fi]; std::vector<char> in(8372,0); for(int b:F.second) in[b]=1;
    std::vector<Run> runs; size_t total=0; for(size_t l=0;l<nl;l++){ for(uint64_t s=lstart[l]; s<lstart[l+1];){ if(!in[slotbook[s]]){s++;continue;} uint64_t e=s; while(e<lstart[l+1]&&in[slotbook[e]]) e++; runs.push_back({(uint32_t)l,(uint32_t)(s-lstart[l]),(uint32_t)(e-s)}); total+=e-s; s=e; } }
    std::vector<char> holds(nl,0); for(auto&r:runs) holds[r.list]=1;
    std::vector<double> tr,tn; long ident=0; size_t scored_sum=0, blocks_sum=0; std::vector<float> o1,o2;
    for(int i=0;i<nq;i++){ const float*x=&q[(size_t)i*256];
      // which runs: all if total<=20000, else those in the 64 nearest lists among lists that hold any
      std::vector<Run> sel; if(total<=20000) sel=runs; else { std::vector<float> cd(nl); std::vector<faiss::idx_t> ci(nl); quant->search(1,x,nl,cd.data(),ci.data());
        std::vector<char> pick(nl,0); int got=0; for(size_t j=0;j<nl&&got<64;j++) if(holds[ci[j]]){pick[ci[j]]=1;got++;} for(auto&r:runs) if(pick[r.list]) sel.push_back(r); }
      float w[256]; double bias=0; for(int d=0;d<256;d++){ w[d]=x[d]*vdiff[d]/255.f; bias+=(double)x[d]*((double)vmin[d]+(double)vdiff[d]/510.0);} float fb=(float)bias;
      auto score=[&](const uint8_t*c){ float lanes[16]={0}; for(int d=0;d<256;d+=16) for(int t=0;t<16;t++) lanes[t]+=w[d+t]*(float)c[d+t]; float s=0; for(int t=0;t<16;t++) s+=lanes[t]; return fb+s; };
      o1.clear(); o2.clear();
      if(cold) mb.drop(); double a=now(); for(auto&r:sel){ const uint8_t*c=bl.codes(mb,r.list)+(size_t)r.off*CS; for(uint32_t t=0;t<r.cnt;t++) o1.push_back(score(c+(size_t)t*CS)); } tr.push_back((now()-a)*1e3);
      if(cold) cvl.m.drop(); a=now(); long lastl=-1, lastb=-1; size_t nb=0;
      for(auto&r:sel){ size_t bs=cvl.bs(r.list); for(uint32_t t=0;t<r.cnt;t++){ size_t off=r.off+t; long b=off/bs; if((long)r.list!=lastl||b!=lastb){ cvl.block(r.list,b,tmp.data(),rows.data()); lastl=r.list; lastb=b; nb++; } o2.push_back(score(rows.data()+(off-b*bs)*CS)); } }
      tn.push_back((now()-a)*1e3); scored_sum+=o1.size(); blocks_sum+=nb;
      if(o1.size()==o2.size()&&!memcmp(o1.data(),o2.data(),4*o1.size())) ident++; }
    printf("{\"filter\":\"%s\",\"codes\":%zu,\"runs\":%zu,\"mode\":\"%s\",\"scored_per_query\":%zu,\"blocks_decoded_per_query\":%.1f,\"today_ms\":{\"p50\":%.3f,\"p95\":%.3f},\"new_ms\":{\"p50\":%.3f,\"p95\":%.3f},\"identical_scores\":%ld,\"nq\":%d}%s\n",
      F.first.c_str(),total,runs.size(),cold?"cold":"warm",scored_sum/nq,(double)blocks_sum/nq,pct(tr,.5),pct(tr,.95),pct(tn,.5),pct(tn,.95),ident,nq,fi+1<filters.size()?",":"");
    fflush(stdout); }
  printf("]\n");
}
// decode every list of the CVL and compare with the base, byte for byte (codes and ids); time on one core
static void decodeall(const char*base,const char*cvlf){ Mapped mb(base); BaseLists bl(mb); Cvl c(cvlf); size_t maxn=0; for(size_t l=0;l<bl.nl;l++) maxn=std::max<size_t>(maxn,bl.sizes[l]);
  std::vector<uint8_t> out(maxn*CS+64), tmp(maxn*CS+64); size_t bad=0, bytes=0; double td=0; for(size_t l=0;l<bl.nl;l++){ double a=now(); c.list(l,out.data(),tmp.data()); td+=now()-a; bytes+=bl.sizes[l]*CS;
    if(memcmp(out.data(),bl.codes(mb,l),bl.sizes[l]*CS)||memcmp(c.ids+c.idoff[l],bl.ids(mb,l),8*bl.sizes[l])) bad++; }
  printf("{\"lists\":%lu,\"lists_not_identical\":%zu,\"decoded_bytes\":%zu,\"decode_all_s\":%.2f,\"MBps\":%.0f,\"peak_rss_mb\":%ld}\n",(unsigned long)bl.nl,bad,bytes,td,bytes/1e6/td,rss()); }
int main(int argc,char**argv){
  if(!strcmp(argv[1],"decodeall")){ decodeall(argv[2],argv[3]); return 0; }
  if(!strcmp(argv[1],"build")) build(argv[2],argv[3],atoi(argv[4]),argv[5]);
  else if(!strcmp(argv[1],"search")) search(argc,argv);
  else if(!strcmp(argv[1],"filter")) filter(argc,argv);
  return 0;
}
