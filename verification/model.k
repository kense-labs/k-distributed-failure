import std;
import distributed_failure from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dead in 2..5 {
        for now in 9..16 {
            let last: i64 = 10;
            let susp: i64 = 2;
            let exp = now >= last && dead > susp;
            let el = now - last;
            let wst = if el >= dead { 2 } else if el >= susp { 1 } else { 0 };
            let r = distributed_failure::suspect_peer(last, now, susp, dead);
            let post = if exp { r.rc == 0 && r.state == wst && r.elapsed == el } else { r.rc > 0 && r.state == -1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
