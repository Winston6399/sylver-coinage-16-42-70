/* Reuse the Apéry-column move and key operations. No outcomes are imported. */
#define setup_cold setup_cold_storage
#include "../../discovery/compact.c"
#undef setup_cold

static u64 nodes, budget;
static bytes completed[64];
static unsigned completed_count;

/* Cone membership certificates refer to the current P table and key layout. */
API void reset_cones(void) { completed_count=0; }
API void setup_cold(u64 *keys,u64 slots) {
    setup_cold_storage(keys,slots);
    reset_cones();
}

/* The canonical path adjoins new gaps in increasing order. The child
   obtained by adding an earlier gap has already been visited in postorder. */
static int visit(bytes board, int lower) {
    if (++nodes > budget) return -1;
    for (unsigned i=0; i<completed_count; ++i) {
        if (!MASK(board > completed[i])) {
            u64 k=pack(board);
            return !member(k,hash(k));
        }
    }
    int winning = 0;
    for (int level = lower >> 4; level < LEVELS; ++level) {
        unsigned gaps = MASK(board > (unsigned char)level);
        if (!gaps) break;
        if (level == (lower >> 4)) gaps &= 0xffffU << (lower & 15);
        while (gaps) {
            int move = 16 * level + __builtin_ctz(gaps);
            gaps &= gaps - 1;
            int child = visit(adjoin(board, move), move + 1);
            if (child < 0) return -1;
            if (!child) winning = 1;
        }
    }
    if (winning) return 1;
    /* On these boards 2 and 3 are both legal. Each permits the other as
       a reply, so neither wins. All remaining moves below lower are tested. */
    for (int level = 0; level < LEVELS && 16 * level < lower; ++level) {
        unsigned gaps = MASK(board > (unsigned char)level);
        if (!gaps) break;
        if (level == 0) gaps &= ~15U;
        if (16 * (level + 1) > lower) gaps &= (1U << (lower & 15)) - 1;
        while (gaps) {
            int move = 16 * level + __builtin_ctz(gaps);
            gaps &= gaps - 1;
            u64 k = pack(adjoin(board, move));
            if (member(k,hash(k))) return 1;
        }
    }
    if (cold_used >= cmask - cmask / 5) return -1;
    u64 k = pack(board), slot = hash(k) & cmask;
    while (cold[slot] && cold[slot] != k) slot = (slot + 1) & cmask;
    if (!cold[slot]) {
        cold[slot] = k;
        ++cold_used;
    }
    return 0;
}

API int enumerate_root(const unsigned char *counts,u64 limit_nodes) {
    bytes board;
    for (int i=0; i<16; ++i) board[i]=counts[i];
    if (MASK(board > root_max)) return -2;
    nodes=0;
    budget=limit_nodes;
    if (!board[2] || !board[3]) return board[2] || board[3];
    int result=visit(board,4);
    if (result>=0) {
        for (unsigned i=0; i<completed_count;) {
            if (!MASK(completed[i] > board)) completed[i]=completed[--completed_count];
            else ++i;
        }
        if (completed_count<64) completed[completed_count++]=board;
    }
    return result;
}
API u64 enumerated_nodes(void) { return nodes; }
API u64 enumerated_p(void) { return cold_used; }
API int maximum_frobenius(void) { return MOVE_BOUND-1; }
/* Return the outcome of a previously classified descendant. */
API int known_descendant(const unsigned char *counts) {
    bytes board;
    for (int i=0;i<16;++i) board[i]=counts[i];
    for (unsigned j=0;j<completed_count;++j) {
        if (!MASK(board > completed[j])) {
            if (!board[2] || !board[3]) return board[2] || board[3];
            u64 k=pack(board);
            return !member(k,hash(k));
        }
    }
    return -1;
}
