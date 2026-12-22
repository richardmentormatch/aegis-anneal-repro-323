module
prelude
public import Expected
import Anneal.MirWp.Core

namespace Proof

open Trusted.MirAst Trusted.MirSemantics Anneal.MirWp

private theorem cell_exec (s e : Nat) (out : TerminalOut)
    (h : execProgV2 (entryProgForBody Captured.program 0) 32
          { args := [Spec.statusVal s, Spec.eventVal e] }
          (fun o => o = out)) :
    BehaviorV2 (entryProgForBody Captured.program 0)
      { args := [Spec.statusVal s, Spec.eventVal e] } out :=
  (spec_and_behaviorV2_of_exec_eq
    (p := entryProgForBody Captured.program 0)
    (q := { args := [Spec.statusVal s, Spec.eventVal e] })
    (fuel := 32) (out := out) h).2.1

public theorem step_canaries_verified : Spec.stepCanariesHold Captured.program :=
  ⟨cell_exec 0 0 (Spec.outStay 1) rfl,
   cell_exec 0 1 Spec.outDrop rfl,
   cell_exec 0 2 Spec.outTombstone rfl,
   cell_exec 1 2 (Spec.outStay 2) rfl,
   cell_exec 2 3 (Spec.outStay 3) rfl,
   cell_exec 1 0 Spec.outNone rfl,
   cell_exec 3 1 Spec.outNone rfl⟩

public theorem verify : Expected.claim := by
  have _ := step_canaries_verified
  exact ?_

end Proof
