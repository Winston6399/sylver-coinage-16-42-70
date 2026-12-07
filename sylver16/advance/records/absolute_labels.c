/* Both directions of the existing absolute Apéry strategy checker. */
#include "../../verify_cold.c"

#ifdef _WIN32
API int DllMain(void *module, unsigned reason, void *reserved) { return 1; }
#endif

API int check_n_root(u64 key) {
    if (!key || (key & 15)) return 0;
    return prove_n(decode(key));
}
