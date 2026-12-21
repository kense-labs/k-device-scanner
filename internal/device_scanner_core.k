namespace device_scanner_core;

import std;

inline fn dpi_valid(dpi: i64) -> bool {
    return dpi == 150 || dpi == 300 || dpi == 600;
}
