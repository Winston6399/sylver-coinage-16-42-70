/* Independent strategy checker using the ordinary member set below 512.
   The external hash table only suggests P nodes. Every accepted label
   has a proof by descent in the number of gaps. */
typedef unsigned long long U;
typedef unsigned _BitInt(512) Board;
#ifdef _WIN32
#define API __declspec(dllexport)
API int DllMain(void *module,unsigned reason,void *reserved) {return 1;}
#else
#define API
#endif
static const U *hints;
static U *ncache,hm,nm,verified;
static unsigned char *proved;
#ifdef THREAD_REPLAY
API int concurrent_replay(void) {return 1;}
#define READ(x) __atomic_load_n(&(x),__ATOMIC_RELAXED)
#define WRITE(x,v) __atomic_store_n(&(x),(v),__ATOMIC_RELAXED)
#else
#define READ(x) (x)
#define WRITE(x,v) ((x)=(v))
#endif
static U fields[6],residues[6];

API int init_replay(const unsigned char *heights,const U *pool,U size,
                    unsigned char *labels,U *ns,U nsize) {
    unsigned position=0;
    for(unsigned j=0;j<6;j++) fields[j]=residues[j]=0;
    for(unsigned i=0;i<16;i++){
        if(heights[i]>32) return 0;
        for(unsigned j=0; (1U<<j)<=heights[i];j++){
            if(position>=64) return 0;
            fields[j]|=1ULL<<position++;
            residues[j]|=1ULL<<i;
        }
    }
    hints=pool;hm=size-1;proved=labels;ncache=ns;nm=nsize-1;verified=0;
    return 1;
}
static U hash(U k) {
    k^=k>>31;k*=0x9e3779b185ebca87ULL;k^=k>>27;
    k*=0xbf58476d1ce4e5b9ULL;return k^(k>>32);
}
static U locate(U key) {
    U i=hash(key)&hm;
    while(hints[i] && hints[i]!=key) i=(i+1)&hm;
    return i;
}
static U encode(Board gaps) {
    /* The j-th bit of a column height is the parity of the number
       of complete intervals of length 2^j in that column. */
    U key=0;
    for(unsigned j=0;j<6;j++){
        unsigned step=1U<<j;
        unsigned short plane=0;
        for(unsigned n=step;n<=32;n+=step)
            plane^=(unsigned short)(gaps>>(16*(n-1)));
        key|=__builtin_ia32_pdep_di(__builtin_ia32_pext_di(plane,residues[j]),fields[j]);
    }
    return key;
}
static int first(Board b) {
    for(int i=0;i<8;i++){U v=b>>(64*i);if(v) return 64*i+__builtin_ctzll(v);}
    return -1;
}
static int measure(Board gaps,int *genus) {
    int f=-1,g=0;
    for(int i=0;i<8;i++){
        U v=gaps>>(64*i);
        if(v){f=64*i+63-__builtin_clzll(v);g+=__builtin_popcountll(v);}
    }
    *genus=g;return f;
}
static Board play(Board known,int m,int f) {
    for(int step=m;step<=f;step*=2) known|=known<<step;
    return known;
}
static int check_p(Board known,U slot);
static int check_n(Board known) {
    if(known&12) return (known&12)!=12;
    Board gaps=~known;
    int genus,f=measure(gaps,&genus);
    if(2*genus<=f+2) return 1;
    U key=encode(gaps),ns=hash(key)&nm;
    if(READ(ncache[ns])==key) return 1;
    for(Board moves=gaps&~(Board)2;moves;moves&=moves-1){
        Board child=play(known,first(moves),f);
        if((child&12)==12){ncache[ns]=key;return 1;}
        U slot=locate(encode(~child));
        if(hints[slot] && check_p(child,slot)){WRITE(ncache[ns],key);return 1;}
    }
    return 0;
}
static int check_p(Board known,U slot) {
    if(known&12) return (known&12)==12;
    if(READ(proved[slot])) return 1;
    Board gaps=~known;
    int genus,f=measure(gaps,&genus);
    if(2*genus<=f+2) return 0;
    for(Board moves=gaps&~(Board)2;moves;moves&=moves-1)
        if(!check_n(play(known,first(moves),f))) return 0;
#ifdef THREAD_REPLAY
    if(!__atomic_exchange_n(proved+slot,1,__ATOMIC_RELAXED))
        __atomic_fetch_add(&verified,1,__ATOMIC_RELAXED);
#else
    proved[slot]=1;verified++;
#endif
    return 1;
}
static Board read_gaps(const U *words) {
    Board g=0;
    for(unsigned i=0;i<8;i++) g|=(Board)words[i]<<(64*i);
    return g;
}
API U replay_key(const U *words) { return encode(read_gaps(words)); }
API int replay_root(const U *words,int want_p) {
    Board g=read_gaps(words);
    if(!want_p) return check_n(~g);
    if((~g)&12) return ((~g)&12)==12;
    U slot=locate(encode(g));
    return hints[slot] && check_p(~g,slot);
}
API U replayed_nodes(void) {return READ(verified);}
