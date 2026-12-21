namespace stats_sketch;

import std;
import math;
import .internal.stats_sketch_core;

struct SketchResult {
    ok:           bool = false,
    rc:           i64  = 0,
    registers:    i64  = 0,
    nonzero_regs: i64  = 0,
    estimate:     f64  = 0.0,
}

inline fn sketch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "precision must be in 2..6";
}

inline fn estimate_count(items: const i64[:], precision: i64) -> SketchResult {
    if precision < 2 || precision > 6 {
        return SketchResult { ok: false, rc: 1, .. };
    }
    let m: i64 = 1 << precision;
    let mask = m - 1;
    var regs: i64[64] = [0; 64];
    for i in 0..items.len {
        let h = stats_sketch_core::mix64(items[i]);
        let bucket = h & mask;
        let rho = stats_sketch_core::rho_bits(h >> precision, 24);
        if rho > regs[bucket] { regs[bucket] = rho; }
    }
    var inv_sum = 0.0;
    var zeros: i64 = 0;
    for b in 0..m {
        if regs[b] == 0 { zeros += 1; }
        var p2 = 1.0;
        for k in 0..regs[b] { p2 *= 2.0; }
        inv_sum += 1.0 / p2;
    }
    let mf = m * 1.0;
    let alpha = 0.7213 / (1.0 + 1.079 / mf);
    var est = alpha * mf * mf / inv_sum;
    if zeros > 0 && est <= 2.5 * mf {
        est = mf * log(mf / (zeros * 1.0));
    }
    return SketchResult { ok: true, rc: 0, registers: m, nonzero_regs: m - zeros, estimate: est };
}
