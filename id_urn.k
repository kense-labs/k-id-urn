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
    let n = s.len;
    var colon2: i64 = -1;
    var i: i64 = 4;
    let limit = if n < 37 { n } else { 37 };
    while i < limit {
        let ch = s[i];
        if ch == 58 {
            colon2 = i;
            break;
        }
        if !id_urn_core::is_alnum(ch) && ch != 45 {
            return 2;
        }
        i += 1;
    }
    if colon2 < 6 { return 2; }
    let nid_len = colon2 - 4;
    if nid_len > 32 || !id_urn_core::is_alnum(s[4]) || !id_urn_core::is_alnum(s[colon2 - 1]) {
        return 2;
    }
    let nss_start = colon2 + 1;
    let nss_len = n - nss_start;
    if nss_len == 0 { return 3; }
    for j in nss_start..n {
        let ch = s[j];
        if ch <= 32 || ch >= 127 { return 3; }
    }
    out = UrnParts { nid_start: 4, nid_len: nid_len, nss_start: nss_start, nss_len: nss_len };
    return 0;
}

inline fn is_valid_urn(s: const u8[:]) -> bool {
    var p = UrnParts { .. };
    return parse_urn(s, p) == 0;
}

inline fn nid_slice(s: const u8[:], p: UrnParts) -> const u8[:] {
    if p.nid_start < 0 || p.nid_len < 0 || p.nid_start + p.nid_len > s.len { return s[0..0]; }
    return s[p.nid_start .. p.nid_start + p.nid_len];
}

inline fn nss_slice(s: const u8[:], p: UrnParts) -> const u8[:] {
    if p.nss_start < 0 || p.nss_len < 0 || p.nss_start + p.nss_len > s.len { return s[0..0]; }
    return s[p.nss_start .. p.nss_start + p.nss_len];
}

inline fn format_urn(nid: const u8[:], nss: const u8[:], out: u8[>..]&) -> i64 {
    if !id_urn_core::valid_nid_chars(nid) { return 2; }
    if !id_urn_core::valid_nss(nss) { return 3; }
    out.push(117); out.push(114); out.push(110); out.push(58);
    for i in 0..nid.len {
        out.push(id_urn_core::ascii_lower(nid[i]));
    }
    out.push(58);
    for i in 0..nss.len {
        out.push(nss[i]);
    }
    return 0;
}

inline fn urn_eq(a: const u8[:], b: const u8[:]) -> bool {
    var pa = UrnParts { .. };
    var pb = UrnParts { .. };
    if parse_urn(a, pa) != 0 || parse_urn(b, pb) != 0 { return false; }
    if pa.nid_len != pb.nid_len || pa.nss_len != pb.nss_len { return false; }
    for i in 0..pa.nid_len {
        if id_urn_core::ascii_lower(a[pa.nid_start + i]) != id_urn_core::ascii_lower(b[pb.nid_start + i]) {
            return false;
        }
    }
    for i in 0..pa.nss_len {
        if a[pa.nss_start + i] != b[pb.nss_start + i] {
            return false;
        }
    }
    return true;
}
