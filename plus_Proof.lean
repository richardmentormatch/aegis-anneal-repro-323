module
prelude
public import Expected
import Anneal.MirSymExec
import Anneal.AiPcc.MirPcc
import Anneal.MirWp.Scalars

namespace Proof

open Trusted.MirAst Trusted.MirSemantics Anneal.MirWp Anneal.MirSymExec
open Anneal.MirTotal

private theorem body0_verified :
    BodyVerified Captured.program 0 Captured.body_0
      (Spec.specs.safety Captured.body_0.identity) :=
  Anneal.AiPcc.AutoProve.bodyVerified_of_autoVerifyAcyclic rfl rfl rfl

private noncomputable def symT : SymScalar := .var 0 .i64 false
private noncomputable def symD : SymScalar := .var 1 .i64 false

private noncomputable def symPlusOut : SymScalar :=
  .binOp .add (.cast .i128 false symT) (.cast .i128 false symD)

private theorem sym_plus_run :
    symRunSteps Captured.body_0 14
      (symEntry Captured.body_0 [.scalar symT, .scalar symD]) =
      .ret (.scalar symPlusOut) := rfl

private noncomputable def plusEnv (t d : Nat) : SymEnv := fun i =>
  if Nat.beq i 0 then .scalar ⟨.i64, false, BitVec.ofNat 128 t⟩
  else .scalar ⟨.i64, false, BitVec.ofNat 128 d⟩

private theorem u64_lt_128 {x : Nat} (hx : x < Spec.u64Modulus) :
    x < Nat.pow 2 128 :=
  Nat.lt_trans hx (by decide)

private theorem sum_lt_128 {t d : Nat}
    (ht : t < Spec.u64Modulus) (hd : d < Spec.u64Modulus) :
    t + d < Nat.pow 2 128 :=
  Nat.lt_of_lt_of_le (Nat.add_lt_add ht hd) (by decide)

private theorem nat_mod_lt_eq {a b : Nat} (h : a < b) : Nat.mod a b = a :=
  Nat.mod_eq_of_lt h

private theorem trunc_i64_of_lt {x : Nat} (hx : x < Spec.u64Modulus) :
    truncateBitsComp .i64 (BitVec.ofNat 128 x) = BitVec.ofNat 128 x := by
  rw [truncateBitsComp_eq]
  apply bitVec_eq_of_toNat_eq
  rw [toNat_truncateBits, Anneal.PureLift.BvLin.bv_toNat_ofNat]
  have hx128 : x < Nat.pow 2 128 := u64_lt_128 hx
  have hMod : intWidthModulus .i64 = Spec.u64Modulus := rfl
  rw [nat_mod_lt_eq hx128, hMod, nat_mod_lt_eq hx]

private theorem cast_u64_to_u128 {x : Nat} (hx : x < Spec.u64Modulus) :
    evalIntToIntCastComp (.scalar ⟨.i64, false, BitVec.ofNat 128 x⟩) (.int .i128 false) =
      .ok (.scalar ⟨.i128, false, BitVec.ofNat 128 x⟩) := by
  rw [evalIntToIntCastComp_eq, evalIntToIntCast_unsigned]
  have hx128 : x < Nat.pow 2 128 := u64_lt_128 hx
  have hToNat : (BitVec.ofNat 128 x).toNat = x := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hx128]
  have hMod64 : intWidthModulus .i64 = Spec.u64Modulus := rfl
  have hMod128 : intWidthModulus .i128 = Nat.pow 2 128 := rfl
  rw [hToNat, hMod64, nat_mod_lt_eq hx, hMod128, nat_mod_lt_eq hx128]

private theorem add_u128_no_overflow {t d : Nat}
    (ht : t < Spec.u64Modulus) (hd : d < Spec.u64Modulus) :
    evalBinOpComp .add
      (.scalar ⟨.i128, false, BitVec.ofNat 128 t⟩)
      (.scalar ⟨.i128, false, BitVec.ofNat 128 d⟩) =
      .ok (.scalar ⟨.i128, false, BitVec.ofNat 128 (t + d)⟩) := by
  have ht128 : t < Nat.pow 2 128 := u64_lt_128 ht
  have hd128 : d < Nat.pow 2 128 := u64_lt_128 hd
  have hSum128 : t + d < Nat.pow 2 128 := sum_lt_128 ht hd
  have hMod128 : intWidthModulus .i128 = Nat.pow 2 128 := rfl
  have htBv : (BitVec.ofNat 128 t).toNat < intWidthModulus .i128 := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq ht128, hMod128]
    exact ht128
  have hdBv : (BitVec.ofNat 128 d).toNat < intWidthModulus .i128 := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hd128, hMod128]
    exact hd128
  rw [evalBinOpComp_eq, evalBinOp_add_unsigned_eq .i128 htBv hdBv]
  have htTo : (BitVec.ofNat 128 t).toNat = t := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq ht128]
  have hdTo : (BitVec.ofNat 128 d).toNat = d := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hd128]
  rw [htTo, hdTo, hMod128, nat_mod_lt_eq hSum128]

