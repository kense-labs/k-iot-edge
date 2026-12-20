import std;
import iot_edge from "..";

fn main() {
    // threshold=50, deadband=5 -> triggers at >=55, clears below 45
    let r1 = iot_edge::evaluate(54, 50, 5, false);
    assert(r1.ok && !r1.triggered);
    let r2 = iot_edge::evaluate(55, 50, 5, false);
    assert(r2.ok && r2.triggered);
    let r3 = iot_edge::evaluate(46, 50, 5, true);
    assert(r3.ok && r3.triggered);

    let bad = iot_edge::evaluate(50, 50, -1, false);
    assert(!bad.ok && bad.rc == 1);
    assert(iot_edge::edge_diagnostic(bad.rc) == "invalid_hysteresis_deadband");
    print("E2E OK");
}
