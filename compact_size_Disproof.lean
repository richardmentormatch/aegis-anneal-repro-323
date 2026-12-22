module
prelude
public import Expected
public import Anneal.MirWp.Core

@[expose] public section

namespace Disproof

open Trusted.MirAst Trusted.MirSemantics Anneal.MirWp

/-- Concrete boundary query `n = 253` (`0xfd`), the exact CompactSize 1-byte / 3-byte threshold. -/
def call253 : Query :=
  { args := [.scalar ⟨.isize, false, BitVec.ofNat 128 253⟩] }

/-- Actual terminal output of the `< 253` -> `<= 253` mutated MIR at `n = 253` (`1` byte). -/
def mutantOut253 : TerminalOut :=
  .returned ⟨.scalar ⟨.i64, false, BitVec.ofNat 128 1⟩, ⟨[]⟩⟩

/-- Reference `Aegis.Checker.compactSize` (`RulesSpec.lean:654`) requires `3` bytes at `n = 253`. -/
theorem rules_spec_at_253 : Aegis.Checker.compactSize 253 = 3 := rfl

/-- Deterministic fuel-bounded MIR evaluation of the mutated `Captured.program` at `n = 253`
    returns `1` in ≤ 16 small steps. -/
theorem mutant_exec_at_253 :
    execProg (entryProgForBody Captured.program 0) 16 call253
      (fun outcome => outcome = mutantOut253) := rfl

/-- Operational behavior witness: in `Trusted.MirSemantics`, the mutated `Captured.program`
    exhibits `Behavior ... call253 (.returned 1)`. -/
theorem mutant_behavior_at_253 :
    Behavior (entryProgForBody Captured.program 0) call253 mutantOut253 :=
  (spec_and_behavior_of_wp_eq (wpProg_of_execProg mutant_exec_at_253)).2.1

private def outReturnBits : TerminalOut → Nat
  | .returned ⟨.scalar s, _⟩ => s.bits.toNat
  | _ => 0

/-- Kernel-checked semantic refutation of the unchanged `Spec.compactSizeMatchesRulesSpec`
    on the `< 253` -> `<= 253` mutated `Captured.program`. -/
theorem mutant_refutes_spec : ¬ Spec.compactSizeMatchesRulesSpec Captured.program := by
  intro hSpec
  have h253 := hSpec 253 (by decide)
  have hSat : SatisfiesPost (entryProgForBody Captured.program 0) call253
      (fun outcome => outcome = Spec.expectedCompactSizeReturn 253) := h253.2.1
  have hEq : mutantOut253 = Spec.expectedCompactSizeReturn 253 :=
    hSat.2 mutantOut253 mutant_behavior_at_253
  have hBits : outReturnBits mutantOut253 = outReturnBits (Spec.expectedCompactSizeReturn 253) :=
    congrArg outReturnBits hEq
  exact absurd hBits (by decide)

/-- Kernel-checked refutation of the top-level Anneal `Expected.claim`
    (`Trusted.MirSemantics.UnitTheorem ⟨Captured.program, Spec.specs⟩`)
    with `Spec.lean` and `Expected.lean` byte-identical to the passing run. -/
theorem mutant_refutes_unit_theorem : ¬ Expected.claim :=
  fun hClaim => mutant_refutes_spec hClaim.2.2.2.2.2.2.2

end Disproof

end
