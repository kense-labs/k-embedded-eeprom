namespace embedded_eeprom;

import std;
import .internal.embedded_eeprom_core;

struct Eeprom {
    cap:        i64    = 4,
    max_cycles: i64    = 3,
    data:       i64[8] = [0; 8],
    cycles:     i64[8] = [0; 8],
}

struct StoreResult {
    ok:           bool = false,
    rc:           i64  = 0,
    skipped_wear: bool = false,
    cycles_used:  i64  = 0,
}

fn eeprom_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "EEPROM address out of range"; }
    return "EEPROM cell write endurance exhausted";
}

fn store_value(e: Eeprom&, addr: i64, val: i64) -> StoreResult {
    if !embedded_eeprom_core::addr_ok(addr, e.cap) {
        return StoreResult { ok: false, rc: 1, .. };
    }
    if e.data[addr] == val {
        return StoreResult { ok: true, rc: 0, skipped_wear: true, cycles_used: e.cycles[(addr) & 7] };
    }
    if e.cycles[(addr) & 7] >= e.max_cycles {
        return StoreResult { ok: false, rc: 2, skipped_wear: false, cycles_used: e.cycles[(addr) & 7] };
    }
    e.data[(addr) & 7] = val;
    e.cycles[(addr) & 7] += 1;
    return StoreResult { ok: true, rc: 0, skipped_wear: false, cycles_used: e.cycles[(addr) & 7] };
}
