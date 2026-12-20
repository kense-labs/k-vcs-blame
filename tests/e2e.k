import std;
import vcs_blame from "..";

fn main() {
    let lc: i64[4] = [1, 3, 1, 5];
    let r = vcs_blame::blame_range(lc[..], 1, 3);
    assert(r.ok && r.line_count == 3 && r.distinct_commits == 2 && r.latest_commit == 3);

    let bad = vcs_blame::blame_range(lc[..], 3, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(vcs_blame::blame_diagnostic(bad.rc) == "invalid_blame_line_range");
    assert(vcs_blame::blame_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
