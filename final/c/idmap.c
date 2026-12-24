// cost of turning key-file ordinals back into 8-byte keys (what FAISS ids are today): per probed slot vs only the final k
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>
static double now(){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
int main(int c,char**v){ int fd=open(v[1],O_RDONLY); struct stat st; fstat(fd,&st); const uint8_t*b=mmap(0,st.st_size,PROT_READ,MAP_SHARED,fd,0);
  uint64_t table=*(uint64_t*)(b+st.st_size-64); uint32_t books=*(uint32_t*)(b+st.st_size-40);
  uint64_t *off=malloc(8*books); uint32_t *cum=malloc(4*(books+1)); cum[0]=0;
  for(uint32_t i=0;i<books;i++){ const uint8_t*e=b+table+32*i; off[i]=*(uint64_t*)(e+8); cum[i+1]=cum[i]+*(uint32_t*)(e+20); }
  int fo=open(v[2],O_RDONLY); struct stat so; fstat(fo,&so); const uint32_t*ord=mmap(0,so.st_size,PROT_READ,MAP_SHARED,fo,0); size_t n=so.st_size/4;
  size_t per=atol(v[3]); int reps=200; int64_t *out=malloc(8*per); volatile int64_t sink=0; srand(1);
  for(size_t i=0;i<n;i+=4096) sink+=ord[i]; for(size_t i=0;i<(size_t)st.st_size;i+=4096) sink+=b[i];
  double t0=now();
  for(int r=0;r<reps;r++){ size_t s=(size_t)rand()%(n-per);   // a run of `per` slots as a probed set would be (64 lists ~ consecutive)
    uint32_t lastb=0; for(size_t i=0;i<per;i++){ uint32_t o=ord[s+i]; uint32_t lo=0,hi=books; while(hi-lo>1){uint32_t m=(lo+hi)/2; if(cum[m]<=o) lo=m; else hi=m;} out[i]=*(const int64_t*)(b+off[lo]+8ull*(o-cum[lo])); } sink+=out[per-1]; }
  printf("{\"slots\":%zu,\"ms_per_set\":%.3f}\n",per,(now()-t0)*1e3/reps); return 0; }
