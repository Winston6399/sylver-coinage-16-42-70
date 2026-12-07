/* Exact game evaluation by even semigroup first, then least odd anchor.
   A bit in H or I denotes a gap. No external outcome labels are read. */
typedef unsigned long long U;
typedef unsigned int D;
#ifdef _WIN32
#define API __declspec(dllexport)
int DllMain(void *h, unsigned reason, void *unused) { return 1; }
#else
#define API
#endif

typedef struct {
    U h, *ideals;
    D size, mask, *index, first_win;
    unsigned char **rows;
} Group;

#if defined(COLUMNS)
#include "columns.h"
#elif defined(WIDE)
typedef unsigned __int128 W;
#define WIDTH 128
static U domain_low,domain_high;
static D split;
API D set_domain(U lo,U hi) {
    domain_low=lo;domain_high=hi;split=__builtin_popcountll(lo);
    return split+__builtin_popcountll(hi)<=63 ? WIDTH : 0;
}
static W expand(U key) {
    return ((W)__builtin_ia32_pdep_di(key>>split,domain_high)<<64) |
           __builtin_ia32_pdep_di(key,domain_low);
}
static U compress(W w) {
    return __builtin_ia32_pext_di((U)w,domain_low) |
           (__builtin_ia32_pext_di((U)(w>>64),domain_high)<<split);
}
static D low(W w) {return (U)w ? __builtin_ctzll((U)w) : 64+__builtin_ctzll((U)(w>>64));}
static D radius(W w) {
    U hi=(U)(w>>64);
    return hi ? 127-__builtin_clzll(hi) : (w ? 63-__builtin_clzll((U)w) : 0);
}
#else
typedef U W;
#define WIDTH 64
API D set_domain(U lo,U hi) {return hi ? 0 : WIDTH;}
static W expand(U key) {return key;}
static U compress(W w) {return w;}
static D low(W x) {return (D)__builtin_ctzll(x);}
static D radius(W h) {return h ? 63-(D)__builtin_clzll(h) : 0;}
#endif
static W translate(W gaps,D d) { return d<WIDTH ? ~((~gaps)<<d) : ~(W)0; }
static W multiples(W g,D z) {
    for (; z<WIDTH && (g>>z); z*=2) g &= translate(g,z);
    return g;
}

/* Choose minimal generators of I outside H in increasing order. */
static D ideals_from(W h,W i,W available,U *out) {
    D count=1;
    if(out) *out=compress(i);
    while(available) {
        D v=low(available);
        available &= available-1;
        W child=i & translate(h,v);
        count+=ideals_from(h,child,available&child,out ? out+count : out);
    }
    return count;
}
API D get_ideals(U key,U *out) {W h=expand(key);return ideals_from(h,h,h,out);}

static D bucket(Group *g,U key) {
    U a=key^(key>>31);
    a*=0x94d049bb133111ebULL;
    D j=(D)(a^(a>>32))&g->mask;
    while(g->index[j] && g->ideals[g->index[j]-1]!=key) j=(j+1)&g->mask;
    return j;
}
API void index_group(Group *g) {
    for(D j=0;j<g->size;j++) g->index[bucket(g,g->ideals[j])]=j+1;
}
static Group *find(Group *groups,D end,U h) {
    D lo=0,hi=end;
    while(lo<hi) {
        D m=lo+(hi-lo)/2;
        if(groups[m].h<h) lo=m+1; else hi=m;
    }
    return &groups[lo];
}
static int outcome(Group *g,W i,D t) {
    unsigned char *row=g->rows[t/2];
    if(!row) return 0;
    D j=g->index[bucket(g,compress(i))];
    if(!j) return -1;
    --j;
    return (row[j/8]>>(j%8))&1;
}
/* S+Nz=(S+2Nz) union (z+S+2Nz). The first step independently
   closes each parity under translation by z in the half coordinates. */
static int odd(Group *groups,D k,Group *g,W h,W i,D t,D z) {
    W hz=multiples(h,z), iz=multiples(i,z);
    W nh=hz & translate(iz,(t+z)/2);
    W ni=t<z ? iz & translate(hz,(z-t)/2) : hz & translate(iz,(t-z)/2);
    Group *child=g;
    if(nh!=h) {
        U key=compress(nh);
        child=find(groups,k,key);
        if(child->h!=key) return -1;
    }
    return outcome(child,ni,t<z?t:z);
}
static int valid(W h,W i,D t) {
    /* No sum of two represented odd numbers may land on an even gap. */
    W target=t<WIDTH ? h>>t : 0;
    for(;target;target&=target-1) {
        D n=low(target);
        for(D a=0;a<=n/2;a++) if(!((i>>a | i>>(n-a))&1)) return 0;
    }
    return 1;
}
/* The current group, all its smaller half-semigroups, and all smaller
   anchors have already been indexed. Numeric order of ideal masks is
   topological for same-half, same-anchor options. */
API int compute_row(Group *groups,D k,D t) {
    Group *g=groups+k;
    W h=expand(g->h);
    D r=radius(h),win=g->first_win;
    W target=win ? multiples(h,win) : h;
    if(win && t>win+2*radius(target)) return 0;
    unsigned char *row=g->rows[t/2];
    /* One serial row evaluator per loaded domain. Keep the two work lists
       off the stack in the 256-column-index build. */
    static Group *evens[WIDTH];
    static D earlier[WIDTH];
    D earlier_count=0;
    for(D d=1;d<=r && 2*d+5<=t;d++) {
        D z=t-2*d;
        if(z<=r || g->rows[z/2]) earlier[earlier_count++]=d;
    }
    W candidates=0;
    for(W b=h&~(W)2;b;b&=b-1) {
        D v=low(b);
        U nh=compress(multiples(h,v));
        Group *child=find(groups,k,nh);
        if(child->h!=nh)return -1;
        if(child->rows[t/2]) {evens[v]=child; candidates|=(W)1<<v;}
    }
    D n=0;
    if(t<WIDTH && ((h>>t)&1)) goto record;
    for(D j=0;j<g->size;j++) {
        W i=expand(g->ideals[j]);
        if(win && t>win && !((target>>((t-win)/2)) & ~i))continue;
        if(t<=r && !valid(h,i,t))continue;
        int won=0;
        if(t==3 || !h) won=!(t==3 && !h);
        else {
            for(W b=candidates;b && !won;b&=b-1) {
                D v=low(b);
                won=outcome(evens[v],multiples(i,v),t);
            }
            if(t>r) {
                /* No larger odd can change H. Every P in this growing
                   row has already been encountered in numeric ideal order. */
                if(n) for(W b=i;b && !won;b&=b-1)
                    won=outcome(g,i & translate(h,low(b)),t);
            } else for(W b=i;b && !won;b&=b-1) won=odd(groups,k,g,h,i,t,t+2*low(b));
            /* Earlier z with t-z>2r give the pure root at z, independent
               of this ideal. An earlier pure P hit already pruned this row. */
            for(D a=0;a<earlier_count && !won;a++) {
                D d=earlier[a],z=t-2*d;
                won=z>r ? outcome(g,h & translate(i,d),z) : odd(groups,k,g,h,i,t,z);
            }
        }
        if(won<0)return -2;
        if(!won) {row[j/8]|=1U<<(j%8);n++;}
    }
record:
    if(!win) {
        W hz=multiples(h,t);
        U key=compress(hz);
        Group *dest=hz==h ? g : find(groups,k,key);
        if(dest->h!=key) return -3;
        int pure=outcome(dest,hz,t);
        if(pure<0)return -4;
        if(pure)g->first_win=t;
    }
    return (int)n;
}
