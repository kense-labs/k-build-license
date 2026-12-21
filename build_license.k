namespace build_license;

import std;
import .internal.build_license_core;

struct LicenseAudit {
    ok:              bool = false,
    rc:              i64  = 0,
    category:        i64  = 0,
    notice_required: bool = false,
}

inline fn license_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown_spdx_license"; }
    if rc == 2 { return "copyleft_disallowed_by_policy"; }
    return "unknown_error";
}

inline fn collect_licenses(spdx: const u8[:], allow_copyleft: bool) -> LicenseAudit {
    let cls = build_license_core::classify_spdx(spdx);
    if cls == 0 {
        return LicenseAudit { ok: false, rc: 1, category: 0, notice_required: false };
    }
    if cls == 2 && !allow_copyleft {
        return LicenseAudit { ok: false, rc: 2, category: 2, notice_required: true };
    }
    return LicenseAudit { ok: true, rc: 0, category: cls, notice_required: true };
}
