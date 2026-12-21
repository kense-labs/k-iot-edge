namespace iot_edge_core;

import std;

inline fn valid_deadband(db: i64) -> bool {
    return db >= 0 && db <= 10000;
}
