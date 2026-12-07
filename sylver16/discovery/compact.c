/* Root-specific 64-bit cache keys. Requires Clang, SSE4.1 and BMI2. */
typedef unsigned long long u64;
typedef unsigned char bytes __attribute__((vector_size(16)));
typedef char chars __attribute__((vector_size(16)));
typedef long long lanes __attribute__((vector_size(16)));
#ifdef _WIN32
#define API __declspec(dllexport)
#else
#define API
#endif
#define SAME(a,b) (__builtin_ia32_pmovmskb128((chars)((a)==(b)))==65535)
#define MASK(a) __builtin_ia32_pmovmskb128((chars)(a))
#ifdef G4KEY
#define LEVELS 127
#else
#define LEVELS 34
#endif
#define MOVE_BOUND (16*LEVELS)
static bytes rotate[MOVE_BOUND], increase[MOVE_BOUND];
static u64 *keys, mask, count, limit;
static unsigned short *answers;
static u64 *cold, cmask, cold_used;
API void setup_cold(u64 *k,u64 slots) {cold=k;cmask=slots-1;cold_used=0;}
static unsigned short hint[MOVE_BOUND+1][16];
API int DllMain(void *module, unsigned reason, void *reserved) {return 1;}
API void setup(u64 *k, unsigned short *v, u64 slots) {
    keys=k; answers=v; mask=slots-1;
    for(int m=0; m<MOVE_BOUND; ++m) for (int i=0; i<16; ++i) {
        rotate[m][i]=(i-m)&15;
        increase[m][i]=(m>>4)+(i<(m&15));
    }
}
API void reset_work(u64 budget) {count=0;limit=budget;}
API u64 work(void) {return count;}
static inline bytes adjoin(bytes b,int m) {
    while ((m&15)!=0 && m<MOVE_BOUND) {
        bytes shifted=(bytes)__builtin_ia32_pshufb128((chars)b,(chars)rotate[m])+increase[m];
        bytes next=__builtin_elementwise_min(b,shifted);
        if(SAME(next,b)) break;
        b=next;
        m*=2;
    }
    return b;
}
static u64 extract_low, extract_high;
static unsigned low_width;
static bytes root_max;

API int shape(const unsigned char *maxima) {
    u64 fields[2] = {0,0};
    unsigned width = 0;
    for (int i = 0; i < 16; ++i) {
        unsigned n = maxima[i];
        if (n > LEVELS || (i == 0 && n != 0)) return 0;
        root_max[i] = n;
        unsigned bits = n ? 32u - __builtin_clz(n) : 0;
        fields[i / 8] |= ((1ULL << bits) - 1) << (8 * (i % 8));
        width += bits;
        if (i == 7) low_width = width;
    }
#ifdef G4KEY
    if(maxima[4]>1 || maxima[12]>1) return 0; /* Require both 20 and 28. */
    return 60;
#else
    if (width > 64 || low_width >= 64) return 0;
    extract_low = fields[0];
    extract_high = fields[1];
    return (int)width;
#endif
}
static inline u64 pack(bytes b) {
#ifdef G4KEY
    /* Within each mod-4 class, stepping between any two mod-16 columns
       costs at most 40, using 20, 28 or 40. Their heights differ by at
       most three in either direction. The three nonzero base residues
       cost 24 bits and the twelve signed differences cost 36 bits. */
    const chars bases={0,1,2,3,0,1,2,3,0,1,2,3,0,1,2,3};
    lanes d=(lanes)(b-(bytes)__builtin_ia32_pshufb128((chars)b,bases)+3);
    u64 base=((u64)((lanes)b)[0]>>8)&0xffffff;
    return base | (__builtin_ia32_pext_di((u64)d[0],0x0707070700000000ULL)<<24) |
           (__builtin_ia32_pext_di((u64)d[1],0x0707070707070707ULL)<<36);
#else
    lanes pair = (lanes)b;
    return __builtin_ia32_pext_di((u64)pair[0], extract_low) |
           (__builtin_ia32_pext_di((u64)pair[1], extract_high) << low_width);
#endif
}
#ifdef G4KEY
API int fixed_g4_width(void) { return 60; }
#endif
static inline u64 hash(u64 key) {
    key^=key>>31; key*=0x9e3779b185ebca87ULL; key^=key>>27;
    key*=0xbf58476d1ce4e5b9ULL; return key^(key>>32);
}
static inline int member(u64 key, u64 hashkey) {
    u64 slot=hashkey&cmask;
    for(;;) {
        if(cold[slot]==key)return 1;
        if(cold[slot]==0)return 0;
        slot=(slot+1)&cmask;
    }
    return 0;
}
/* Import checked 4-bit height vectors for another position containing 16.
   Only descendants of this root fit the active layout. Used for discovery. */
