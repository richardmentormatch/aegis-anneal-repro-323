module
prelude
public import Expected
import Anneal.MirSymExec
import Anneal.AiPcc.MirPcc
import Anneal.MirWp.Scalars
import Anneal.InitLemmas

namespace Proof

open Trusted.MirAst Trusted.MirSemantics Anneal.MirWp Anneal.MirSymExec
open Anneal.MirTotal

private theorem body0_verified :
    BodyVerified Captured.program 0 Captured.body_0
      (Spec.specs.safety Captured.body_0.identity) :=
  Anneal.AiPcc.AutoProve.bodyVerified_of_autoVerifyAcyclic rfl rfl rfl

private theorem nat_mod_lt_eq {a b : Nat} (h : a < b) : Nat.mod a b = a :=
  Nat.mod_eq_of_lt h

private theorem usize_lt_128 {x : Nat} (hx : x < Spec.usize64Modulus) :
    x < Nat.pow 2 128 :=
  Nat.lt_trans hx (by decide)

private theorem trunc_isize_of_lt {x : Nat} (hx : x < Spec.usize64Modulus) :
    truncateBitsComp .isize (BitVec.ofNat 128 x) = BitVec.ofNat 128 x := by
  rw [truncateBitsComp_eq]
  apply bitVec_eq_of_toNat_eq
  rw [toNat_truncateBits, Anneal.PureLift.BvLin.bv_toNat_ofNat]
  have hx128 : x < Nat.pow 2 128 := usize_lt_128 hx
  have hMod : intWidthModulus .isize = Spec.usize64Modulus := rfl
  rw [nat_mod_lt_eq hx128, hMod, nat_mod_lt_eq hx]

private theorem cast_usize_to_u64 {x : Nat} (hx : x < Spec.usize64Modulus) :
    evalIntToIntCastComp (.scalar ⟨.isize, false, BitVec.ofNat 128 x⟩) (.int .i64 false) =
      .ok (.scalar ⟨.i64, false, BitVec.ofNat 128 x⟩) := by
  rw [evalIntToIntCastComp_eq, evalIntToIntCast_unsigned]
  have hx128 : x < Nat.pow 2 128 := usize_lt_128 hx
  have hToNat : (BitVec.ofNat 128 x).toNat = x := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hx128]
  have hModIsize : intWidthModulus .isize = Spec.usize64Modulus := rfl
  have hMod64 : intWidthModulus .i64 = Spec.usize64Modulus := rfl
  rw [hToNat, hModIsize, nat_mod_lt_eq hx, hMod64, nat_mod_lt_eq hx]

private theorem decide_int_ofNat_lt (a b : Nat) :
    decide (Int.ofNat a < Int.ofNat b) = decide (a < b) := by
  cases h : decide (a < b) with
  | true =>
    have hab : a < b := of_decide_eq_true h
    exact decide_eq_true ((Anneal.InitLemmas.int_ofNat_lt_iff a b).mpr hab)
  | false =>
    have hab : ¬ (a < b) := of_decide_eq_false h
    exact decide_eq_false (fun hInt => hab ((Anneal.InitLemmas.int_ofNat_lt_iff a b).mp hInt))

private theorem decide_int_ofNat_le (a b : Nat) :
    decide (Int.ofNat a ≤ Int.ofNat b) = decide (a ≤ b) := by
  cases h : decide (a ≤ b) with
  | true =>
    have hab : a ≤ b := of_decide_eq_true h
    exact decide_eq_true ((Anneal.InitLemmas.int_ofNat_le_iff a b).mpr hab)
  | false =>
    have hab : ¬ (a ≤ b) := of_decide_eq_false h
    exact decide_eq_false (fun hInt => hab ((Anneal.InitLemmas.int_ofNat_le_iff a b).mp hInt))

