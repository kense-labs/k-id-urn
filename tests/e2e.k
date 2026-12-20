import std;
import id_urn from "..";

fn main() {
    var p = id_urn::UrnParts { .. };
    // 01: valid standard & uppercase URN
    let u1: const u8[:] = "urn:isbn:0451450523";
    assert(id_urn::parse_urn(u1, p) == 0 && u1[p.nid_start..p.nid_start + p.nid_len] == "isbn" && u1[p.nss_start..p.nss_start + p.nss_len] == "0451450523");
    assert(id_urn::parse_urn("URN:ietf-x:rfc:8141", p) == 0 && p.nid_len == 6);

    // 02: 1-char NID & missing scheme diagnostics
    let rc_nid = id_urn::parse_urn("urn:a:123", p);
    assert(rc_nid == 2 && id_urn::urn_diagnostic(rc_nid) == "invalid URN namespace identifier (NID)");
    let rc_pre = id_urn::parse_urn("http:isbn:123", p);
    assert(rc_pre == 1 && id_urn::urn_diagnostic(rc_pre) == "missing urn: scheme prefix");

    // 03: empty NSS rejected
    assert(id_urn::parse_urn("urn:uuid:", p) == 3);

    // 04: invalid NID chars & NSS/ok diagnostics
    assert(id_urn::parse_urn("urn:a!:123", p) == 2);
    assert(id_urn::urn_diagnostic(3) == "invalid URN namespace-specific string (NSS)");
    assert(id_urn::urn_diagnostic(0) == "ok");
    print("E2E OK");
}
