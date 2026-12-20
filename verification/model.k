import std;
import id_urn from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for i in 0..16 {
        var s: const u8[:] = "urn:ab:1";
        var want = true;
        if i == 0 { s = "urn:ab:1"; }
        else if i == 1 { s = "URN:isbn:12345"; }
        else if i == 2 { s = "Urn:a-b:foo:bar"; }
        else if i == 3 { s = "urn:uuid:6e8bc430"; }
        else if i == 4 { s = "urn:k1:v2"; }
        else if i == 5 { s = "urn:example:animal:ferret"; }
        else if i == 6 { s = "urn:x9:hello-world"; }
        else if i == 7 { s = "urn:ietf:params:oauth"; }
        else if i == 8 { s = "urn:a:123"; want = false; }
        else if i == 9 { s = "urn:-ab:123"; want = false; }
        else if i == 10 { s = "urn:ab-:123"; want = false; }
        else if i == 11 { s = "urn:ab:"; want = false; }
        else if i == 12 { s = "urn:ab"; want = false; }
        else if i == 13 { s = "foo:ab:123"; want = false; }
        else if i == 14 { s = "urn:ab:has space"; want = false; }
        else { s = ""; want = false; }

        var p = id_urn::UrnParts { .. };
        let rc = id_urn::parse_urn(s, p);
        var ok = true;
        if want {
            if rc != 0 || p.nid_len < 2 || p.nss_len < 1 || p.nss_start + p.nss_len != s.len { ok = false; }
        } else {
            if rc == 0 || p.nid_len != 0 || p.nss_len != 0 { ok = false; }
        }
        law(k, want, rc == 0, ok);
        k += 1;
    }
}
