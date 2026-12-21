namespace device_scanner;

import std;
import .internal.device_scanner_core;

struct Scanner {
    attached:      bool = true,
    paper_loaded:  bool = true,
    scanned_pages: i64  = 0,
}

struct ScanResult {
    ok:     bool = false,
    rc:     i64  = 0,
    dpi:    i64  = 0,
    est_kb: i64  = 0,
}

inline fn scanner_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "scanner detached or feeder empty"; }
    return "unsupported scan DPI or color channel count";
}

inline fn scan_page(sc: Scanner&, dpi: i64, channels: i64) -> ScanResult {
    if !sc.attached || !sc.paper_loaded {
        return ScanResult { ok: false, rc: 1, .. };
    }
    if !device_scanner_core::dpi_valid(dpi) || (channels != 1 && channels != 3) {
        return ScanResult { ok: false, rc: 2, .. };
    }
    let scale = dpi / 150;
    let kb = scale * scale * 256 * channels;
    sc.scanned_pages += 1;
    return ScanResult { ok: true, rc: 0, dpi: dpi, est_kb: kb };
}
