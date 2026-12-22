module
prelude
public import Trusted.MirSemantics

@[expose] public section

namespace Aegis.Checker

/-- Verbatim from `lean/aegis-checker/AegisChecker/RulesSpec.lean:654`. -/
def compactSize (n : Nat) : Nat :=
  if n < 253 then 1 else if n ≤ 0xffff then 3 else if n ≤ 0xffffffff then 5 else 9

end Aegis.Checker

namespace Spec

open Trusted.MirAst Trusted.MirSemantics

def usize64Modulus : Nat := 18446744073709551616

def expectedCompactSizeReturn (n : Nat) : TerminalOut :=
  .returned ⟨.scalar ⟨.i64, false, BitVec.ofNat 128 (Aegis.Checker.compactSize n)⟩, ⟨[]⟩⟩

noncomputable def compactSizeMatchesRulesSpec (program : Program) : Prop :=
  let entry := entryProgForBody program 0
  ∀ (n : Nat),
    n < usize64Modulus →
    let call : Query :=
      { args := [.scalar ⟨.isize, false, BitVec.ofNat 128 n⟩] }
    let expected := expectedCompactSizeReturn n
    (BitVec.ofNat 128 (Aegis.Checker.compactSize n)).toNat = Aegis.Checker.compactSize n ∧
      SatisfiesPost entry call (fun outcome => outcome = expected) ∧
      (¬ Diverges entry call) ∧
      Behavior entry call expected

noncomputable def specs : Specs := ⟨fun _ _ => True, compactSizeMatchesRulesSpec⟩

end Spec

end
