namespace id_urn_core;
import std;

inline fn is_alnum(b: u8) -> bool {
    return (b >= 48 && b <= 57) || ((b | 32) >= 97 && (b | 32) <= 122);
}

inline fn ascii_lower(b: u8) -> u8 {
    return if b >= 65 && b <= 90 { b + 32 } else { b };
}

inline fn has_urn_prefix(s: const u8[:]) -> bool {
    if s.len < 4 || s[3] != 58 { return false; }
    return (s[0] | 32) == 117 && (s[1] | 32) == 114 && (s[2] | 32) == 110;
}

inline fn valid_nid_chars(nid: const u8[:]) -> bool {
    let n = nid.len;
    if n < 2 || n > 32 { return false; }
    if !is_alnum(nid[0]) || !is_alnum(nid[n - 1]) { return false; }
    for i in 1..(n - 1) {
        let ch = nid[i];
        if !is_alnum(ch) && ch != 45 { return false; }
    }
    return true;
}

inline fn valid_nss(nss: const u8[:]) -> bool {
    let n = nss.len;
    if n == 0 { return false; }
    for i in 0..n {
        let ch = nss[i];
        if ch <= 32 || ch >= 127 { return false; }
    }
    return true;
}
