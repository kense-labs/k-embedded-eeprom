namespace embedded_eeprom_core;

import std;

inline fn addr_ok(addr: i64, cap: i64) -> bool {
    return addr >= 0 && addr < cap;
}
