namespace graph_astar;

import std;
import .internal.graph_astar_core;

struct AstarResult {
    ok:       bool = false,
    rc:       i64  = 0,
    found:    bool = false,
    cost:     i64  = -1,
    expanded: i64  = 0,
}

inline fn astar_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "source or target vertex out of bounds"; }
    return "negative heuristic estimate rejected";
}

inline fn search_path(w: const i64[:], h: const i64[:], n: i64, src: i64, dst: i64) -> AstarResult {
    if n <= 0 || n > 8 || w.len < 64 || h.len < n || src < 0 || src >= n || dst < 0 || dst >= n {
        return AstarResult { ok: false, rc: 1, found: false, cost: -1, expanded: 0 };
    }
    if !graph_astar_core::valid_heur(h, n) {
        return AstarResult { ok: false, rc: 2, found: false, cost: -1, expanded: 0 };
    }
    let inf: i64 = 1000000;
    var g:      i64[8]  = [1000000; 8];
    var closed: bool[8] = [false; 8];
    g[(src) & 7] = 0;
    var exp_cnt: i64 = 0;
    for step in 0..n {
        var u:      i64 = -1;
        var best_f: i64 = inf;
        for i in 0..n {
            if !closed[(i) & 7] && g[(i) & 7] < inf {
                let f = g[(i) & 7] + h[i];
                if u == -1 || f < best_f { u = i; best_f = f; }
            }
        }
        if u == -1 { break; }
        exp_cnt += 1;
        if u == dst { break; }
        closed[(u) & 7] = true;
        for v in 0..n {
            let wt = graph_astar_core::_k_at_i64(w[..], u * 8 + v);
            if wt > 0 && g[(u) & 7] + wt < g[(v) & 7] { g[(v) & 7] = g[(u) & 7] + wt; }
        }
    }
    if g[(dst) & 7] >= inf {
        return AstarResult { ok: true, rc: 0, found: false, cost: -1, expanded: exp_cnt };
    }
    return AstarResult { ok: true, rc: 0, found: true, cost: g[(dst) & 7], expanded: exp_cnt };
}