private theorem cmp_lt_unsigned (w : IntWidth) {a b : Nat}
    (ha : a < intWidthModulus w) (hb : b < intWidthModulus w) :
    evalBinOpComp .lt
      (.scalar ⟨w, false, BitVec.ofNat 128 a⟩)
      (.scalar ⟨w, false, BitVec.ofNat 128 b⟩) =
      .ok (.bool (decide (a < b))) := by
  have ha128 : a < Nat.pow 2 128 := Nat.lt_of_lt_of_le ha (intWidthModulus_le_pow_128 w)
  have hb128 : b < Nat.pow 2 128 := Nat.lt_of_lt_of_le hb (intWidthModulus_le_pow_128 w)
  have haBv : (BitVec.ofNat 128 a).toNat < intWidthModulus w := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq ha128]; exact ha
  have hbBv : (BitVec.ofNat 128 b).toNat < intWidthModulus w := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hb128]; exact hb
  have haTo : (BitVec.ofNat 128 a).toNat = a := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq ha128]
  have hbTo : (BitVec.ofNat 128 b).toNat = b := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hb128]
  rw [evalBinOpComp_eq, (evalBinOp_cmp_eq w false _ _).2.2.1,
      decodeScalar_unsigned_of_lt haBv, decodeScalar_unsigned_of_lt hbBv,
      haTo, hbTo, decide_int_ofNat_lt]

private theorem cmp_le_unsigned (w : IntWidth) {a b : Nat}
    (ha : a < intWidthModulus w) (hb : b < intWidthModulus w) :
    evalBinOpComp .le
      (.scalar ⟨w, false, BitVec.ofNat 128 a⟩)
      (.scalar ⟨w, false, BitVec.ofNat 128 b⟩) =
      .ok (.bool (decide (a ≤ b))) := by
  have ha128 : a < Nat.pow 2 128 := Nat.lt_of_lt_of_le ha (intWidthModulus_le_pow_128 w)
  have hb128 : b < Nat.pow 2 128 := Nat.lt_of_lt_of_le hb (intWidthModulus_le_pow_128 w)
  have haBv : (BitVec.ofNat 128 a).toNat < intWidthModulus w := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq ha128]; exact ha
  have hbBv : (BitVec.ofNat 128 b).toNat < intWidthModulus w := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hb128]; exact hb
  have haTo : (BitVec.ofNat 128 a).toNat = a := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq ha128]
  have hbTo : (BitVec.ofNat 128 b).toNat = b := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hb128]
  rw [evalBinOpComp_eq, (evalBinOp_cmp_eq w false _ _).2.2.2.1,
      decodeScalar_unsigned_of_lt haBv, decodeScalar_unsigned_of_lt hbBv,
      haTo, hbTo, decide_int_ofNat_le]

private noncomputable def symN : SymScalar := .var 0 .isize false
private noncomputable def c1 : SymBool :=
  .cmp .lt symN (.lit ⟨.isize, false, BitVec.ofNat 128 253⟩)
private noncomputable def c2 : SymBool :=
  .cmp .le symN (.lit ⟨.isize, false, BitVec.ofNat 128 65535⟩)
private noncomputable def c3 : SymBool :=
  .cmp .le (.cast .i64 false symN) (.lit ⟨.i64, false, BitVec.ofNat 128 4294967295⟩)

private noncomputable def pcA : SymBool := symAndCond (.lit true) c1
private noncomputable def pcNot1 : SymBool := symAndCond (.lit true) (.not c1)
private noncomputable def pcB : SymBool := symAndCond pcNot1 c2
private noncomputable def pcNot2 : SymBool := symAndCond pcNot1 (.not c2)
private noncomputable def pcC : SymBool := symAndCond pcNot2 c3
private noncomputable def pcD : SymBool := symAndCond pcNot2 (.not c3)

private noncomputable def retVal (k : Nat) : SymVal :=
  .conc (.scalar ⟨.i64, false, BitVec.ofNat 128 k⟩)

private noncomputable def compactPaths : List (SymBool × SymVal) :=
  [(pcC, retVal 5), (pcD, retVal 9), (pcB, retVal 3), (pcA, retVal 1)]

private theorem sym_compact_paths :
    symRunPaths Captured.body_0 32 (.lit true)
      (symEntry Captured.body_0 [.scalar symN]) =
      some compactPaths := rfl

private noncomputable def compactEnv (n : Nat) : SymEnv :=
  fun _ => .scalar ⟨.isize, false, BitVec.ofNat 128 n⟩

private theorem eval_c1 {n : Nat} (hn : n < Spec.usize64Modulus) :
    c1.eval (compactEnv n) = decide (n < 253) := by
  dsimp only [c1, SymBool.eval, SymScalar.eval, symN, compactEnv]
  have hLit : truncateBitsComp .isize (BitVec.ofNat 128 253) = BitVec.ofNat 128 253 := rfl
  rw [trunc_isize_of_lt hn, hLit,
      cmp_lt_unsigned .isize hn (by decide : 253 < intWidthModulus .isize)]

