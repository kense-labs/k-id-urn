namespace id_urn_core;
import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn is_alnum(b: u8) -> bool {
    return (b >= 48 && b <= 57) || (b >= 65 && b <= 90) || (b >= 97 && b <= 122);
}

inline fn has_urn_prefix(s: const u8[:]) -> bool {
    if s.len < 4 || s[3] != 58 { return false; }
    let a = s[0]; let b = s[1]; let c = s[2];
    return (a == 117 || a == 85) && (b == 114 || b == 82) && (c == 110 || c == 78);
}

inline fn valid_nid_chars(nid: const u8[:]) -> bool {
    if nid.len == 0 { return false; }
    if !is_alnum(nid[0]) || !is_alnum(nid[nid.len - 1]) { return false; }
    for i in nid.len {
        let ch = nid[i];
        if !is_alnum(ch) && ch != 45 { return false; }
    }
    return true;
}

inline fn valid_nss(nss: const u8[:]) -> bool {
    if nss.len == 0 { return false; }
    for i in nss.len {
        let ch = nss[i];
        if ch <= 32 || ch >= 127 { return false; }
    }
    return true;
}
