namespace iot_edge;

import std;
import .internal.iot_edge_core;

struct RuleVerdict {
    ok:        bool = false,
    rc:        i64  = 0,
    triggered: bool = false,
}

inline fn edge_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_hysteresis_deadband";
}

inline fn evaluate(reading: i64, threshold: i64, deadband: i64, was_triggered: bool) -> RuleVerdict {
    if !iot_edge_core::valid_deadband(deadband) {
        return RuleVerdict { ok: false, rc: 1, .. };
    }
    var triggered = false;
    if was_triggered {
        triggered = reading >= threshold - deadband;
    } else {
        triggered = reading >= threshold + deadband;
    }
    return RuleVerdict { ok: true, rc: 0, triggered: triggered };
}