private theorem eval_c2 {n : Nat} (hn : n < Spec.usize64Modulus) :
    c2.eval (compactEnv n) = decide (n ≤ 65535) := by
  dsimp only [c2, SymBool.eval, SymScalar.eval, symN, compactEnv]
  have hLit : truncateBitsComp .isize (BitVec.ofNat 128 65535) = BitVec.ofNat 128 65535 := rfl
  rw [trunc_isize_of_lt hn, hLit,
      cmp_le_unsigned .isize hn (by decide : 65535 < intWidthModulus .isize)]

private theorem eval_c3 {n : Nat} (hn : n < Spec.usize64Modulus) :
    c3.eval (compactEnv n) = decide (n ≤ 4294967295) := by
  dsimp only [c3, SymBool.eval, SymScalar.eval, symN, compactEnv]
  have hLit : truncateBitsComp .i64 (BitVec.ofNat 128 4294967295) = BitVec.ofNat 128 4294967295 := rfl
  rw [trunc_isize_of_lt hn, cast_usize_to_u64 hn, hLit]
  dsimp only
  rw [cmp_le_unsigned .i64 hn (by decide : 4294967295 < intWidthModulus .i64)]

private theorem bool_and_true_iff {a b : Bool} : (a && b) = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

private theorem bool_not_true_iff {a : Bool} : (!a) = true ↔ a = false := by
  cases a <;> decide

private theorem compactSize_lt_128 (n : Nat) :
    Aegis.Checker.compactSize n < Nat.pow 2 128 := by
  unfold Aegis.Checker.compactSize
  split
  · decide
  · split
    · decide
    · split <;> decide

private theorem lift_executes_total {args : List Val} {ret : Val}
    (hArgs : ValidEntryArgs Captured.body_0 args)
    (hExec : Executes Captured.body_0
      (mkState 0 0 (initLocalsLoop Captured.body_0 args 0 Captured.body_0.locals)) ret) :
    let entry := entryProgForBody Captured.program 0
    let call : Query := { args := args }
    let expected : TerminalOut := .returned ⟨ret, ⟨[]⟩⟩
    SatisfiesPost entry call (fun outcome => outcome = expected) ∧
      (¬ Diverges entry call) ∧
      Behavior entry call expected := by
  let ⟨fuel, hRuns⟩ := executes_iff_wpState.mp hExec
  have hExecProg :
      execProg (entryProgForBody Captured.program 0) fuel { args := args }
        (fun outcome => outcome = .returned ⟨ret, ⟨[]⟩⟩) := by
    unfold execProg
    rw [initState_entryProgForBody (p := Captured.program) (defId := 0) rfl rfl hArgs]
    exact execOutcomeState_entryProg_of_noFault (p := Captured.program) (defId := 0)
      rfl (isSingleFrame0_mkState 0 0 _) hRuns rfl
  have hAll := spec_and_behavior_of_wp_eq (wpProg_of_execProg hExecProg)
  exact ⟨hAll.2.2.2 _ rfl, hAll.2.2.1, hAll.2.1⟩

