namespace stats_sketch_core;

import std;

inline fn mix64(x: i64) -> i64 {
    var v = (x ^ 1099511627) * 2654435761;
    v = v ^ (v >> 13);
    if v < 0 { v = -v; }
    return v;
}

inline fn rho_bits(w: i64, max_bits: i64) -> i64 {
    var r: i64 = 1;
    var cur = w;
    while r <= max_bits && (cur & 1) == 0 {
        r += 1;
        cur = cur >> 1;
    }
    return r;
}
