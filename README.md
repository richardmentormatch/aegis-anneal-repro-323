# `aegis-anneal-repro-323` — Frozen Reproducibility Snapshot for `post-quantum-reserve/core#323`

Frozen out-of-tree reproducibility snapshot for [`post-quantum-reserve/core#323`](https://github.com/post-quantum-reserve/core/issues/323), answering follow-up comment [`#7933981363`](https://github.com/post-quantum-reserve/core/issues/323#issuecomment-7933981363) on the Continuon Aegis (`crates/aegis-check`) Google Anneal evaluation memo ([`#7933344221`](https://github.com/post-quantum-reserve/core/issues/323#issuecomment-7933344221)).

- **Snapshot status:** Frozen reproducibility archive for `post-quantum-reserve/core` issue `#323` (no ongoing development).
- **Produced by:** **Antigravity** running **Gemini 3.1 Pro** (`Assisted-by: Antigravity (Gemini 3.1 Pro)`).

## What This Reproduces

Against `post-quantum-reserve/core` commit `be120f9a04993633251a32d1b1d8da333e968e81` and `google/anneal` `anneal-v0.2.0-alpha.19` (`30f745ebcf00f95a8ec8d326aa1d91b1209aca99`):

1. **`plus` (`Profile v1`):** MIR capture and universal Lean 4 proof of exact `Nat` addition equivalence + `u128` overflow-freedom across all `u64` inputs (`--paranoid-quorum`).
2. **`compact_size` (`Profile v1`):** MIR capture and universal Lean 4 proof of equivalence against `Aegis.Checker.compactSize` (`RulesSpec.lean:654`) across all 64-bit `usize` inputs and all 8 threshold boundaries, plus standalone `Lean v4.36.0` (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) 5-kernel replay (`scripts/lean_check.py --paranoid`).
3. **Maintenance Probes:** Refactor A (`let m = n`, `0` proof edits) and Refactor B (dropping `as u64`, 4-line `Proof.lean` repair).
4. **Two-Part `< 253` → `<= 253` Negative Control (`compact_size_Spec.lean` unchanged at `c0374d786b422f9265474693110e18de399cce78453d038bf6d27966af925252`):**
   - **(a) Proof-script AST break:** Unchanged `Proof.lean` fails `lake build Proof` (`exit 1`) after `BinOp.lt` changes to `BinOp.le`.
   - **(b) Kernel-checked semantic refutation (`compact_size_Disproof.lean`):** Evaluates the mutated MIR at `n = 253` (`1` byte instead of `3`), proves `¬ Spec.compactSizeMatchesRulesSpec Captured.program` and `¬ Expected.claim` (`0 sorry`, axioms `[propext]`), and replays across all 5 `Lean v4.36.0` kernels.
5. **Experimental `Profile v2` Diagnostic (`state::step`):** Selected-unit MIR capture, unfiltered crate-scope `core::fmt::Debug` rejection, `excluded_traits: ["core::fmt::Debug"]` 16-body capture, and `execProgV2` `rfl` transition probes (diagnostic only; `state_step_Proof_placeholder.lean` is an unproved placeholder and `state_step_exec_Proof.lean` checks 7 concrete transitions without proving `UnitTheoremV2`).

### Which Steps Run on `Lean v4.35.0` vs. `Lean v4.36.0`

- **Anneal-bundled `Lean v4.35.0` (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`):** Shipped inside `anneal-toolchain-linux-x86_64.tar.zst` (`1f7a3997b2e7f11c714de8eec62beb58b4dc035dd7bfa9cfe1bfd5e8e300e37e`) and locked by Anneal's `foundation-lock.json`. Runs **all `cargo-anneal verify` invocations** — generating `plus_receipt.json` (4-kernel `--paranoid-quorum`), `compact_size_receipt.json`, `compact_size_refactor_a_receipt.json`, Refactor B verification, mutant MIR capture, and the `Profile v2` `state::step` capture/elaboration diagnostics (`reproduce.sh` stages 4, 5, 7 `cargo-anneal`, 8 capture, and 9).
- **Standalone `Lean v4.36.0` (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`):** `post-quantum-reserve/core`'s Gate `G2` toolchain (installed via `elan v4.5.0` `797beeb1244d07a6887942f85b32b5c03339c5a69adbb24ffa6ca747eb6bd5e4`; required because `core/scripts/lean_export.lean` uses `Lean v4.36.0`'s `getObjTagNat`). Runs the **standalone 57-module Lake package** — cold `lake build`, `#print axioms`, `core/scripts/lean_check.py --paranoid` 5-kernel replay of `compact_size`, incremental Refactor A `lake build`, and both parts of the standalone `< 253` → `<= 253` negative control (`lake build Proof` failure + `lake build Disproof`, `#print axioms`, and 5-kernel `lake check --from-export --paranoid` replay of `compact_size_Disproof.lean`; `reproduce.sh` stages 6, 7 Lake, and 8a/8b).

