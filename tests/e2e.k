import std;
import device_scanner from "..";

fn main() {
    var sc = device_scanner::Scanner { .. };
    let r = device_scanner::scan_page(sc, 300, 3);
    assert(r.ok && r.dpi == 300 && r.est_kb == 3072 && sc.scanned_pages == 1);

    sc.paper_loaded = false;
    let empty = device_scanner::scan_page(sc, 300, 1);
    assert(!empty.ok && empty.rc == 1);
    assert(device_scanner::scanner_diagnostic(empty.rc) == "scanner detached or feeder empty");
    assert(device_scanner::scanner_diagnostic(99) == "unsupported scan DPI or color channel count");
    sc.paper_loaded = true;
    let e2 = device_scanner::scan_page(sc, 999, 1);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
