namespace vcs_blame;

import std;
import .internal.vcs_blame_core;

struct BlameReport {
    ok:               bool = false,
    rc:               i64  = 0,
    line_count:       i64  = 0,
    distinct_commits: i64  = 0,
    latest_commit:    i64  = 0,
}

inline fn blame_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_blame_line_range"; }
    return "unknown_error";
}

inline fn blame_range(line_commits: const i64[:], start_line: i64, end_line: i64) -> BlameReport {
    if start_line < 1 || end_line < start_line || end_line > line_commits.len {
        return BlameReport { ok: false, rc: 1, .. };
    }
    let s = start_line - 1;
    let e = end_line;
    var mx = line_commits[s];
    for i in s..e {
        if line_commits[i] > mx { mx = line_commits[i]; }
    }
    return BlameReport {
        ok:               true,
        rc:               0,
        line_count:       e - s,
        distinct_commits: vcs_blame_core::count_distinct(line_commits, s, e),
        latest_commit:    mx,
    };
}
