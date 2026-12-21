namespace vcs_blame_core;

import std;

inline fn count_distinct(arr: const i64[:], s: i64, e: i64) -> i64 {
    var cnt: i64 = 0;
    for i in s..e {
        var dup = false;
        for j in s..i {
            if arr[j] == arr[i] { dup = true; break; }
        }
        if !dup { cnt += 1; }
    }
    return cnt;
}
