namespace id_urn;
import std;
import .internal.id_urn_core;

struct UrnParts {
    nid_start: i64 = 0,
    nid_len:   i64 = 0,
    nss_start: i64 = 0,
    nss_len:   i64 = 0,
}

inline fn urn_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing urn: scheme prefix"; }
    if rc == 2 { return "invalid URN namespace identifier (NID)"; }
    return "invalid URN namespace-specific string (NSS)";
}

inline fn parse_urn(s: const u8[:], out: UrnParts&) -> i64 {
    out = UrnParts { .. };
    if !id_urn_core::has_urn_prefix(s) {
        return 1;
    }
    var colon2: i64 = -1;
    for i in 4..s.len {
        if s[i] == 58 { colon2 = i; break; }
    }
    if colon2 < 0 { return 2; }
    let nid = id_urn_core::_k_sub(s[..], 4, colon2);
    if nid.len < 2 || nid.len > 32 {
        return 2;
    }
    if !id_urn_core::valid_nid_chars(nid) {
        return 2;
    }
    let nss = s[colon2 + 1..s.len];
    if !id_urn_core::valid_nss(nss) {
        return 3;
    }
    out = UrnParts { nid_start: 4, nid_len: nid.len, nss_start: colon2 + 1, nss_len: nss.len };
    return 0;
}