## How to Run (Clean `x86_64` Linux)

Prerequisites (Ubuntu 24.04 / Debian 12+): `git`, `curl`, `tar`, `zstd`, `sha256sum`, `diff`, `python3` (>= 3.11), `bubblewrap` (`bwrap`), and a host Rust toolchain (`cargo` + `rustc` >= 1.88; evaluated with `rustc 1.100.0` `0ef1bc386059596dada8fb65b50425aab2ea637a`) to build `cargo-anneal`.

```bash
sha256sum -c SHA256SUMS
bash reproduce.sh
```

`reproduce.sh` runs in a fresh `mktemp -d` directory, verifies every downloaded archive and git commit by full 64-character SHA-256 or 40-character Git commit SHA, diffs all copied Rust/Lean targets byte-for-byte against `post-quantum-reserve/core` `be120f9a04993633251a32d1b1d8da333e968e81`, and replays all stages with wall-time and `ru_maxrss` telemetry. Set `SKIP_FULL_SCALAR_REPLAY=1` for a fast (~3 min) verification of `SHA256SUMS`, `Lean v4.36.0` builds, `Disproof.lean` 5-kernel replay, and `Profile v2` diagnostics.

## Provenance & Sanitization

Zero original artifacts from `#7933344221` were regenerated: **36** original files (`plus_*`, `compact_size_*`, mutant, refactors A & B, `state_step_*`, `lakefile.toml`, `lean-toolchain`) are byte-identical to `#7933344221`; in `plus_receipt.json` and `compact_size_receipt.json` only the outer `"artifacts"` local directory prefix was normalized to `"target1_plus_art"` / `"target2_compact_size_art"` (verified with `cargo-anneal inspect --check`); **10** replay/patch/disproof/log files (`README.md`, `reproduce.sh`, `stage_anneal_53_modules.sh`, `anneal_53_modules.txt`, `compact_size_Disproof.lean`, `lakefile_disproof.toml`, 3 `.patch` files, path-normalized `checker_and_axiom_logs.txt`), **3** license texts (`LICENSE-APACHE`, `LICENSE-BSD`, `LICENSE-MIT`), and `SHA256SUMS` were added for `#7933981363`.

## Licenses & Third-Party Attribution

- Newly authored evaluation specs, proofs, disproof, and replay scripts: `MIT OR Apache-2.0` ([`LICENSE-MIT`](./LICENSE-MIT), [`LICENSE-APACHE`](./LICENSE-APACHE)).
- Code copied or modified from [`post-quantum-reserve/core`](https://github.com/post-quantum-reserve/core) (`be120f9a04993633251a32d1b1d8da333e968e81`): `plus_lib.rs`, `compact_size_lib.rs`, `compact_size_mutant_lib.rs`, `compact_size_mutant_le253.patch`, `compact_size_refactor_a_lib.rs`, `compact_size_refactor_a.patch`, `compact_size_refactor_b_lib.rs`, `compact_size_refactor_b.patch`, `state_step_lib.rs`, and `def compactSize` in `compact_size_Spec.lean` — `MIT OR Apache-2.0` ([`LICENSE-MIT`](./LICENSE-MIT), [`LICENSE-APACHE`](./LICENSE-APACHE)).
- Files generated by [`google/anneal`](https://github.com/google/anneal) (`30f745ebcf00f95a8ec8d326aa1d91b1209aca99`): `plus_Expected.lean`, `compact_size_Expected.lean`, `state_step_Expected.lean`, `plus_Captured.lean`, `compact_size_Captured.lean`, `compact_size_mutant_Captured.lean`, `compact_size_refactor_a_Captured.lean`, `state_step_Captured.lean`, and `state_step_crate_nodebug_Captured.lean` — `BSD-2-Clause OR Apache-2.0 OR MIT` ([`LICENSE-BSD`](./LICENSE-BSD), [`LICENSE-APACHE`](./LICENSE-APACHE), [`LICENSE-MIT`](./LICENSE-MIT)); the `*_Captured.lean` files are MIR translations of the `post-quantum-reserve/core` functions above.
