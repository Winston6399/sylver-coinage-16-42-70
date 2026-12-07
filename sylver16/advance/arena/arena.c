/* Packed variant of ../theory/period/layers.c for the original fifth-move rows. */
typedef unsigned long long U;
typedef unsigned int D;
#include "sparse.h"
#ifdef _WIN32
#define API __declspec(dllexport)
#else
#define API
#endif

typedef struct {
    const U *halves, *ideals;
    const D *offset;
    D *table, *roots, *earliest, *even_next, *active;
    const D *hash_base;
    unsigned char *layers;
    D groups, states, mask, radius;
    const D *imported;
} Data;

#ifdef LAYER_COLUMNS
GapWord layer_column[8][33];
API D set_layer_columns(void) {
    for (D r=1;r<8;r++) for (D n=1;n<=32;n++)
        layer_column[r][n]=layer_column[r][n-1] | ((GapWord)1 << (r+8*(n-1)));
    return GAP_WIDTH;
}
#elif defined(SPARSE)
U domain0,domain1;
D low_count;
API D set_shape(U lo,U hi) {
    domain0=lo;domain1=hi;low_count=__builtin_popcountll(lo);
    return low_count+__builtin_popcountll(hi)<=63 ? GAP_WIDTH : 0;
}
#else
API D set_shape(U lo,U hi) {return hi ? 0 : GAP_WIDTH;}
#endif

static unsigned char *layer(Data *a,D t) {
    return a->layers+((t/2)%(a->radius+1))*(U)((a->states+3)/4);
}
static D get(const unsigned char *row,D j) {
#ifdef THREADED
    return (__atomic_load_n(row+j/4,__ATOMIC_RELAXED)>>(2*(j%4)))&3;
#else
    return (row[j/4]>>(2*(j%4)))&3;
#endif
}
static void put(unsigned char *row,D j,D x) {
    D shift=2*(j%4);
#ifdef THREADED
    /* Two independent groups can share one packed byte. */
    unsigned char *dst=row+j/4;
    unsigned char old=__atomic_load_n(dst,__ATOMIC_RELAXED),next;
    do {next=(old&~(3u<<shift))|(x<<shift);}
    while(!__atomic_compare_exchange_n(dst,&old,next,1,__ATOMIC_RELAXED,__ATOMIC_RELAXED));
#else
    row[j/4]=(unsigned char)((row[j/4]&~(3u<<shift))|(x<<shift));
#endif
}
/* A half whose entire row has one label needs no per-ideal lookup. */
static void fill_labels(unsigned char *row,D first,D end,D value) {
    while(first<end && first%4) put(row,first++,value);
    unsigned char byte=(unsigned char)(value*85);
    for(;end-first>=4;first+=4) row[first/4]=byte;
    while(first<end) put(row,first++,value);
}

static GapWord close_gaps(GapWord g, D v) {
    for (; v < GAP_WIDTH && (g >> v); v *= 2)
        g &= (g << v) | (((GapWord)1 << v)-1);
    return g;
}
static U mixing(U z) {
    z ^= z >> 30; z *= 0xbf58476d1ce4e5b9ULL;
    z ^= z >> 27; z *= 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}
static D slot(Data *a, D k, U i) {
    D base=a->hash_base[k];
    D mask=a->hash_base[k+1]-base-1;
    D h=(D)mixing(i)&mask;
    while(a->table[base+h]) {
        D j=a->table[base+h]-1;
        if(a->ideals[j]==i) break;
        h=(h+1)&mask;
    }
    return base+h;
}
/* Sorted by number of gaps, then by gap mask. */
static D group_id(Data *a,GapWord gaps) {
    D l=0, r=a->groups, g=gap_count(gaps);
    while(l<r) {
        D m=l+(r-l)/2;
        GapWord v=expand_key(a->halves[m]);
        D t=gap_count(v);
        if(t<g || (t==g && v<gaps)) l=m+1;
        else r=m;
    }
    return l;
}
static D *active_at(Data *a,D t) {
    return a->active+((t/2)%(a->radius+1))*(U)a->groups;
}
/* The same (half, ideal, least odd) has the same outcome in every arena.
   A source group and destination group enumerate their ideals identically. */
