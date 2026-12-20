import std;
import iot_edge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dbs:   const i64[2]  = [-1, 5];
    let prevs: const bool[2] = [false, true];
    let reads: const i64[4]  = [40, 48, 52, 60];
    for di in 0..2 {
        for pi in 0..2 {
            for ri in 0..4 {
                let exp = dbs[di] >= 0;
                let r = iot_edge::evaluate(reads[ri], 50, dbs[di], prevs[pi]);
                let wtr = if prevs[pi] { reads[ri] >= 50 - dbs[di] } else { reads[ri] >= 50 + dbs[di] };
                let post = if exp { r.rc == 0 && r.triggered == wtr } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