API u64 seed_nibbles(const u64 *data, u64 records) {
    for(u64 n=0; n<records; n++) {
        bytes b;
        for(int r=0; r<16; r++)
            b[r] = (data[n] >> (8*(r%8)+4*(r/8))) & 15;
        if(MASK(b>root_max) || b[0] || cold_used >= cmask-cmask/4) continue;
        u64 k=pack(b), slot=hash(k)&cmask;
        if(!k) continue;
        while(cold[slot] && cold[slot]!=k) slot=(slot+1)&cmask;
        if(!cold[slot]) { cold[slot]=k; ++cold_used; }
    }
    return cold_used;
}
static inline int outcome(bytes b) {
    if (!b[2] || !b[3]) return !b[2] ? (b[3] ? 3 : 0) : 2;
    lanes totals=__builtin_ia32_psadbw128((chars)b,(chars){0});
    int genus=(int)(totals[0]+totals[1]);
    int f=genus*2-1;
    if(b[f&15]>(f>>4) || b[(f-1)&15]>((f-1)>>4)) return 65535; /* irreducible N */
    u64 key=pack(b);
    u64 h=hash(key);
    if(member(key,h))return 0;
    u64 start=h&mask, slot=start;
    for(int i=0;i<3;++i) {
        slot=(start+i)&mask;
        if(keys[slot]==key) return answers[slot];
        if(keys[slot]==0) break;
    }
    if (++count>limit) return -1;
    int tag=(b[1]+b[5]+b[9]+b[13])&15;
    int choice=hint[genus][tag];
    int winning=0;
    if (choice && b[choice&15]>(choice>>4)) {
        int ch=outcome(adjoin(b,choice));
        if (ch<0) return -1;
        if (!ch) winning=choice;
    }
    for(int phase=0;phase<2&&!winning;++phase)
    for(int level=0;level<LEVELS&&!winning;++level) {
        int possible=MASK(b>(unsigned char)level);
        if(!possible) break;
        if(level==0) possible &= ~15;
        while(possible) {
            int m=16*level+__builtin_ctz(possible);
            possible&=possible-1;
            if(m==choice)continue;
            bytes next=adjoin(b,m);
            int ch;
            if(phase==0) {
                u64 child_key=pack(next);
                ch=!member(child_key,hash(child_key));
            } else ch=outcome(next);
            if(ch<0)return -1;
            if(!ch) { winning=m; hint[genus][tag]=m; break; }
        }
    }
    if(!winning) {
        u64 c=h&cmask;
        while(cold[c] && cold[c]!=key)c=(c+1)&cmask;
        if(!cold[c]) {
            if(cold_used >= cmask - cmask/4) return -1;
            cold[c]=key;
            ++cold_used;
        }
    } else {
        keys[slot]=key;
        answers[slot]=winning;
    }
    return winning;
}
API int evaluate(const unsigned char *counts) {
    bytes b;
    for(int i=0;i<16;++i) b[i]=counts[i];
    if(MASK(b>root_max)) return -2;
    return outcome(b);
}


