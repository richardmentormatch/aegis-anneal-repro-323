module
prelude
public import Trusted.MirSemantics

@[expose] public section

namespace Spec

open Trusted.MirAst Trusted.MirSemantics

def u64Modulus : Nat := 18446744073709551616

def expectedPlusReturn (t d : Nat) : TerminalOut :=
  .returned ⟨.scalar ⟨.i128, false, BitVec.ofNat 128 (t + d)⟩, ⟨[]⟩⟩

noncomputable def plusMatchesNat (program : Program) : Prop :=
  let entry := entryProgForBody program 0
  ∀ (t d : Nat),
    t < u64Modulus →
    d < u64Modulus →
    let call : Query :=
      { args := [.scalar ⟨.i64, false, BitVec.ofNat 128 t⟩,
                 .scalar ⟨.i64, false, BitVec.ofNat 128 d⟩] }
    let expected := expectedPlusReturn t d
    (BitVec.ofNat 128 (t + d)).toNat = t + d ∧
      SatisfiesPost entry call (fun outcome => outcome = expected) ∧
      (¬ Diverges entry call) ∧
      Behavior entry call expected

noncomputable def specs : Specs := ⟨fun _ _ => True, plusMatchesNat⟩

end Spec

end
