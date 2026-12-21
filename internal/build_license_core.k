namespace build_license_core;

import std;

// 1=permissive, 2=copyleft, 0=unknown
inline fn classify_spdx(spdx: const u8[:]) -> i64 {
    if spdx == "MIT" || spdx == "Apache-2.0" || spdx == "BSD-3-Clause" { return 1; }
    if spdx == "GPL-3.0" || spdx == "AGPL-3.0" { return 2; }
    return 0;
}
