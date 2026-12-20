import std;
import build_license from "..";

fn main() {
    let r1 = build_license::collect_licenses("MIT", false);
    assert(r1.ok && r1.category == 1 && r1.notice_required);

    let r2 = build_license::collect_licenses("GPL-3.0", false);
    assert(!r2.ok && r2.rc == 2);
    assert(build_license::license_diagnostic(r2.rc) == "copyleft_disallowed_by_policy");

    let r3 = build_license::collect_licenses("GPL-3.0", true);
    assert(r3.ok && r3.category == 2);
    assert(build_license::license_diagnostic(99) == "unknown_error");
    let e1 = build_license::collect_licenses("PROPRIETARY", false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
