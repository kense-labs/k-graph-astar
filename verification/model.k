import std;
import graph_astar from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for e12 in 0..2 {
        for bad_h in 0..2 {
            for dst in 0..4 {
                var w: i64[64] = [0; 64];
                w[0 * 8 + 1] = 2;
                if e12 == 1 { w[1 * 8 + 2] = 3; }
                let h: i64[3] = [if bad_h == 1 { -1 } else { 1 }, 1, 0];
                let exp = dst < 3 && bad_h == 0;
                var wf = false;
                var wc: i64 = -1;
                if exp {
                    if dst == 0 { wf = true; wc = 0; }
                    else if dst == 1 { wf = true; wc = 2; }
                    else if e12 == 1 { wf = true; wc = 5; }
                }
                let r = graph_astar::search_path(w[..], h[..], 3, 0, dst);
                let post = if exp { r.rc == 0 && r.found == wf && r.cost == wc } else { r.rc > 0 && !r.found };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