private theorem compact_size_total : Spec.compactSizeMatchesRulesSpec Captured.program := by
  intro n hn
  have hCs128 : Aegis.Checker.compactSize n < Nat.pow 2 128 := compactSize_lt_128 n
  have hNoWrap : (BitVec.ofNat 128 (Aegis.Checker.compactSize n)).toNat = Aegis.Checker.compactSize n := by
    rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hCs128]
  have hArgs :
      ([.scalar symN] : List SymVal).map (SymVal.eval (compactEnv n)) =
      [.scalar ⟨.isize, false, BitVec.ofNat 128 n⟩] := by
    dsimp only [List.map, SymVal.eval, SymScalar.eval, symN, compactEnv]
    rw [trunc_isize_of_lt hn]
  have hValid :
      ValidEntryArgs Captured.body_0
        [.scalar ⟨.isize, false, BitVec.ofNat 128 n⟩] := by
    have hn128 : n < Nat.pow 2 128 := usize_lt_128 hn
    have hMod : intWidthModulus .isize = Spec.usize64Modulus := rfl
    have hnBits : (BitVec.ofNat 128 n).toNat < intWidthModulus .isize := by
      rw [Anneal.PureLift.BvLin.bv_toNat_ofNat, nat_mod_lt_eq hn128, hMod]
      exact hn
    exact checkArgsMatch_cons_iff.mpr
      ⟨_, [], rfl, checkVal_scalar_of_toNat_lt hnBits, rfl⟩
  let ⟨res, hMem, hResEv, hExec⟩ :=
    symRunPaths_sound rfl sym_compact_paths (compactEnv n) rfl
  rw [symEntry_toState, hArgs] at hExec
  have hExecSpec :
      Executes Captured.body_0
        (mkState 0 0 (initLocalsLoop Captured.body_0
          [.scalar ⟨.isize, false, BitVec.ofNat 128 n⟩] 0 Captured.body_0.locals))
        (.scalar ⟨.i64, false, BitVec.ofNat 128 (Aegis.Checker.compactSize n)⟩) := by
    cases hMem with
    | head _ =>
      -- pcC: ¬(n < 253) ∧ ¬(n ≤ 65535) ∧ (n ≤ 4294967295) -> 5
      dsimp only [pcC] at hResEv
      dsimp only [retVal, SymVal.eval] at hExec
      rw [symAndCond_eval pcNot2 c3 rfl rfl] at hResEv
      let ⟨hNot2, h3⟩ := bool_and_true_iff.mp hResEv
      dsimp only [pcNot2] at hNot2
      rw [symAndCond_eval pcNot1 (.not c2) rfl rfl] at hNot2
      let ⟨hNot1, hNotC2⟩ := bool_and_true_iff.mp hNot2
      dsimp only [pcNot1] at hNot1
      rw [symAndCond_eval (.lit true) (.not c1) rfl rfl] at hNot1
      let ⟨_, hNotC1⟩ := bool_and_true_iff.mp hNot1
      dsimp only [SymBool.eval] at hNotC1 hNotC2
      have hc1f : c1.eval (compactEnv n) = false := bool_not_true_iff.mp hNotC1
      have hc2f : c2.eval (compactEnv n) = false := bool_not_true_iff.mp hNotC2
      rw [eval_c1 hn] at hc1f
      rw [eval_c2 hn] at hc2f
      rw [eval_c3 hn] at h3
      have h1' : ¬ (n < 253) := of_decide_eq_false hc1f
      have h2' : ¬ (n ≤ 65535) := of_decide_eq_false hc2f
      have h3' : n ≤ 4294967295 := of_decide_eq_true h3
      have hCs : Aegis.Checker.compactSize n = 5 := by
        unfold Aegis.Checker.compactSize
        rw [ite_prop_false h1', ite_prop_false h2', ite_prop_true h3']
      rw [hCs]
      exact hExec
    | tail _ hT1 =>
      cases hT1 with
      | head _ =>
        -- pcD: ¬(n < 253) ∧ ¬(n ≤ 65535) ∧ ¬(n ≤ 4294967295) -> 9
        dsimp only [pcD] at hResEv
        dsimp only [retVal, SymVal.eval] at hExec
        rw [symAndCond_eval pcNot2 (.not c3) rfl rfl] at hResEv
        let ⟨hNot2, hNotC3⟩ := bool_and_true_iff.mp hResEv
        dsimp only [pcNot2] at hNot2
        rw [symAndCond_eval pcNot1 (.not c2) rfl rfl] at hNot2
        let ⟨hNot1, hNotC2⟩ := bool_and_true_iff.mp hNot2
        dsimp only [pcNot1] at hNot1
        rw [symAndCond_eval (.lit true) (.not c1) rfl rfl] at hNot1
        let ⟨_, hNotC1⟩ := bool_and_true_iff.mp hNot1
        dsimp only [SymBool.eval] at hNotC1 hNotC2 hNotC3
        have hc1f : c1.eval (compactEnv n) = false := bool_not_true_iff.mp hNotC1
        have hc2f : c2.eval (compactEnv n) = false := bool_not_true_iff.mp hNotC2
        have hc3f : c3.eval (compactEnv n) = false := bool_not_true_iff.mp hNotC3
        rw [eval_c1 hn] at hc1f
        rw [eval_c2 hn] at hc2f
        rw [eval_c3 hn] at hc3f
        have h1' : ¬ (n < 253) := of_decide_eq_false hc1f
        have h2' : ¬ (n ≤ 65535) := of_decide_eq_false hc2f
        have h3' : ¬ (n ≤ 4294967295) := of_decide_eq_false hc3f
        have hCs : Aegis.Checker.compactSize n = 9 := by
          unfold Aegis.Checker.compactSize
          rw [ite_prop_false h1', ite_prop_false h2', ite_prop_false h3']
        rw [hCs]
        exact hExec
      | tail _ hT2 =>
        cases hT2 with
        | head _ =>
          -- pcB: ¬(n < 253) ∧ (n ≤ 65535) -> 3
          dsimp only [pcB] at hResEv
          dsimp only [retVal, SymVal.eval] at hExec
          rw [symAndCond_eval pcNot1 c2 rfl rfl] at hResEv
          let ⟨hNot1, h2⟩ := bool_and_true_iff.mp hResEv
          dsimp only [pcNot1] at hNot1
          rw [symAndCond_eval (.lit true) (.not c1) rfl rfl] at hNot1
          let ⟨_, hNotC1⟩ := bool_and_true_iff.mp hNot1
          dsimp only [SymBool.eval] at hNotC1
          have hc1f : c1.eval (compactEnv n) = false := bool_not_true_iff.mp hNotC1
          rw [eval_c1 hn] at hc1f
          rw [eval_c2 hn] at h2
          have h1' : ¬ (n < 253) := of_decide_eq_false hc1f
          have h2' : n ≤ 65535 := of_decide_eq_true h2
          have hCs : Aegis.Checker.compactSize n = 3 := by
            unfold Aegis.Checker.compactSize
            rw [ite_prop_false h1', ite_prop_true h2']
          rw [hCs]
          exact hExec
        | tail _ hT3 =>
          cases hT3 with
          | head _ =>
            -- pcA: n < 253 -> 1
            dsimp only [pcA] at hResEv
            dsimp only [retVal, SymVal.eval] at hExec
            rw [symAndCond_eval (.lit true) c1 rfl rfl] at hResEv
            let ⟨_, h1⟩ := bool_and_true_iff.mp hResEv
            rw [eval_c1 hn] at h1
            have h1' : n < 253 := of_decide_eq_true h1
            have hCs : Aegis.Checker.compactSize n = 1 := by
              unfold Aegis.Checker.compactSize
              rw [ite_prop_true h1']
            rw [hCs]
            exact hExec
          | tail _ hNil => cases hNil
  have hTot := lift_executes_total hValid hExecSpec
  exact ⟨hNoWrap, hTot.1, hTot.2.1, hTot.2.2⟩

/-- Explicit boundary theorem covering all 8 required thresholds:
    `0`, `252`, `253`, `0xffff`, `0x1_0000`, `0xffff_ffff`, `0x1_0000_0000`, `u64::MAX`. -/
public theorem compact_size_boundaries :
    let run (n out : Nat) : Prop :=
      Behavior (entryProgForBody Captured.program 0)
        { args := [.scalar ⟨.isize, false, BitVec.ofNat 128 n⟩] }
        (.returned ⟨.scalar ⟨.i64, false, BitVec.ofNat 128 out⟩, ⟨[]⟩⟩)
    run 0 1 ∧
    run 252 1 ∧
    run 253 3 ∧
    run 0xffff 3 ∧
    run 0x10000 5 ∧
    run 0xffffffff 5 ∧
    run 0x100000000 9 ∧
    run 0xffffffffffffffff 9 :=
  ⟨(compact_size_total 0 (by decide)).2.2.2,
   (compact_size_total 252 (by decide)).2.2.2,
   (compact_size_total 253 (by decide)).2.2.2,
   (compact_size_total 0xffff (by decide)).2.2.2,
   (compact_size_total 0x10000 (by decide)).2.2.2,
   (compact_size_total 0xffffffff (by decide)).2.2.2,
   (compact_size_total 0x100000000 (by decide)).2.2.2,
   (compact_size_total 0xffffffffffffffff (by decide)).2.2.2⟩

public theorem verify : Expected.claim := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ?_, compact_size_total⟩
  intro id body found
  cases id with
  | zero =>
    injection found with hEq
    subst hEq
    exact body0_verified
  | succ _ => cases found

end Proof
