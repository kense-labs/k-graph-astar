namespace graph_astar_core;

import std;

fn valid_heur(h: const i64[:], n: i64) -> bool {
    for i in 0..n { if h[i] < 0 { return false; } }
    return true;
}
