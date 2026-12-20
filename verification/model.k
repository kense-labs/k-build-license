import std;
import build_license from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for li in 0..6 {
        for ac_i in 0..2 {
            let spdx = if li == 0 { "MIT" }
                else if li == 1 { "Apache-2.0" }
                else if li == 2 { "BSD-3-Clause" }
                else if li == 3 { "GPL-3.0" }
                else if li == 4 { "AGPL-3.0" }
                else { "WTFPL" };
            let ac = ac_i == 1;
            let cls = if li <= 2 { 1 } else if li <= 4 { 2 } else { 0 };
            let exp = cls == 1 || (cls == 2 && ac);
            let r = build_license::collect_licenses(spdx, ac);
            let post = if exp { r.rc == 0 && r.category == cls && r.notice_required } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