private theorem plus_total : Spec.plusMatchesNat Captured.program := by
  intro t d ht hd
  have hSum128 : t + d < Nat.pow 2 128 := sum_lt_128 ht hd
  have hNoWrap : (BitVec.ofNat 128 (t + d)).toNat = t + d := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hSum128]
  have hEq0 : Nat.beq 0 0 = true := rfl
  have hEq1 : Nat.beq 1 0 = false := rfl
  have hArgs :
      ([.scalar symT, .scalar symD] : List SymVal).map
        (SymVal.eval (plusEnv t d)) =
      [.scalar ⟨.i64, false, BitVec.ofNat 128 t⟩,
       .scalar ⟨.i64, false, BitVec.ofNat 128 d⟩] := by
    dsimp only [List.map, SymVal.eval, SymScalar.eval, symT, symD, plusEnv]
    rw [hEq0, hEq1,
        Anneal.MirSymExec.Internal.sym_ite_bool_true,
        Anneal.MirSymExec.Internal.sym_ite_bool_false]
    dsimp only
    rw [trunc_i64_of_lt ht, trunc_i64_of_lt hd]
  have hValid :
      ValidEntryArgs Captured.body_0
        (([.scalar symT, .scalar symD] : List SymVal).map
          (SymVal.eval (plusEnv t d))) := by
    rw [hArgs]
    have ht128 : t < Nat.pow 2 128 := u64_lt_128 ht
    have hd128 : d < Nat.pow 2 128 := u64_lt_128 hd
    have hMod64 : intWidthModulus .i64 = Spec.u64Modulus := rfl
    have htBits : (BitVec.ofNat 128 t).toNat < intWidthModulus .i64 := by
      rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq ht128, hMod64]
      exact ht
    have hdBits : (BitVec.ofNat 128 d).toNat < intWidthModulus .i64 := by
      rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hd128, hMod64]
      exact hd
    exact checkArgsMatch_cons_iff.mpr
      ⟨_, [_], rfl, checkVal_scalar_of_toNat_lt htBits,
        checkArgsMatch_cons_iff.mpr
          ⟨_, [], rfl, checkVal_scalar_of_toNat_lt hdBits, rfl⟩⟩
  have hB := symRunSteps_entry_behavior (p := Captured.program)
    (defId := 0) rfl rfl (plusEnv t d) hValid sym_plus_run
  rw [hArgs] at hB
  have hOut :
      (SymVal.scalar symPlusOut).eval (plusEnv t d) =
      .scalar ⟨.i128, false, BitVec.ofNat 128 (t + d)⟩ := by
    dsimp only [SymVal.eval, SymScalar.eval, symPlusOut, symT, symD, plusEnv]
    rw [hEq0, hEq1,
        Anneal.MirSymExec.Internal.sym_ite_bool_true,
        Anneal.MirSymExec.Internal.sym_ite_bool_false]
    dsimp only
    rw [trunc_i64_of_lt ht, trunc_i64_of_lt hd,
        cast_u64_to_u128 ht, cast_u64_to_u128 hd]
    dsimp only
    rw [add_u128_no_overflow ht hd]
  rw [hOut] at hB
  exact ⟨hNoWrap, hB.2.2.2.2, hB.2.2.2.1, hB.2.2.1⟩

/-- Concrete boundary witness at `(u64::MAX, u64::MAX)`. -/
public theorem plus_u64_max_boundary :
    let u64Max := 18446744073709551615
    let call : Query :=
      { args := [.scalar ⟨.i64, false, BitVec.ofNat 128 u64Max⟩,
                 .scalar ⟨.i64, false, BitVec.ofNat 128 u64Max⟩] }
    Behavior (entryProgForBody Captured.program 0) call
      (.returned ⟨.scalar ⟨.i128, false, BitVec.ofNat 128 (u64Max + u64Max)⟩, ⟨[]⟩⟩) :=
  (plus_total 18446744073709551615 18446744073709551615 (by decide) (by decide)).2.2.2

public theorem verify : Expected.claim := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ?_, plus_total⟩
  intro id body found
  cases id with
  | zero =>
    injection found with hEq
    subst hEq
    exact body0_verified
  | succ _ => cases found

end Proof
