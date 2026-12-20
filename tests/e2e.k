import std;
import math;
import stats_sketch from "..";

fn main() {
    let a = [1, 2, 3, 4, 5, 6, 7, 8];
    let dup = [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8];
    let ra = stats_sketch::estimate_count(a[..], 5);
    let rd = stats_sketch::estimate_count(dup[..], 5);
    assert(ra.ok && rd.ok && abs(ra.estimate - rd.estimate) < 1.0e-12 && ra.estimate > 0.0);

    let bad = stats_sketch::estimate_count(a[..], 1);
    assert(!bad.ok && bad.rc == 1);
    assert(stats_sketch::sketch_diagnostic(bad.rc) == "precision must be in 2..6");

    var empty: i64[>..] = [];
    let re = stats_sketch::estimate_count(empty[..], 6);
    assert(re.ok && re.nonzero_regs == 0 && abs(re.estimate) < 1.0e-12);
    print("E2E OK");
}
