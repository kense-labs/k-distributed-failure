import std;
import distributed_failure from "..";

fn main() {
    let a = distributed_failure::suspect_peer(10, 11, 2, 5);
    assert(a.ok && a.state == 0 && a.elapsed == 1);
    let s = distributed_failure::suspect_peer(10, 12, 2, 5);
    assert(s.ok && s.state == 1 && s.elapsed == 2);
    let d = distributed_failure::suspect_peer(10, 15, 2, 5);
    assert(d.ok && d.state == 2 && d.elapsed == 5);

    let bad = distributed_failure::suspect_peer(10, 9, 2, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(distributed_failure::failure_diagnostic(bad.rc) == "invalid timeout thresholds or clock regression");
    print("E2E OK");
}
