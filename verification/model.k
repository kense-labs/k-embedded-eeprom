import std;
import embedded_eeprom from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for addr in -1..2 {
        for cyc in 0..4 {
            for val in 0..2 {
                var e = embedded_eeprom::Eeprom { cap: 2, max_cycles: 2, .. };
                if addr >= 0 && addr < 2 {
                    e.data[addr] = 0;
                    e.cycles[addr] = cyc;
                }
                let same = val == 0;
                let exp = addr >= 0 && addr < 2 && (same || cyc < 2);
                let r = embedded_eeprom::store_value(e, addr, val);
                let post = if exp {
                    r.rc == 0 && r.skipped_wear == same && e.cycles[addr] == (if same { cyc } else { cyc + 1 })
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
