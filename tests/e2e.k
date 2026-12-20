import std;
import graph_astar from "..";

fn main() {
    var w: i64[64] = [0; 64];
    w[0 * 8 + 1] = 2; w[1 * 8 + 2] = 2; w[0 * 8 + 2] = 7;
    let h: i64[3] = [3, 1, 0];
    let r = graph_astar::search_path(w[..], h[..], 3, 0, 2);
    assert(r.ok && r.found && r.cost == 4);

    let bad_h: i64[3] = [-1, 0, 0];
    let bad = graph_astar::search_path(w[..], bad_h[..], 3, 0, 2);
    assert(!bad.ok && bad.rc == 2);
    assert(graph_astar::astar_diagnostic(bad.rc) == "negative heuristic estimate rejected");
    print("E2E OK");
}
