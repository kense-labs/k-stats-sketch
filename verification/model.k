import std;
import math;
import stats_sketch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ps = [1, 2, 4, 6, 7];
    for pi in 0..5 {
        let p = ps[pi];
        for cnt in 0..3 {
            var items: i64[>..] = [];
            for i in 0..(cnt * 5) { items.push(i + 10); }
            let res = stats_sketch::estimate_count(items[..], p);
            let exp = p >= 2 && p <= 6;
            let post = if exp {
                res.rc == 0 && res.registers == (1 << p) && (cnt == 0 && res.nonzero_regs == 0 || cnt > 0 && res.estimate > 0.0)
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
