/* P-only hint checker for finite positions containing 16 with F <= 239.
   Compile with Clang on x86-64, -O3 -mssse3. verify_cold.py supplies storage.
   States store absolute Apéry minima (not gap counts). A hash hit on an
   unverified P hint only starts a proof. All required P nodes are discharged
   by universal descent; N nodes are discharged by theorem or a verified P.
*/
typedef unsigned long long u64;
typedef unsigned char row __attribute__((vector_size(16)));
typedef char signed_row __attribute__((vector_size(16)));
typedef long long wide __attribute__((vector_size(16)));
#ifdef _WIN32
#define API __declspec(dllexport)
#else
#define API
#endif
static u64 *table, *proved_n, table_mask, n_mask, counts[6];
static row rotate_by[16];

static u64 mix(u64 x) {
    x ^= x >> 30; x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27; x *= 0x94d049bb133111ebULL;
    return x ^ (x >> 31);
}
static int mask_of(row flags) {
    return __builtin_ia32_pmovmskb128((signed_row)flags);
}
static u64 key_of(row w) {
    wide two = (wide)(w & (unsigned char)240);
    return ((u64)two[0] >> 4) | (u64)two[1];
}
static row decode(u64 k) {
    row w;
    for(int i=0;i<16;i++) {
        int shift=8*(i%8)+4*(i/8);
        w[i]=i+16*((k>>shift)&15);
    }
    return w;
}
/* The minima of the old monoid and its translate by n are combined;
   repeating with 2n,4n,... accounts for every coefficient of this move.
   A translate by a multiple of 16 cannot improve a minimum. Saturated
   sums are harmless since each old minimum is at most 255. */
static row add_move(row w, int n) {
    while(n<256 && (n&15)) {
        row t=(row)__builtin_ia32_pshufb128((signed_row)w,(signed_row)rotate_by[n&15]);
        t=__builtin_elementwise_add_sat(t, (row){0}+(unsigned char)n);
        row next=__builtin_elementwise_min(w,t);
        if(mask_of(next==w)==65535)break;
        w=next; n*=2;
    }
    return w;
}
API u64 transition(u64 key,int move) {return key_of(add_move(decode(key),move));}
API void initialize(u64 *ps,u64 size,u64 *ns,u64 nsize) {
    table=ps;table_mask=size-1;proved_n=ns;n_mask=nsize-1;
    for(int i=0;i<16;i++){
        for(int d=0;d<16;d++)rotate_by[d][i]=(i-d)&15;
    }
    for(int i=0;i<6;i++)counts[i]=0;
}
/* At least one slot is empty (enforced by caller). Low nibble, the
   count of gaps in residue 0, is zero and holds the verification label. */
static u64 locate(u64 k) {
    u64 i=mix(k)&table_mask;
    while(table[i] && (table[i]&~15ULL)!=k)i=(i+1)&table_mask;
    return i;
}
API int load_hints(const unsigned char *src,u64 size) {
    if(size%8 || size/8>=table_mask)return 0;
    for(u64 pos=0;pos<size;pos+=8){
        u64 k=0;
        for(int j=0;j<8;j++)k|=(u64)src[pos+j]<<(8*j);
        if(!k || (k&15))return 0;
        table[locate(k)]=k;
    }
    return 1;
}
/* 0 = P terminal, 1 = N theorem, 2 = search required.
   If 2 or 3 is generated then the other, if missing, wins immediately.
   Otherwise write g for the genus. Pairing t with F-t gives F<=2g-1.
   A gap at 2g-1 or 2g-2 forces symmetry or pseudo-symmetry. In the
   latter case the only gap without a represented complement is F/2,
   and its double is F. Both cases are nonterminal unique enders. */
static int elementary(row w) {
    int has2=w[2]==2,has3=w[3]==3;
    if(has2 || has3)return has2 && has3 ? 0 : 1;
    row heights=w>>4;
    wide t=__builtin_ia32_psadbw128((signed_row)heights,(signed_row){0});
    int f=2*(int)(t[0]+t[1])-1;
    if(w[f&15]>f || w[(f-1)&15]>f-1)return 1;
    return 2;
}
static int prove_p(row w,u64 slot);
static int prove_n(row w) {
    int leaf=elementary(w);
    if(leaf!=2)return leaf==1;
    u64 key=key_of(w),slot=mix(key)&n_mask;
    if(proved_n[slot]==key)return 1;
    counts[1]++;
    row heights=w>>4;
    for(int level=0;level<15;level++) {
        unsigned legal=mask_of(heights>(unsigned char)level);
        if(!legal)break;
        if(!level)legal &= ~15U; /* Both 2 and 3 are gaps: each loses to the other. */
        while(legal) {
            int n=16*level+__builtin_ctz(legal);legal&=legal-1;
            row child=add_move(w,n);u64 p=key_of(child);
            u64 i=locate(p);
            if(table[i] && prove_p(child,i)) {
                proved_n[slot]=key;
                return 1;
            }
        }
    }
    counts[2]++;
    if(!counts[3])counts[3]=key;
    return 0;
}
static int prove_p(row w,u64 slot) {
    u64 entry=table[slot];
    if((entry&15)==1)return 1;
    if((entry&15)==2)return 0;
    int leaf=elementary(w),ok=(leaf!=1);
    if(leaf==2) {
        /* Only 2 and 3 are omitted. Both are then legal, and either
           permits the other, leaving the terminal position. All
           recursive edges adjoin a gap and hence strictly lower genus. */
        row heights=w>>4;
        for(int level=0;level<15 && ok;level++) {
            unsigned legal=mask_of(heights>(unsigned char)level);
            if(!legal)break;
            if(!level)legal &= ~15U;
            while(legal && ok) {
                int n=16*level+__builtin_ctz(legal);legal&=legal-1;
                ok=prove_n(add_move(w,n));
            }
        }
    }
    if(ok)counts[0]++;
    table[slot]=entry|(ok?1ULL:2ULL);
    return ok;
}
API int check_root(u64 key) {
    if(!key || (key&15))return 0;
    row w=decode(key);int leaf=elementary(w);
    if(leaf!=2)return leaf==0;
    u64 i=locate(key);
    if(table[i])return prove_p(w,i);
    /* Optional root need not occur among the hints. All outgoing
       edges are still checked before returning success. */
    row h=w>>4;
    for(int l=0;l<15;l++) {
        unsigned leg=mask_of(h>(unsigned char)l);
        if(!leg)break;
        if(!l)leg&=~15U;
        while(leg){
            int n=16*l+__builtin_ctz(leg);leg&=leg-1;
            if(!prove_n(add_move(w,n)))return 0;
        }
    }
    return 1;
}
API u64 statistic(int i) {return i>=0&&i<6?counts[i]:0;}
