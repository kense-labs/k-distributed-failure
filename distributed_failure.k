namespace distributed_failure;

import std;
import .internal.distributed_failure_core;

// state: 0=ALIVE, 1=SUSPECT, 2=DEAD
struct PeerHealth {
    ok:      bool = false,
    rc:      i64  = 0,
    state:   i64  = -1,
    elapsed: i64  = 0,
}

inline fn failure_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid timeout thresholds or clock regression";
}

inline fn suspect_peer(last_hb: i64, now: i64, suspect_ms: i64, dead_ms: i64) -> PeerHealth {
    if last_hb < 0 || now < last_hb || !distributed_failure_core::valid_thresholds(suspect_ms, dead_ms) {
        return PeerHealth { ok: false, rc: 1, state: -1, elapsed: 0 };
    }
    let elapsed = now - last_hb;
    if elapsed >= dead_ms {
        return PeerHealth { ok: true, rc: 0, state: 2, elapsed: elapsed };
    }
    if elapsed >= suspect_ms {
        return PeerHealth { ok: true, rc: 0, state: 1, elapsed: elapsed };
    }
    return PeerHealth { ok: true, rc: 0, state: 0, elapsed: elapsed };
}
