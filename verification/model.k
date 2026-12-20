import std;
import device_scanner from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dpis = [75, 150, 300, 600];
    let chs = [1, 2, 3];
    for att in 0..2 {
        for pap in 0..2 {
            for di in 0..4 {
                for ci in 0..3 {
                    let dpi = dpis[di];
                    let ch = chs[ci];
                    var sc = device_scanner::Scanner { attached: att == 1, paper_loaded: pap == 1, scanned_pages: 0 };
                    let exp = att == 1 && pap == 1 && di >= 1 && (ch == 1 || ch == 3);
                    let r = device_scanner::scan_page(sc, dpi, ch);
                    let post = if exp { r.rc == 0 && sc.scanned_pages == 1 && r.est_kb > 0 } else { r.rc > 0 && sc.scanned_pages == 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
