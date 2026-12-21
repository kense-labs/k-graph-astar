namespace graph_astar_core;

import std;

inline fn _k_at_i64(b: const i64[:], i: i64) -> i64 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn valid_heur(h: const i64[:], n: i64) -> bool {
    for i in 0..n { if h[i] < 0 { return false; } }
    return true;
}
