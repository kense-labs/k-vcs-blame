import std;
import vcs_blame from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let lc: i64[3] = [2, 2, 5];
    var idx: i64 = 0;
    for s in 0..4 {
        for e in 0..5 {
            let exp = s >= 1 && e >= s && e <= 3;
            let want_d = if !exp { 0 } else if e <= 2 || s == 3 { 1 } else { 2 };
            let want_m = if !exp { 0 } else if e == 3 { 5 } else { 2 };
            let r = vcs_blame::blame_range(lc[..], s, e);
            let post = if exp {
                r.rc == 0 && r.line_count == e - s + 1 && r.distinct_commits == want_d && r.latest_commit == want_m
            } else {
                r.rc == 1
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
