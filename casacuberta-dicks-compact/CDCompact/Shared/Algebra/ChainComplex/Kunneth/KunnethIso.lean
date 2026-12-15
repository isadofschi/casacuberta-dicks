/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.KunnethProof

/-!
# Künneth for `D = C ⊗ C̃[1]`: `H_{k+1}(D) ≅ M`

The chain map `ε ⊗ 1 : A ⊗ B → B` (`ε` = coefficient sum) on the bidegree-`(0, n)` part:
* `epsT n`: on bigraded chains; `epsT_tensL`, `epsT_tensL_ne`;
* `epsT_dT`: it is a chain map when `ε ∘ dA = 0` (augmented `A`);
* `epsT_act`: it is equivariant.
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex.Tensor

variable {G : Type} [Group G] (A B : PermComplex.{0} G ℤ)

/-- The coefficient sum. -/
noncomputable def εsum {α : Type} : (α →₀ ℤ) →ₗ[ℤ] ℤ := linearCombination ℤ fun _ => 1

@[simp] lemma εsum_single {α : Type} (a : α) (c : ℤ) : εsum (single a c) = c := by
  simp [εsum]

/-- `ε ⊗ 1` on the bidegree-`(0, n)` part. -/
noncomputable def epsT (n : ℕ) : (TT A B →₀ ℤ) →ₗ[ℤ] (B.S (n + 2) →₀ ℤ) :=
  linearCombination ℤ fun c =>
    if h : c.1 = (0, n) then
      single (cast (congrArg (fun p : ℕ × ℕ => B.S (p.2 + 2)) h) c.2.2) 1
    else 0

lemma epsT_single_mk (n : ℕ) (a : A.S (0 + 2)) (b : B.S (n + 2)) (m : ℤ) :
    epsT A B n (single (mk A B 0 n a b) m) = single b m := by
  rw [epsT, linearCombination_single, dif_pos rfl, cast_eq, smul_single_one]

lemma epsT_single_ne (n i j : ℕ) (hij : (i, j) ≠ (0, n)) (a : A.S (i + 2)) (b : B.S (j + 2))
    (m : ℤ) : epsT A B n (single (mk A B i j a b) m) = 0 := by
  rw [epsT, linearCombination_single, dif_neg hij, smul_zero]

lemma epsT_tensL (n : ℕ) (x : A.S (0 + 2) →₀ ℤ) (y : B.S (n + 2) →₀ ℤ) :
    epsT A B n (tensL A B 0 n x y) = εsum x • y := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx', add_smul]
  | single a c =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy', smul_add]
    | single b e => rw [tensL_single, epsT_single_mk, εsum_single, smul_single, smul_eq_mul]

lemma epsT_tensL_ne (n i j : ℕ) (hij : (i, j) ≠ (0, n)) (x : A.S (i + 2) →₀ ℤ)
    (y : B.S (j + 2) →₀ ℤ) : epsT A B n (tensL A B i j x y) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx', add_zero]
  | single a c =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy', add_zero]
    | single b e => rw [tensL_single, epsT_single_ne A B n i j hij]

variable {A B}

