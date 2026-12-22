/// A time sum with Lean's exact `Nat` semantics: in `u128` it cannot overflow,
/// so no comparison flips near `u64::MAX`.
fn plus(t: u64, d: u64) -> u128 {
    t as u128 + d as u128
}
