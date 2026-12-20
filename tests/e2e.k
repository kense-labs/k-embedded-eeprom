import std;
import embedded_eeprom from "..";

fn main() {
    var e = embedded_eeprom::Eeprom { max_cycles: 2, .. };
    let r1 = embedded_eeprom::store_value(e, 0, 42);
    assert(r1.ok && !r1.skipped_wear && r1.cycles_used == 1);
    let same = embedded_eeprom::store_value(e, 0, 42);
    assert(same.ok && same.skipped_wear && same.cycles_used == 1);

    assert(embedded_eeprom::store_value(e, 0, 43).ok);
    let worn = embedded_eeprom::store_value(e, 0, 44);
    assert(!worn.ok && worn.rc == 2);
    assert(embedded_eeprom::eeprom_diagnostic(worn.rc) == "EEPROM cell write endurance exhausted");
    let e1 = embedded_eeprom::store_value(e, 99, 1);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