/-- **`ε ⊗ 1` is a chain map** when `ε ∘ dA = 0` in dimension `1`. -/
theorem epsT_dT (hε : ∀ x : A.S 3 →₀ ℤ, εsum (A.d 2 x) = 0) (n : ℕ) (z : TT A B →₀ ℤ) :
    epsT A B n (dT A B z) = B.d (n + 2) (epsT A B (n + 1) z) := by
  have hne : ∀ (r i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ),
      ¬ (i = 0 ∧ j = r) → epsT A B r (tensL A B i j x y) = 0 := fun r i j x y h =>
    epsT_tensL_ne A B r i j (by simpa [Prod.ext_iff] using h) x y
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single c m =>
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    have hc : single (⟨(i, j), a, b⟩ : TT A B) m = tensL A B i j (single a m) (single b 1) := by
      rw [tensL_single, mul_one]
    rw [hc, dT_tensL, map_add, map_smul]
    by_cases hij : i = 0 ∧ j = n + 1
    · obtain ⟨rfl, rfl⟩ := hij
      simp only [H, V, map_zero, zero_add, pow_zero, one_smul]
      rw [epsT_tensL, epsT_tensL, map_smul]
    · rw [hne (n + 1) i j _ _ hij, map_zero]
      rcases i with _ | i <;> rcases j with _ | j
      · simp [H, V]
      · simp only [H, V, map_zero, zero_add, pow_zero, one_smul]
        exact hne n 0 j _ _ (by omega)
      · simp only [H, V, map_zero, smul_zero, add_zero]
        by_cases hi : i = 0 ∧ 0 = n
        · obtain ⟨rfl, rfl⟩ := hi
          rw [epsT_tensL, show εsum (A.d (0 + 2) (single a m)) = 0 from hε _, zero_smul]
        · exact hne n i 0 _ _ hi
      · simp only [H, V]
        rw [hne n (i + 1) j _ _ (by omega), smul_zero, add_zero]
        by_cases hi : i = 0 ∧ j + 1 = n
        · obtain ⟨rfl, rfl⟩ := hi
          rw [epsT_tensL, show εsum (A.d (0 + 2) (single a m)) = 0 from hε _, zero_smul]
        · exact hne n i (j + 1) _ _ hi

