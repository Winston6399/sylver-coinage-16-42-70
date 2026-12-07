/* Export the completed P table as hints for the separate absolute-minima verifier. */
#include "../frontier/enumerate.c"

API u64 export_hints(u64 *out,u64 capacity) {
    if (capacity<cold_used || MASK(root_max>(unsigned char)15)) return 0;
    u64 used=0;
    for (u64 j=0;j<=cmask;j++) {
        u64 key=cold[j];
        if (!key) continue;
        u64 lo=__builtin_ia32_pdep_di(key,extract_low);
        u64 hi=__builtin_ia32_pdep_di(key>>low_width,extract_high);
        out[used++]=lo|(hi<<4);
    }
    return used;
}
