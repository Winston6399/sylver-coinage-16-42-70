/* All H and I contain zero in their represented sets and are stable under
   addition of 8. Encode the largest gap of each nonempty residue column
   in decreasing order, padding with zeros to seven bytes. Equal leading
   endpoints cancel whole columns. The first unequal endpoint is thus the
   greatest differing gap: sorting these keys preserves ordinary mask order. */
#ifdef LONG_COLUMNS
#define WIDTH 512
#define FIELD 9
#else
#define WIDTH 256
#define FIELD 8
#endif
typedef unsigned _BitInt(WIDTH) W;
static W columns[WIDTH];
API D set_column_domain(void) {
    columns[0]=0;
    for(D j=1;j<WIDTH;j++)
        columns[j]=((W)1<<j) | (j>=8 ? columns[j-8] : 0);
    return WIDTH;
}
static D low(W w) {
    for(D k=0;k<WIDTH/64;k++) {
        U lane=(U)(w>>(64*k));
        if(lane)return 64*k+__builtin_ctzll(lane);
    }
    return 0;
}
static D radius(W w) {
    for(D k=WIDTH/64;k>0;k--) {
        U lane=(U)(w>>(64*(k-1)));
        if(lane)return 64*k-1-__builtin_clzll(lane);
    }
    return 0;
}
static U compress(W w) {
    W ends=w & ~(w>>8);
    U key=0;
    D shift=0;
    while(ends) {
        key|=(U)low(ends)<<shift;
        shift+=FIELD;
        ends&=ends-1;
    }
    return key<<(7*FIELD-shift);
}
static W expand(U key) {
    W w=0;
    for(D shift=6*FIELD;;shift-=FIELD) {
        D e=(D)(key>>shift)&(WIDTH-1);
        if(!e)break;
        w|=columns[e];
        if(!shift)break;
    }
    return w;
}