/-- **`ε ⊗ 1` is equivariant.** -/
theorem epsT_act (n : ℕ) (g : G) (z : TT A B →₀ ℤ) :
    epsT A B n (act ℤ g z) = act ℤ g (epsT A B n z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single c m =>
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    rw [act_single, show g • (⟨(i, j), a, b⟩ : TT A B) = mk A B i j (g • a) (g • b) from rfl]
    by_cases hij : (i, j) = (0, n)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hij
      rw [epsT_single_mk, show (⟨(0, j), a, b⟩ : TT A B) = mk A B 0 j a b from rfl,
        epsT_single_mk, act_single]
    · rw [epsT_single_ne A B n i j hij, show (⟨(i, j), a, b⟩ : TT A B) = mk A B i j a b from rfl,
        epsT_single_ne A B n i j hij, map_zero]

/-! ### On the chains of `D = C ⊗ C̃[1]` -/

section D

variable (C : PermComplex.{0} G ℤ)


noncomputable instance instMulActionPg (A B : PermComplex.{0} G ℤ) (n : ℕ) :
    MulAction G {x // x ∈ Pg A B n} := (tensorC A B).mulAction n

/-- `ε ⊗ 1` on the chains of `D` in total dimension `n`. -/
noncomputable def epsD (n : ℕ) : ((tensorC C (shiftC C)).S (n + 2) →₀ ℤ) →ₗ[ℤ] ((shiftC C).S (n + 2) →₀ ℤ) :=
  epsT C (shiftC C) n ∘ₗ lmapDomain ℤ ℤ Subtype.val

lemma mapDomain_val_act (n : ℕ) (g : G) (y : (tensorC C (shiftC C)).S n →₀ ℤ) :
    mapDomain Subtype.val (act ℤ g y) = act ℤ g (mapDomain Subtype.val y) := by
  show mapDomain Subtype.val (mapDomain (g • ·) y) = mapDomain (g • ·) (mapDomain Subtype.val y)
  calc mapDomain Subtype.val (mapDomain (g • ·) y)
      = mapDomain (Subtype.val ∘ (fun x : (tensorC C (shiftC C)).S n => g • x)) y := mapDomain_comp.symm
    _ = mapDomain ((fun x : TT C (shiftC C) => g • x) ∘ Subtype.val) y := rfl
    _ = mapDomain (g • ·) (mapDomain Subtype.val y) := mapDomain_comp

lemma epsD_act (n : ℕ) (g : G) (y : (tensorC C (shiftC C)).S (n + 2) →₀ ℤ) :
    epsD C n (act ℤ g y) = act ℤ g (epsD C n y) := by
  show epsT C (shiftC C) n (mapDomain Subtype.val (act ℤ g y)) =
    act ℤ g (epsT C (shiftC C) n (mapDomain Subtype.val y))
  rw [mapDomain_val_act, epsT_act]

/-- For augmented `C`, `ε ∘ d = 0` in dimension `1`. -/
lemma εsum_d_two (hA : C.IsAug) (x : C.S 3 →₀ ℤ) : εsum (C.d 2 x) = 0 := by
  have h1 : ∀ y : C.S 2 →₀ ℤ, C.d 1 y = εsum y • single hA.point.choose 1 := by
    intro y
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => rw [map_add, hy, hy', map_add, add_smul]
    | single v c =>
      rw [show single v c = c • single v (1 : ℤ) by rw [smul_single_one], map_smul,
        hA.aug v hA.point.choose, map_smul, εsum_single, smul_eq_mul, mul_one]
  have := C.dd 1 x
  rw [h1] at this
  have h := congrArg (fun f => f hA.point.choose) this
  simpa using h

lemma epsD_comm (hA : C.IsAug) (n : ℕ) (y : (tensorC C (shiftC C)).S (n + 3) →₀ ℤ) :
    (shiftC C).d (n + 2) (epsD C (n + 1) y) = epsD C n ((tensorC C (shiftC C)).d (n + 2) y) := by
  show (shiftC C).d (n + 2) (epsT C (shiftC C) (n + 1) (mapDomain Subtype.val y)) =
    epsT C (shiftC C) n (mapDomain Subtype.val ((tensorC C (shiftC C)).d (n + 2) y))
  rw [show mapDomain Subtype.val ((tensorC C (shiftC C)).d (n + 2) y) =
      dT C (shiftC C) (mapDomain Subtype.val y) from (dT_comm C (shiftC C) (n + 2) y).symm,
    epsT_dT (fun x => εsum_d_two C hA x)]

/-- A chain of vertices with augmentation `1` exists when `C` is exact at the augmentation. -/
lemma exists_εsum_eq_one (hA : C.IsAug)
    (h0 : ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) 0) :
    ∃ w : C.S 2 →₀ ℤ, εsum w = 1 := by
  obtain ⟨w, -, hw⟩ := h0 (single hA.point.choose 1) Submodule.mem_top
    (Finsupp.ext fun a => (hA.empty0.false a).elim)
  refine ⟨w, ?_⟩
  have h1 : ∀ y : C.S 2 →₀ ℤ, C.d 1 y = εsum y • single hA.point.choose 1 := by
    intro y
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => rw [map_add, hy, hy', map_add, add_smul]
    | single v c =>
      rw [show single v c = c • single v (1 : ℤ) by rw [smul_single_one], map_smul,
        hA.aug v hA.point.choose, map_smul, εsum_single, smul_eq_mul, mul_one]
  rw [h1, smul_single_one] at hw
  simpa using congrArg (fun f => f hA.point.choose) hw

variable {C}

/-- **`PiA (PiB ·)` in total dimension `k + 1`**: `x₀ ⊗ πB (ε ⊗ 1)`. -/
lemma PiA_PiB_eq_epsT {k : ℕ} (P : ProjData C k) (z : TT C (shiftC C) →₀ ℤ)
    (hz : z ∈ supported ℤ ℤ (Q C (shiftC C) (k + 1))) :
    PiA C (shiftC C) P.πA (PiB C (shiftC C) P.πB z) =
      tensL C (shiftC C) 0 (k + 1) P.x₀ (P.πB (k + 1) (epsT C (shiftC C) (k + 1) z)) := by
  have : supported ℤ ℤ (Q C (shiftC C) (k + 1)) ≤ LinearMap.ker
      ((PiA C (shiftC C) P.πA).comp (PiB C (shiftC C) P.πB) -
        ((tensL C (shiftC C) 0 (k + 1) P.x₀).comp (P.πB (k + 1))).comp (epsT C (shiftC C) (k + 1))) := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨⟨⟨i, j⟩, a, b⟩, hc, rfl⟩
    change i + j = k + 1 at hc
    rw [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]
    simp only [LinearMap.comp_apply]
    erw [PiA_PiB_single]
    by_cases hij : i = 0
    · subst hij
      obtain rfl : j = k + 1 := by omega
      rw [epsT_single_mk, P.πA0_eq]
      simp only [linearCombination_single, smul_eq_mul, mul_one, one_smul]
    · rw [P.πB_zero j (by omega), epsT_single_ne C (shiftC C) (k + 1) i j (by simp [hij])]
      simp
  have h := this hz
  rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero] at h
  exact h

end D

/-- `mapDomain val` turns the differential of `A ⊗ B` into `dT`. -/
lemma mapDomain_val_d (A B : PermComplex.{0} G ℤ) (m : ℕ) (y : (tensorC A B).S (m + 1) →₀ ℤ) :
    mapDomain Subtype.val ((tensorC A B).d m y) = dT A B (mapDomain Subtype.val y) :=
  (dT_comm A B m y).symm

/-! ### `H_{k+1}(D) ≅ M` -/

section IsoK1

variable {C : PermComplex.{0} G ℤ} {k : ℕ}

/-- **Surjectivity on cycles**: every cycle of `C̃[1]` in dimension `k + 1` is `(ε ⊗ 1)` of a
cycle of `D`, namely `w₀ ⊗ z` with `ε(w₀) = 1`. -/
lemma epsD_surj (hA : C.IsAug) (h0 : ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) 0)
    (z : (shiftC C).S (k + 3) →₀ ℤ) (hz : (shiftC C).d (k + 2) z = 0) :
    ∃ y : (tensorC C (shiftC C)).S (k + 3) →₀ ℤ,
      (tensorC C (shiftC C)).d (k + 2) y = 0 ∧ epsD C (k + 1) y = z := by
  obtain ⟨w, hw⟩ := exists_εsum_eq_one C hA h0
  set Y := tensL C (shiftC C) 0 (k + 1) w z
  have hY : Y ∈ supported ℤ ℤ (Pg C (shiftC C) (k + 3)) := by
    have := tensL_mem_Q C (shiftC C) 0 (k + 1) w z
    rwa [zero_add] at this
  refine ⟨subtypeDomain (· ∈ Pg C (shiftC C) (k + 3)) Y, ?_, ?_⟩
  · apply mapDomain_injective Subtype.val_injective
    erw [mapDomain_val_d, mapDomain_subtypeDomain_subtype hY, mapDomain_zero, dT_tensL]
    simp only [H, V, pow_zero, one_smul, zero_add]
    rw [show (shiftC C).d (k + 2) z = 0 from hz, map_zero]
  · show epsT C (shiftC C) (k + 1) (mapDomain Subtype.val (subtypeDomain _ Y)) = z
    rw [mapDomain_subtypeDomain_subtype hY, epsT_tensL, hw, one_smul]

/-- **Injectivity on homology**: a cycle of `D` whose image under `ε ⊗ 1` bounds, bounds. -/
lemma epsD_inj (P : ProjData C k) (y : (tensorC C (shiftC C)).S (k + 3) →₀ ℤ)
    (hy : (tensorC C (shiftC C)).d (k + 2) y = 0) (w : (shiftC C).S (k + 4) →₀ ℤ)
    (hw : epsD C (k + 1) y = (shiftC C).d (k + 3) w) :
    ∃ v : (tensorC C (shiftC C)).S (k + 4) →₀ ℤ, y = (tensorC C (shiftC C)).d (k + 3) v := by
  set Y := mapDomain Subtype.val y
  have hYQ : Y ∈ supported ℤ ℤ (Q C (shiftC C) (k + 1)) := mapDomain_val_mem y
  have hdY : dT C (shiftC C) Y = 0 := by
    show dT C (shiftC C) (mapDomain Subtype.val y) = 0
    erw [← mapDomain_val_d, hy, mapDomain_zero]
  have hce := cycle_eq P.hA0 P.hAs P.hB0 P.hBs P.hdπ P.hπd Y hdY
  rw [PiA_PiB_eq_epsT P Y hYQ, show epsT C (shiftC C) (k + 1) Y = epsD C (k + 1) y from rfl, hw,
    P.hπd (k + 1) w, map_zero, add_zero] at hce
  set U := HTB C (shiftC C) P.hB Y + HTA C (shiftC C) P.hA (PiB C (shiftC C) P.πB Y)
  have hU : U ∈ supported ℤ ℤ (Pg C (shiftC C) (k + 4)) :=
    Submodule.add_mem _ (HTB_mem_Q P.hB (k + 1) Y hYQ)
      (HTA_mem_Q P.hA (k + 1) _ (by simpa using PiB_mem_Q P.πB (k + 1) Y hYQ))
  refine ⟨subtypeDomain (· ∈ Pg C (shiftC C) (k + 4)) U, ?_⟩
  apply mapDomain_injective Subtype.val_injective
  erw [mapDomain_val_d, mapDomain_subtypeDomain_subtype hU]
  exact hce

/-- **`H_{k+1}(C ⊗ C̃[1]) ≅ H̃_k(C)`**, as `ℤ[G]`-modules, via `ε ⊗ 1`. -/
noncomputable def homC_tensor_equiv_k1 [Finite G] (P : ProjData C k) (hA : C.IsAug)
    (h0 : ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) 0) :
    HomC (tensorC C (shiftC C)).dG (k + 3) ≃ₗ[MonoidAlgebra ℤ G] HomC C.dG (k + 2) :=
  homCEquivOf (dC := (tensorC C (shiftC C)).dG) (dD := (shiftC C).dG) (k + 2)
    (liftG (epsD C (k + 1)) (epsD_act C (k + 1))) (liftG (epsD C k) (epsD_act C k))
    (liftG (epsD C (k + 2)) (epsD_act C (k + 2)))
    (fun x => (permRep G _).asModuleEquiv.injective (by
      rw [dG_apply, liftG_apply, liftG_apply, dG_apply]
      exact epsD_comm C hA k _))
    (fun x => (permRep G _).asModuleEquiv.injective (by
      rw [dG_apply, liftG_apply, liftG_apply, dG_apply]
      exact epsD_comm C hA (k + 1) _))
    (fun z hz => by
      have hz' : (shiftC C).d (k + 2) ((permRep G _).asModuleEquiv z) = 0 := by
        rw [← dG_apply, hz, map_zero]
      obtain ⟨y, hy, hyz⟩ := epsD_surj hA h0 _ hz'
      refine ⟨(permRep G _).asModuleEquiv.symm y, ?_, 0, ?_⟩
      · apply (permRep G _).asModuleEquiv.injective
        rw [dG_apply, LinearEquiv.apply_symm_apply, hy, map_zero]
      · rw [map_zero, sub_eq_zero]
        apply (permRep G _).asModuleEquiv.injective
        rw [liftG_apply, LinearEquiv.apply_symm_apply, hyz])
    (fun x hx w hw => by
      have hx' : (tensorC C (shiftC C)).d (k + 2) ((permRep G _).asModuleEquiv x) = 0 := by
        rw [← dG_apply, hx, map_zero]
      have hw' : epsD C (k + 1) ((permRep G _).asModuleEquiv x) =
          (shiftC C).d (k + 3) ((permRep G _).asModuleEquiv w) := by
        rw [← liftG_apply (epsD C (k + 1)) (epsD_act C (k + 1)), hw, dG_apply]
      obtain ⟨v, hv⟩ := epsD_inj P _ hx' _ hw'
      refine ⟨(permRep G _).asModuleEquiv.symm v, ?_⟩
      apply (permRep G _).asModuleEquiv.injective
      rw [dG_apply, LinearEquiv.apply_symm_apply, ← hv])

end IsoK1

end CDCompact.Smith.PermComplex.Tensor
