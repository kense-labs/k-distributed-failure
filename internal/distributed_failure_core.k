namespace distributed_failure_core;

import std;

inline fn valid_thresholds(suspect_ms: i64, dead_ms: i64) -> bool {
    return suspect_ms > 0 && dead_ms > suspect_ms;
}
