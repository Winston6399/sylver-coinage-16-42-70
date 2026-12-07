#ifndef SYLVER_ARENA_SPARSE_H
#define SYLVER_ARENA_SPARSE_H
/* The bits retained are the gaps of the original half-semigroup.
   All successor gap sets and ideal gap sets are subsets of this domain. */
typedef unsigned long long KeyWord;
#ifdef LAYER_COLUMNS
#include "layer_columns.h"
#elif defined(SPARSE)
typedef unsigned __int128 GapWord;
#define GAP_WIDTH 128
extern KeyWord domain0,domain1;
extern unsigned low_count;
static inline GapWord expand_key(KeyWord k) {
    return ((GapWord)__builtin_ia32_pdep_di(k>>low_count,domain1)<<64)
         | __builtin_ia32_pdep_di(k,domain0);
}
static inline KeyWord pack_gaps(GapWord h) {
    return (__builtin_ia32_pext_di((KeyWord)(h>>64),domain1)<<low_count)
         | __builtin_ia32_pext_di((KeyWord)h,domain0);
}
static inline unsigned first_gap(GapWord h) {
    return (KeyWord)h ? __builtin_ctzll((KeyWord)h) : 64+__builtin_ctzll((KeyWord)(h>>64));
}
static inline unsigned gap_count(GapWord h) {
    return __builtin_popcountll((KeyWord)h)+__builtin_popcountll((KeyWord)(h>>64));
}
static inline unsigned last_gap(GapWord h) {
    KeyWord high=(KeyWord)(h>>64);
    return high ? 127-__builtin_clzll(high) : (h ? 63-__builtin_clzll((KeyWord)h) : 0);
}
#else
typedef KeyWord GapWord;
#define GAP_WIDTH 64
static inline GapWord expand_key(KeyWord k) {return k;}
static inline KeyWord pack_gaps(GapWord h) {return h;}
static inline unsigned first_gap(GapWord h) {return __builtin_ctzll(h);}
static inline unsigned gap_count(GapWord h) {return __builtin_popcountll(h);}
static inline unsigned last_gap(GapWord h) {return h ? 63-__builtin_clzll(h) : 0;}
#endif
#endif
