// size-vectors3: per-block lossless codecs on the real keyed IVF base (A2 residual, transposed).
// usage: codecs BASE BLOCK(0=whole list) STRIDE codec[,codec...] [reps]
// codecs: zstd1 zstd3 zstd10 huf fse r4x16o0 r4x16o1 r32x16o0 r32x16o1 for pfor raw
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>
#include "zstd.h"
#include "huf.h"
#include "fse.h"
#include "htscodecs/rANS_static4x16.h"
#define CS 256
static double now(){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
typedef struct { uint32_t list, start, n; uint8_t *comp; size_t clen; } Blk;
static const uint8_t *M; static uint64_t nl, *sizes, *offs;
static uint8_t *med;
size_t enc_bound(size_t n){size_t a=ZSTD_compressBound(n)+n/2+65536, b=rans_compress_bound_4x16(n,1|RANS_ORDER_X32); return a>b?a:b;} // nl x CS
void median(const uint8_t *c, size_t n, uint8_t *md){
  for(int d=0;d<CS;d++){ uint32_t h[256]={0}; for(size_t i=0;i<n;i++) h[c[i*CS+d]]++;
    size_t a=(n-1)/2, b=n/2, acc=0; int va=-1, vb=-1;
    for(int v=0;v<256;v++){ acc+=h[v]; if(va<0&&acc>a) va=v; if(vb<0&&acc>b){vb=v;break;} }
    md[d]=(uint8_t)((va+vb)/2); }
}
static inline uint8_t zz(uint8_t r){ int8_t s=(int8_t)r; return (uint8_t)((s<<1)^(s>>7)); }
static inline uint8_t unzz(uint8_t z){ return (uint8_t)((z>>1)^-(z&1)); }
// ---- FOR / PFOR on zigzag, per dim ----
static size_t for_enc(const uint8_t *z, size_t nb, uint8_t *out, int pfor){
  size_t o=0;
  for(int d=0; d<CS; d++){
    const uint8_t *v=z+d*nb; uint32_t h[9]={0};
    for(size_t i=0;i<nb;i++){ int w=v[i]?32-__builtin_clz(v[i]):0; h[w]++; }
    int wmax=8; while(wmax>0&&!h[wmax]) wmax--;
    int best=wmax; size_t bestsz=(nb*wmax+7)/8;
    if(pfor){ size_t exc=0; size_t psz = nb>256?3:2;
      for(int w=wmax-1; w>=0; w--){ exc+=h[w+1]; size_t sz=(nb*w+7)/8+exc*psz+2; if(sz<bestsz){bestsz=sz;best=w;} } }
    out[o++]=(uint8_t)best; size_t excpos=o; if(pfor){ o+=2; }
    uint64_t buf=0; int bits=0; uint32_t ne=0; uint8_t *bp=out+o; size_t nbytes=(nb*best+7)/8; o+=nbytes; size_t k=0;
    uint32_t mask=(1u<<best)-1;
    for(size_t i=0;i<nb;i++){ buf|=(uint64_t)(v[i]&mask)<<bits; bits+=best; while(bits>=8){bp[k++]=buf&255;buf>>=8;bits-=8;} }
    if(bits) bp[k++]=buf&255;
    if(pfor){ for(size_t i=0;i<nb;i++) if(v[i]>mask){ if(nb>256){out[o++]=i&255;out[o++]=i>>8;} else out[o++]=i; out[o++]=v[i]; ne++; }
      out[excpos]=ne&255; out[excpos+1]=ne>>8; }
  }
  return o;
}
static size_t for_dec(const uint8_t *in, size_t nb, uint8_t *z, int pfor){
  size_t o=0;
  for(int d=0; d<CS; d++){
    uint8_t *v=z+d*nb; int w=in[o++]; uint32_t ne=0; if(pfor){ne=in[o]|in[o+1]<<8;o+=2;}
    const uint8_t *bp=in+o; size_t nbytes=(nb*w+7)/8; o+=nbytes;
    if(w==8) memcpy(v,bp,nb); else if(w==0) memset(v,0,nb); else {
      uint64_t buf=0; int bits=0; size_t k=0; uint8_t mask=(1u<<w)-1;
      for(size_t i=0;i<nb;i++){ while(bits<w){buf|=(uint64_t)bp[k++]<<bits;bits+=8;} v[i]=buf&mask; buf>>=w; bits-=w; } }
    for(uint32_t e=0;e<ne;e++){ size_t p; if(nb>256){p=in[o]|in[o+1]<<8;o+=2;} else p=in[o++]; v[p]=in[o++]; }
  }
  return o;
}
enum {C_RAW,C_Z1,C_Z3,C_Z10,C_HUF,C_FSE,C_R4O0,C_R4O1,C_R32O0,C_R32O1,C_FOR,C_PFOR};
static const char *names[]={"raw","zstd1","zstd3","zstd10","huf","fse","r4x16o0","r4x16o1","r32x16o0","r32x16o1","for","pfor"};
static int isz(int c){return c==C_FOR||c==C_PFOR;}
#define HCH (128*1024)
size_t enc(int c, const uint8_t *src, size_t n, uint8_t *dst, size_t cap){
  switch(c){
  case C_RAW: memcpy(dst,src,n); return n;
  case C_Z1: case C_Z3: case C_Z10: { size_t r=ZSTD_compress(dst,cap,src,n,c==C_Z1?1:c==C_Z3?3:10); if(ZSTD_isError(r)){fprintf(stderr,"zstd err\n");exit(1);} return r; }
  case C_HUF: case C_FSE: { size_t o=0; for(size_t s=0;s<n;s+=HCH){ size_t L=n-s<HCH?n-s:HCH; size_t r= c==C_HUF?HUF_compress(dst+o+4,cap-o-4,src+s,L):FSE_compress(dst+o+4,cap-o-4,src+s,L);
      if(HUF_isError(r)){fprintf(stderr,"huf err\n");exit(1);} uint32_t hdr; if(r==0){memcpy(dst+o+4,src+s,L);hdr=(uint32_t)L|(1u<<30);r=L;} else if(r==1){hdr=(uint32_t)1|(2u<<30); } else hdr=(uint32_t)r; memcpy(dst+o,&hdr,4); o+=4+r; } return o; }
  case C_R4O0: case C_R4O1: case C_R32O0: case C_R32O1: { unsigned int ol=cap; int ord = (c==C_R4O1||c==C_R32O1)?1:0; if(c>=C_R32O0) ord|=RANS_ORDER_X32|RANS_ORDER_SIMD_AUTO;
      if(!rans_compress_to_4x16((unsigned char*)src,n,dst,&ol,ord)){fprintf(stderr,"rans err\n");exit(1);} return ol; }
  case C_FOR: case C_PFOR: { return for_enc(src,n/CS,dst,c==C_PFOR); }
  } return 0;
}
void dec(int c, const uint8_t *src, size_t clen, uint8_t *dst, size_t n){
  switch(c){
  case C_RAW: memcpy(dst,src,n); return;
  case C_Z1: case C_Z3: case C_Z10: { size_t r=ZSTD_decompress(dst,n,src,clen); if(r!=n){fprintf(stderr,"zstd dec\n");exit(1);} return; }
  case C_HUF: case C_FSE: { size_t o=0; for(size_t s=0;s<n;s+=HCH){ size_t L=n-s<HCH?n-s:HCH; uint32_t hdr; memcpy(&hdr,src+o,4); o+=4; uint32_t kind=hdr>>30, sz=hdr&((1u<<30)-1);
      if(kind==1){memcpy(dst+s,src+o,L);o+=L;} else if(kind==2){memset(dst+s,src[o],L);o+=1;} else { size_t r= c==C_HUF?HUF_decompress(dst+s,L,src+o,sz):FSE_decompress(dst+s,L,src+o,sz); if(r!=L){fprintf(stderr,"huf dec %zu\n",r);exit(1);} o+=sz; } } return; }
  case C_R4O0: case C_R4O1: case C_R32O0: case C_R32O1: { unsigned int ol=n; if(!rans_uncompress_to_4x16((unsigned char*)src,clen,dst,&ol)||ol!=n){fprintf(stderr,"rans dec\n");exit(1);} return; }
  case C_FOR: case C_PFOR: for_dec(src,n/CS,dst,c==C_PFOR); return;
  }
}
// residual (transposed, maybe zigzag) -> row-major codes; SSE2 16x16 byte transpose
#include <emmintrin.h>
static inline void tr16(__m128i r[16]){
  __m128i a[16],b[16];
  for(int i=0;i<8;i++){ a[2*i]=_mm_unpacklo_epi8(r[2*i],r[2*i+1]); a[2*i+1]=_mm_unpackhi_epi8(r[2*i],r[2*i+1]); }
  for(int i=0;i<4;i++){ b[4*i+0]=_mm_unpacklo_epi16(a[4*i+0],a[4*i+2]); b[4*i+1]=_mm_unpackhi_epi16(a[4*i+0],a[4*i+2]); b[4*i+2]=_mm_unpacklo_epi16(a[4*i+1],a[4*i+3]); b[4*i+3]=_mm_unpackhi_epi16(a[4*i+1],a[4*i+3]); }
  for(int i=0;i<2;i++){ for(int j=0;j<4;j++){ a[8*i+2*j]=_mm_unpacklo_epi32(b[8*i+j],b[8*i+4+j]); a[8*i+2*j+1]=_mm_unpackhi_epi32(b[8*i+j],b[8*i+4+j]); } }
  for(int j=0;j<8;j++){ r[2*j]=_mm_unpacklo_epi64(a[j],a[8+j]); r[2*j+1]=_mm_unpackhi_epi64(a[j],a[8+j]); }
}
void post(const uint8_t *t, size_t nb, const uint8_t *md, uint8_t *rows, int z){
  size_t full=nb&~(size_t)15; const __m128i one=_mm_set1_epi8(1), m7f=_mm_set1_epi8(0x7f), zero=_mm_setzero_si128();
  for(size_t i0=0;i0<full;i0+=16){
    for(int d0=0;d0<CS;d0+=16){ __m128i r[16];
      for(int k=0;k<16;k++){ __m128i v=_mm_loadu_si128((const __m128i*)(t+(size_t)(d0+k)*nb+i0));
        if(z){ __m128i neg=_mm_sub_epi8(zero,_mm_and_si128(v,one)); v=_mm_xor_si128(_mm_and_si128(_mm_srli_epi16(v,1),m7f),neg); }
        r[k]=_mm_add_epi8(v,_mm_set1_epi8((char)md[d0+k])); }
      tr16(r);
      for(int k=0;k<16;k++) _mm_storeu_si128((__m128i*)(rows+(i0+k)*CS+d0),r[k]); } }
  for(size_t i=full;i<nb;i++) for(int d=0;d<CS;d++){ uint8_t x=t[(size_t)d*nb+i]; if(z) x=unzz(x); rows[i*CS+d]=(uint8_t)(x+md[d]); }
}
#ifndef NO_MAIN
int main(int argc,char**argv){
  int fd=open(argv[1],O_RDONLY); struct stat st; fstat(fd,&st);
  M=mmap(0,st.st_size,PROT_READ,MAP_SHARED,fd,0);
  size_t B=atoi(argv[2]); int stride=atoi(argv[3]); int reps=argc>5?atoi(argv[5]):3;
  const uint8_t *il=memmem(M,st.st_size,"ilar",4); nl=*(uint64_t*)(il+4); if(memcmp(il+20,"full",4)){fprintf(stderr,"not full\n");return 1;}
  sizes=malloc(8*nl); memcpy(sizes,il+32,8*nl); offs=malloc(8*nl); uint64_t pos=(il-M)+32+8*nl;
  for(uint64_t l=0;l<nl;l++){ offs[l]=pos; pos+=sizes[l]*(CS+8);} if(pos!=(uint64_t)st.st_size){fprintf(stderr,"size mismatch\n");return 1;}
  med=malloc(nl*CS);
  // blocks
  size_t nblk=0, cap=0; Blk *bl=0; size_t total=0;
  for(uint64_t l=0;l<nl;l+=stride){ median(M+offs[l],sizes[l],med+l*CS);
    size_t bs=B?B:sizes[l]; for(size_t s=0;s<sizes[l];s+=bs){ if(nblk==cap){cap=cap?2*cap:1024;bl=realloc(bl,cap*sizeof(Blk));}
      bl[nblk].list=l; bl[nblk].start=s; bl[nblk].n=(sizes[l]-s<bs)?sizes[l]-s:bs; total+=bl[nblk].n*CS; nblk++; } }
  size_t maxn=0; for(size_t i=0;i<nblk;i++) if(bl[i].n>maxn) maxn=bl[i].n;
  uint8_t *tb=malloc(maxn*CS), *tz=malloc(maxn*CS), *db=malloc(maxn*CS), *rows=malloc(maxn*CS);
  size_t ccap=ZSTD_compressBound(maxn*CS)+maxn*CS/2+65536; { size_t rb=rans_compress_bound_4x16(maxn*CS,1|RANS_ORDER_X32); if(rb>ccap) ccap=rb; }
  char *list=strdup(argv[4]);
  printf("{\"block\":%zu,\"stride\":%d,\"lists\":%lu,\"blocks\":%zu,\"code_bytes\":%zu,\"codecs\":{", B, stride, (unsigned long)((nl+stride-1)/stride), nblk, total);
  int first=1;
  for(char *tok=strtok(list,","); tok; tok=strtok(0,",")){
    int c=-1; for(int k=0;k<12;k++) if(!strcmp(tok,names[k])) c=k; if(c<0){fprintf(stderr,"codec?\n");return 1;}
    size_t csum=0; double tenc0=now();
    for(size_t i=0;i<nblk;i++){ const uint8_t *src=M+offs[bl[i].list]+(size_t)bl[i].start*CS; size_t nb=bl[i].n; const uint8_t *md=med+bl[i].list*CS;
      for(size_t r=0;r<nb;r++) for(int d=0;d<CS;d++){ uint8_t x=(uint8_t)(src[r*CS+d]-md[d]); tb[d*nb+r]=x; tz[d*nb+r]=zz(x);} 
      uint8_t *cb=malloc(ccap); size_t cl=enc(c,isz(c)?tz:tb,nb*CS,cb,ccap); bl[i].comp=realloc(cb,cl?cl:1); bl[i].clen=cl; csum+=cl+(B?0:0); }
    double tenc=now()-tenc0;
    // verify + time
    double best_dec=1e9,best_all=1e9;
    for(int rep=0;rep<reps;rep++){ double t0=now(), tdec=0;
      for(size_t i=0;i<nblk;i++){ size_t nb=bl[i].n; double a=now(); dec(c,bl[i].comp,bl[i].clen,db,nb*CS); tdec+=now()-a;
        post(db,nb,med+bl[i].list*CS,rows,isz(c));
        if(rep==0 && memcmp(rows,M+offs[bl[i].list]+(size_t)bl[i].start*CS,nb*CS)){fprintf(stderr,"MISMATCH %s blk %zu\n",tok,i);return 2;} }
      double tall=now()-t0; if(tdec<best_dec)best_dec=tdec; if(tall<best_all)best_all=tall; }
    printf("%s\"%s\":{\"bytes\":%zu,\"ratio\":%.4f,\"enc_MBps\":%.0f,\"dec_MBps\":%.0f,\"dec_post_MBps\":%.0f,\"identical\":true}", first?"":",", tok, csum, (double)csum/total, total/1e6/tenc, total/1e6/best_dec, total/1e6/best_all);
    first=0; fflush(stdout);
    for(size_t i=0;i<nblk;i++) free(bl[i].comp);
  }
  printf("}}\n"); return 0;
}
#endif