API void import_layer(Data *a,D t,const unsigned char *source,const D *offset) {
    unsigned char *dest=layer(a,t);
    D *activity=active_at(a,t);
    for(D k=0;k<a->groups;k++) {
        if(!a->imported[k]) continue;
        D start=offset[a->imported[k]-1],total=0;
        for(D j=a->offset[k];j<a->offset[k+1];j++) {
            D value=get(source,start+j-a->offset[k]);
            put(dest,j,value);
            total+=value==1;
        }
        activity[k]=total;
    }
}
static D index_at(Data *a,D k,GapWord i) {
    return a->table[slot(a,k,pack_gaps(i))]-1;
}
static int admissible(Data *a,GapWord h,GapWord i,D t) {
    for (D z=t; z<=a->radius; z++) {
        if (!(i & ((GapWord)1<<(z-t))) && (h & ((~i)<<z))) return 0;
    }
    return 1;
}
/* Extend 2H union (t+2I) by the odd z.  Return 1 for a P option. */
static int odd_child(Data *a,D k,GapWord h,GapWord i,D t,D z,D d) {
    GapWord h2=close_gaps(h,z);
    D s=(t+z)/2;
    if(s<=a->radius) {
        GapWord extra=(h2>>s)&~i;
        for(;extra;extra&=extra-1) h2=close_gaps(h2,s+first_gap(extra));
    }
    D k2=h2==h ? k : group_id(a,h2);
    D n=z>t?t:z;
    if(!active_at(a,n)[k2]) return 0;
    GapWord i2 = z>t ? (i & ~((~h)<<d)) : (h & ~((~i)<<d));
    for(GapWord added=h & ~h2; added; added &= added-1)
        i2 = close_gaps(i2,first_gap(added));
    D j=index_at(a,k2,i2);
    if(j>=a->states) return -1;
    return get(layer(a,n),j);
}
API void setup(Data *a) {
    for(D k=0;k<a->groups;k++) {
        GapWord h=expand_key(a->halves[k]);
        for(GapWord bits=h;bits;bits&=bits-1) {
            D v=first_gap(bits);
            a->even_next[(U)k*GAP_WIDTH+v]=group_id(a,close_gaps(h,v));
        }
        for(D j=a->offset[k];j<a->offset[k+1];j++)
            a->table[slot(a,k,a->ideals[j])]=j+1;
        a->roots[k]=index_at(a,k,h);
    }
}
/* 0=N, 1=P, 2=not a semigroup.  The latter must never be reached by a move. */
API int advance_range(Data *a,D t,D begin,D end) {
    D R=a->radius;
    unsigned char *cur=layer(a,t);
    D *active=active_at(a,t);
    for(D k=begin;k<end;k++) {
        if(a->imported && a->imported[k]) continue;
        GapWord h=expand_key(a->halves[k]);
        D winner=a->earliest[k];
        D radius=last_gap(h);
        GapWord target=winner ? close_gaps(h,winner) : h;
        D delta=(t-winner)/2;
        int frozen=winner && (delta>=GAP_WIDTH || !(target>>delta));
        int impossible=t<=R && ((h>>t)&1);
        active[k]=0;
        if(impossible || frozen) {
            fill_labels(cur,a->offset[k],a->offset[k+1],impossible ? 2 : 0);
            continue;
        }
        /* The layer's P coordinates control which even moves can win. */
        GapWord even=0;
        for(GapWord bits=h & ~(GapWord)2;bits;bits&=bits-1) {
            D v=first_gap(bits);
            if(active[a->even_next[(U)k*GAP_WIDTH+v]]) even|=(GapWord)1<<v;
        }
        /* Beyond F(H) an odd move does not change H; a prior layer
           with no P labels there cannot supply a winning option.
           Below t-2F(H), a move gives the previously tested pure board. */
        D earlier[GAP_WIDTH],length=0;
        for(D d=1;d<=radius && 2*d+5<=t;d++) {
            D z=t-2*d;
            if(z<=radius || active_at(a,z)[k]) earlier[length++]=d;
        }
        for(D j=a->offset[k];j<a->offset[k+1];j++) {
            GapWord i=expand_key(a->ideals[j]);
            if(winner && !((target>>delta)&~i)) {put(cur,j,0);continue;}
            if(t<=radius && !admissible(a,h,i,t)) {put(cur,j,2);continue;}
            /* When exactly one of 2 and 3 is present, the other wins. */
            if(t==3 || h==0) {
                D p=(t==3 && h==0);
                put(cur,j,p);active[k]+=p;continue;
            }
            int child=0;
            for(GapWord u=even;u && !child; u &= u-1) {
                D v=first_gap(u);
                D k2=a->even_next[(U)k*GAP_WIDTH+v];
                D p=index_at(a,k2,close_gaps(i,v));
                if(p>=j) return -11;
                child=get(cur,p);
            }
            if(t>radius) {
                if(active[k]) for(GapWord u=i;u && !child;u &= u-1) {
                    D d=first_gap(u);
                    child=get(cur,index_at(a,k,i & ~((~h)<<d)));
                }
            } else for(GapWord u=i;u && !child;u &= u-1) {
                D d=first_gap(u);
                child=odd_child(a,k,h,i,t,t+2*d,d);
            }
            for(D b=0;b<length && !child;b++) {
                D d=earlier[b],z=t-2*d;
                if(z>radius) {
                    D id=index_at(a,k,h & ~((~i)<<d));
                    child=get(layer(a,z),id);
                } else child=odd_child(a,k,h,i,t,z,d);
            }
            if(child<0 || child>=2) return -12;
            put(cur,j,!child);
            active[k]+=!child;
        }
    }
    return 0;
}
API int finish_layer(Data *a,D t) {
    D R=a->radius;
    unsigned char *cur=layer(a,t);
    for(D k=0;k<a->groups;k++) {
        if(a->earliest[k]) continue;
        D k2=t>R ? k : group_id(a,close_gaps(expand_key(a->halves[k]),t));
        D v=get(cur,a->roots[k2]);
        if(v>=2) return -13;
        if(v) a->earliest[k]=t;
    }
    return (int)a->earliest[a->groups-1];
}
API int advance(Data *a,D t) {
    int result=advance_range(a,t,0,a->groups);
    return result<0 ? result : finish_layer(a,t);
}
#ifdef THREADED
API int packed_atomic(void) {return 1;}
#endif
/* Emit optional hints in the independently checked 16-column Apéry format. */
API int write_hints(Data *a,D t,U *out) {
    D count=0;
    GapWord lane=~(GapWord)0/255;
    unsigned char *cur=layer(a,t);
    for(D k=0;k<a->groups;k++) {
        GapWord h=expand_key(a->halves[k]);
        U base=0;
        for(D b=0;b<8;b++) {
            D r=2*b, n=gap_count(h & (lane<<b));
            if(n>15)return -1;
            base |= (U)n << (8*(r%8)+4*(r/8));
        }
        for(D j=a->offset[k];j<a->offset[k+1];j++) if(get(cur,j)==1) {
            GapWord i=expand_key(a->ideals[j]);
            U key=base;
            for(D b=0;b<8;b++) {
                D r=2*b+1, offset=(b+8-(t/2)%8)%8;
                D n=(t/2+7-b)/8 + gap_count(i & (lane<<offset));
                if(n>15) return -1;
                key |= (U)n << (8*(r%8)+4*(r/8));
            }
            out[count++]=key;
        }
    }
    return (int)count;
}
#ifdef _WIN32
int DllMain(void *a,unsigned int n,void *b) {return 1;}
#endif
