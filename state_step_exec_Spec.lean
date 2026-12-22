module
prelude
public import Trusted.MirSemantics

@[expose] public section

namespace Spec

open Trusted.MirAst Trusted.MirSemantics

def statusTy : EnumTy :=
  { id := 550749675
    discrWidth := .isize
    discrSigned := true
    tagRepr := .scalar .i8 false
    discriminants := [0, 1, 2, 3] }

def eventTy : EnumTy :=
  { id := 4015392217
    discrWidth := .isize
    discrSigned := true
    tagRepr := .scalar .i8 false
    discriminants := [0, 1, 2, 3, 4] }

def statusVal (s : Nat) : Val := .enumVal statusTy s
def eventVal (e : Nat) : Val := .enumVal eventTy e

def outNone : TerminalOut :=
  .returned ⟨.adtVal 0 (.tuple []), ⟨[]⟩⟩
def outStay (s : Nat) : TerminalOut :=
  .returned ⟨.adtVal 1 (.tuple [.adtVal 0 (.tuple [statusVal s])]), ⟨[]⟩⟩
def outDrop : TerminalOut :=
  .returned ⟨.adtVal 1 (.tuple [.adtVal 1 (.tuple [])]), ⟨[]⟩⟩
def outTombstone : TerminalOut :=
  .returned ⟨.adtVal 1 (.tuple [.adtVal 2 (.tuple [])]), ⟨[]⟩⟩

def stepCanariesHold (p : Program) : Prop :=
  let ep := entryProgForBody p 0
  -- (Held=0, Release=0) -> Some(Stay(Released=1))
  BehaviorV2 ep { args := [statusVal 0, eventVal 0] } (outStay 1) ∧
  -- (Held=0, Cancel=1) -> Some(Drop)
  BehaviorV2 ep { args := [statusVal 0, eventVal 1] } outDrop ∧
  -- (Held=0, SpentByOther=2) -> Some(Tombstone)
  BehaviorV2 ep { args := [statusVal 0, eventVal 2] } outTombstone ∧
  -- (Released=1, SpentByOther=2) -> Some(Stay(Voided=2))
  BehaviorV2 ep { args := [statusVal 1, eventVal 2] } (outStay 2) ∧
  -- (Voided=2, SpentBySelf=3) -> Some(Stay(Mined=3))
  BehaviorV2 ep { args := [statusVal 2, eventVal 3] } (outStay 3) ∧
  -- (Released=1, Release=0) -> None
  BehaviorV2 ep { args := [statusVal 1, eventVal 0] } outNone ∧
  -- (Mined=3, Cancel=1) -> None
  BehaviorV2 ep { args := [statusVal 3, eventVal 1] } outNone

def specs : SpecsV2 :=
  { safety := fun _ _ => True
    property := stepCanariesHold }

end Spec

end
