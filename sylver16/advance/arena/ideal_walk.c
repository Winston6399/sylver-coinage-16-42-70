/* Enumerate normalized ideal gap masks in increasing integer order.
   pred[d] contains d and all positive old gaps d-z for z in the half. */
typedef unsigned long long Word;
typedef unsigned int Count;
#include "sparse.h"
#ifdef _WIN32
#define EXPORT __declspec(dllexport)
#else
#define EXPORT
#endif

#ifdef LAYER_COLUMNS
static Count wide_descend(const GapWord *pred, GapWord unset, GapWord forced, Word *dest) {
    if (!unset) {
        if (dest) *dest=pack_gaps(forced);
        return 1;
    }
    unsigned pos=last_gap(unset);
    Count low=wide_descend(pred,unset ^ ((GapWord)1<<pos),forced,dest);
    return low+wide_descend(pred,unset & ~pred[pos],forced | pred[pos],dest ? dest+low : dest);
}
EXPORT Count walk(Word key, Word *out) {
    GapWord h=expand_key(key),pred[GAP_WIDTH];
    for (GapWord b=h;b;b&=b-1) {
        unsigned pos=first_gap(b);
        GapWord forced=0;
        for (GapWord lower=h;lower;lower&=lower-1) {
            unsigned v=first_gap(lower);
            if (v>pos) break;
            if (!(h>>(pos-v)&1)) forced |= (GapWord)1<<v;
        }
        pred[pos]=forced;
    }
    return wide_descend(pred,h,0,out);
}
#else
static Count descend(const Word *pred, Word unset, Word forced, Word *dest) {
    if (!unset) {
        if (dest) *dest=forced;
        return 1;
    }
    unsigned top=63-(unsigned)__builtin_clzll(unset);
    Word bit=(Word)1<<top;
    Count low=descend(pred,unset ^ bit,forced,dest);
    return low+descend(pred,unset & ~pred[top],forced | pred[top],dest ? dest+low : dest);
}

EXPORT Count walk(Word h, Word *out) {
    Word pred[64];
    GapWord raw=expand_key(h);
    Word bits=h;
    while(bits) {
        unsigned d=(unsigned)__builtin_ctzll(bits);
        unsigned pos=first_gap(expand_key((Word)1<<d));
        Word down=0;
        for(Word lower=h; lower;lower&=lower-1) {
            unsigned v=(unsigned)__builtin_ctzll(lower);
            if(v>d) break;
            unsigned at=first_gap(expand_key((Word)1<<v));
            if (!(raw>>(pos-at) & 1)) down |= (Word)1<<v;
        }
        pred[d]=down;
        bits &= bits-1;
    }
    return descend(pred,h,0,out);
}


#endif
