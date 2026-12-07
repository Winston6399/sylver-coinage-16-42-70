#define GAP_WIDTH 256
typedef unsigned _BitInt(GAP_WIDTH) GapWord;
extern GapWord layer_column[8][33];
static inline unsigned first_gap(GapWord w) {
    for (unsigned j=0;j<4;j++) {
        KeyWord v=(KeyWord)(w>>(64*j));
        if (v) return 64*j+__builtin_ctzll(v);
    }
    return 0;
}
static inline unsigned last_gap(GapWord w) {
    for (unsigned j=4;j>0;j--) {
        KeyWord v=(KeyWord)(w>>(64*(j-1)));
        if (v) return 64*j-1-__builtin_clzll(v);
    }
    return 0;
}
static inline unsigned gap_count(GapWord w) {
    unsigned n=0;
    for (unsigned j=0;j<4;j++) n+=__builtin_popcountll((KeyWord)(w>>(64*j)));
    return n;
}
/* Each byte counts the gap prefix of one nonzero residue modulo eight. */
static inline GapWord expand_key(KeyWord k) {
    GapWord w=0;
    for (unsigned r=1;r<8;r++,k>>=8) w|=layer_column[r][k&255];
    return w;
}
static inline KeyWord pack_gaps(GapWord w) {
    KeyWord k=0;
    for (GapWord ends=w & ~(w>>8); ends; ends&=ends-1) {
        unsigned pos=first_gap(ends);
        k |= (KeyWord)(pos/8+1) << (8*((pos%8)-1));
    }
    return k;
}
