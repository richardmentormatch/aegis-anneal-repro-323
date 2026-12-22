fn compact_size(n: usize) -> u64 {
    let m = n;
    if m < 253 {
        1
    } else if n <= 0xffff {
        3
    } else if n as u64 <= 0xffff_ffff {
        5
    } else {
        9
    }
}
