/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.KunnethIso

/-!
# Künneth for `D = C ⊗ C̃[1]`: `H_{2k+1}(D) ≅ M ⊗ M`

Raw level (ℤ-modules, `Hr` = raw homology):
* `tensL_cycle`: `a ⊗ b` of a `k`-cycle of `C` and a `(k+1)`-cycle of `C̃[1]` (also a cycle of
  `C` at the same index) is a cycle of `D`;
* `tensL_bdry_left`, `tensL_bdry_right`: boundaries tensored with cycles are boundaries.
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

namespace CDCompact.Smith.PermComplex.Tensor

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ} {k : ℕ}

/-- `a ⊗ b` of cycles is a cycle. -/
lemma tensL_cycle (a : C.S (k + 2) →₀ ℤ) (ha : C.d (k + 1) a = 0)
    (b : (shiftC C).S (k + 1 + 2) →₀ ℤ) (hb : (shiftC C).d (k + 2) b = 0) :
    dT C (shiftC C) (tensL C (shiftC C) k (k + 1) a b) = 0 := by
  rw [dT_tensL]
  rcases k with _ | k
  · simp only [H, V, zero_add, pow_zero, one_smul]
    rw [hb, map_zero]
  · simp only [H, V]
    rw [show C.d (k + 2) a = 0 from ha, hb, map_zero, map_zero, LinearMap.zero_apply, smul_zero,
      add_zero]

/-- `(d u) ⊗ b = dT(u ⊗ b)` for a cycle `b`. -/
lemma tensL_bdry_left (u : C.S (k + 3) →₀ ℤ) (b : (shiftC C).S (k + 1 + 2) →₀ ℤ)
    (hb : (shiftC C).d (k + 2) b = 0) :
    tensL C (shiftC C) k (k + 1) (C.d (k + 2) u) b =
      dT C (shiftC C) (tensL C (shiftC C) (k + 1) (k + 1) u b) := by
  rw [dT_tensL]
  simp only [H, V]
  rw [hb, map_zero, smul_zero, add_zero]

/-- `a ⊗ (d u) = ± dT(a ⊗ u)` for a cycle `a`. -/
lemma tensL_bdry_right (a : C.S (k + 2) →₀ ℤ) (ha : C.d (k + 1) a = 0)
    (u : (shiftC C).S (k + 2 + 2) →₀ ℤ) :
    tensL C (shiftC C) k (k + 1) a ((shiftC C).d (k + 3) u) =
      ((-1 : ℤ) ^ k) • dT C (shiftC C) (tensL C (shiftC C) k (k + 2) a u) := by
  rw [dT_tensL, smul_add, smul_smul, ← pow_add, ← two_mul, pow_mul]
  simp only [neg_one_sq, one_pow, one_smul]
  rcases k with _ | k
  · simp only [H, V, smul_zero, zero_add]
  · simp only [H, V]
    rw [show C.d (k + 2) a = 0 from ha, map_zero, LinearMap.zero_apply, smul_zero, zero_add]

/-! ### The map `κ : H̃_k(C) ⊗ H̃_k(C) → H_{2k+1}(D)` (raw) -/

variable (C k)

lemma tensL_mem_Pg_mid (a : C.S (k + 2) →₀ ℤ) (b : (shiftC C).S (k + 1 + 2) →₀ ℤ) :
    tensL C (shiftC C) k (k + 1) a b ∈ supported ℤ ℤ (Pg C (shiftC C) (2 * k + 3)) := by
  have := tensL_mem_Q C (shiftC C) k (k + 1) a b
  rwa [show k + (k + 1) = 2 * k + 1 by omega] at this

/-- The cycle `a ⊗ b` of `D`, for cycles `a, b` of `C` at `C.S (k + 2)`. -/
noncomputable def cycTensor : Zr C.d (k + 1) →ₗ[ℤ] Zr C.d (k + 1) →ₗ[ℤ]
    Zr (tensorC C (shiftC C)).d (2 * k + 2) :=
  LinearMap.mk₂ ℤ (fun a b => ⟨lsubtypeDomain (Pg C (shiftC C) (2 * k + 3))
      (tensL C (shiftC C) k (k + 1) a.1 b.1), by
        show (tensorC C (shiftC C)).d (2 * k + 2) _ = 0
        apply mapDomain_injective Subtype.val_injective
        erw [mapDomain_val_d, mapDomain_subtypeDomain_subtype (tensL_mem_Pg_mid C k a.1 b.1),
          mapDomain_zero]
        exact tensL_cycle a.1 (LinearMap.mem_ker.mp a.2) b.1 (LinearMap.mem_ker.mp b.2)⟩)
    (fun a a' b => Subtype.ext (by
      simp only [Submodule.coe_add, map_add]; erw [LinearMap.add_apply, map_add]; rfl))
    (fun c a b => Subtype.ext (by
      simp only [SetLike.val_smul, map_smul]; erw [LinearMap.smul_apply, map_smul]; rfl))
    (fun a b b' => Subtype.ext (by simp only [Submodule.coe_add]; erw [map_add, map_add]; rfl))
    (fun c a b => Subtype.ext (by simp only [SetLike.val_smul]; erw [map_smul, map_smul]; rfl))

lemma cycTensor_val (a b : Zr C.d (k + 1)) :
    mapDomain Subtype.val ((cycTensor C k a b : Zr (tensorC C (shiftC C)).d (2 * k + 2)) :
      (tensorC C (shiftC C)).S (2 * k + 3) →₀ ℤ) = tensL C (shiftC C) k (k + 1) a.1 b.1 :=
  by
    show mapDomain Subtype.val (lsubtypeDomain _ (tensL C (shiftC C) k (k + 1) a.1 b.1)) = _
    rw [lsubtypeDomain_apply]
    exact mapDomain_subtypeDomain_subtype (tensL_mem_Pg_mid C k a.1 b.1)

/-- A chain of `TT` supported in total degree `2k + 2` that is a `dT`-preimage gives a
boundary of `D`. -/
lemma mem_Br_of_dT (z : Zr (tensorC C (shiftC C)).d (2 * k + 2)) (w : TT C (shiftC C) →₀ ℤ)
    (hw : w ∈ supported ℤ ℤ (Pg C (shiftC C) (2 * k + 4)))
    (hz : mapDomain Subtype.val (z : (tensorC C (shiftC C)).S (2 * k + 3) →₀ ℤ) =
      dT C (shiftC C) w) : z ∈ Br (tensorC C (shiftC C)).d (2 * k + 2) := by
  refine ⟨subtypeDomain (· ∈ Pg C (shiftC C) (2 * k + 4)) w, ?_⟩
  apply mapDomain_injective Subtype.val_injective
  erw [mapDomain_val_d, mapDomain_subtypeDomain_subtype hw]
  exact hz.symm

lemma cycTensor_bdry_right (a b : Zr C.d (k + 1)) (hb : b ∈ Br C.d (k + 1)) :
    cycTensor C k a b ∈ Br (tensorC C (shiftC C)).d (2 * k + 2) := by
  obtain ⟨u, hu⟩ := hb
  refine mem_Br_of_dT C k _ (((-1 : ℤ) ^ k) • tensL C (shiftC C) k (k + 2) a.1 u) ?_ ?_
  · refine Submodule.smul_mem _ _ ?_
    have := tensL_mem_Q C (shiftC C) k (k + 2) a.1 u
    rwa [show k + (k + 2) = 2 * k + 2 by omega] at this
  · rw [cycTensor_val, show (b : C.S (k + 2) →₀ ℤ) = (shiftC C).d (k + 3) u from hu.symm,
      tensL_bdry_right a.1 (LinearMap.mem_ker.mp a.2) u, map_smul]

lemma cycTensor_bdry_left (a b : Zr C.d (k + 1)) (ha : a ∈ Br C.d (k + 1)) :
    cycTensor C k a b ∈ Br (tensorC C (shiftC C)).d (2 * k + 2) := by
  obtain ⟨u, hu⟩ := ha
  refine mem_Br_of_dT C k _ (tensL C (shiftC C) (k + 1) (k + 1) u b.1) ?_ ?_
  · have := tensL_mem_Q C (shiftC C) (k + 1) (k + 1) u b.1
    rwa [show k + 1 + (k + 1) = 2 * k + 2 by omega] at this
  · rw [cycTensor_val, show (a : C.S (k + 2) →₀ ℤ) = C.d (k + 2) u from hu.symm,
      tensL_bdry_left u b.1 (LinearMap.mem_ker.mp b.2)]

/-- **`κ : Hr ⊗ Hr → Hr(D)`**, `[a] ⊗ [b] ↦ [a ⊗ b]`. -/
noncomputable def kappa : TensorProduct ℤ (Hr C.d (k + 1)) (Hr C.d (k + 1)) →ₗ[ℤ]
    Hr (tensorC C (shiftC C)).d (2 * k + 2) :=
  let f := (cycTensor C k).compr₂ (Br (tensorC C (shiftC C)).d (2 * k + 2)).mkQ
  let g := (Br C.d (k + 1)).liftQ f.flip (fun b hb => LinearMap.ext fun a => by
    show Submodule.Quotient.mk (cycTensor C k a b) = 0
    exact (Submodule.Quotient.mk_eq_zero _).mpr (cycTensor_bdry_right C k a b hb))
  let g' := (Br C.d (k + 1)).liftQ g.flip (fun a ha => LinearMap.ext fun q => by
    induction q using Submodule.Quotient.induction_on with
    | H b =>
      show Submodule.Quotient.mk (cycTensor C k a b) = 0
      exact (Submodule.Quotient.mk_eq_zero _).mpr (cycTensor_bdry_left C k a b ha))
  TensorProduct.lift g'

lemma kappa_tmul (a b : Zr C.d (k + 1)) :
    kappa C k (Submodule.Quotient.mk a ⊗ₜ Submodule.Quotient.mk b) =
      Submodule.Quotient.mk (cycTensor C k a b) := rfl

/-! ### The inverse `λ : H_{2k+1}(D) → H̃_k(C) ⊗ H̃_k(C)` (raw) -/

variable {C k} (P : ProjData C k)

/-- The projection `π = πB (k + 1)`, landing in the `k`-cycles. -/
noncomputable def piZ : (C.S (k + 2) →₀ ℤ) →ₗ[ℤ] Zr C.d (k + 1) :=
  (P.πB (k + 1)).codRestrict (Zr C.d (k + 1)) (fun y => P.hdπ k y)

/-- `piZ` with the domain written as chains of `C̃[1]`. -/
noncomputable def piZ' : ((shiftC C).S (k + 1 + 2) →₀ ℤ) →ₗ[ℤ] Zr C.d (k + 1) :=
  piZ (C := C) (k := k) P

lemma piZ_d (x : C.S (k + 3) →₀ ℤ) : piZ P (C.d (k + 2) x) = 0 :=
  Subtype.ext (P.hπd (k + 1) x)

lemma piZ'_d (x : (shiftC C).S (k + 1 + 3) →₀ ℤ) : piZ' P ((shiftC C).d (k + 1 + 2) x) = 0 :=
  Subtype.ext (P.hπd (k + 1) x)

/-- `[π a] = [a]` for a cycle `a`. -/
lemma mk_piZ (a : Zr C.d (k + 1)) :
    (Submodule.Quotient.mk (piZ P a.1) : Hr C.d (k + 1)) = Submodule.Quotient.mk a := by
  rw [eq_comm, Submodule.Quotient.eq]
  refine ⟨P.hB (k + 1) a.1, ?_⟩
  have h := P.hBs k a.1
  rw [show (shiftC C).d (k + 2) a.1 = 0 from a.2, map_zero, add_zero] at h
  exact h

lemma mk_piZ' (a : Zr C.d (k + 1)) :
    (Submodule.Quotient.mk (piZ' P a.1) : Hr C.d (k + 1)) = Submodule.Quotient.mk a :=
  mk_piZ P a

/-- `λ` on bigraded chains: `σ ⊗ τ ↦ [π σ] ⊗ [π τ]` in bidegree `(k, k + 1)`, zero elsewhere. -/
noncomputable def lam0 :
    (TT C (shiftC C) →₀ ℤ) →ₗ[ℤ] TensorProduct ℤ (Hr C.d (k + 1)) (Hr C.d (k + 1)) :=
  linearCombination ℤ fun c =>
    if h : c.1 = (k, k + 1) then
      Submodule.Quotient.mk (piZ P (single (cast (congrArg (fun p : ℕ × ℕ => C.S (p.1 + 2)) h)
          c.2.1) 1)) ⊗ₜ
        Submodule.Quotient.mk (piZ' P (single (cast (congrArg
          (fun p : ℕ × ℕ => (shiftC C).S (p.2 + 2)) h) c.2.2) 1))
    else 0

lemma lam0_single_mk (a : C.S (k + 2)) (b : (shiftC C).S (k + 1 + 2)) (m : ℤ) :
    lam0 P (single (mk C (shiftC C) k (k + 1) a b) m) =
      m • (Submodule.Quotient.mk (piZ P (single a 1)) ⊗ₜ
        Submodule.Quotient.mk (piZ' P (single b 1)) :
          TensorProduct ℤ (Hr C.d (k + 1)) (Hr C.d (k + 1))) := by
  rw [lam0, linearCombination_single, dif_pos rfl]
  rfl

lemma lam0_single_ne (i j : ℕ) (hij : (i, j) ≠ (k, k + 1)) (a : C.S (i + 2))
    (b : (shiftC C).S (j + 2)) (m : ℤ) :
    lam0 P (single (mk C (shiftC C) i j a b) m) = 0 := by
  rw [lam0, linearCombination_single, dif_neg hij, smul_zero]

lemma lam0_tensL (x : C.S (k + 2) →₀ ℤ) (y : (shiftC C).S (k + 1 + 2) →₀ ℤ) :
    lam0 P (tensL C (shiftC C) k (k + 1) x y) =
      Submodule.Quotient.mk (piZ P x) ⊗ₜ Submodule.Quotient.mk (piZ' P y) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' =>
    rw [map_add, LinearMap.add_apply, map_add, hx, hx', map_add, Submodule.Quotient.mk_add,
      TensorProduct.add_tmul]
  | single a c =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' =>
      rw [map_add, map_add, hy, hy', map_add, Submodule.Quotient.mk_add, TensorProduct.tmul_add]
    | single b e =>
      rw [tensL_single, lam0_single_mk, ← smul_single_one a c, ← smul_single_one b e,
        map_smul, map_smul, Submodule.Quotient.mk_smul, Submodule.Quotient.mk_smul,
        TensorProduct.tmul_smul]
      simp only [TensorProduct.smul_tmul', smul_smul, mul_comm]

lemma lam0_tensL_ne (i j : ℕ) (hij : (i, j) ≠ (k, k + 1)) (x : C.S (i + 2) →₀ ℤ)
    (y : (shiftC C).S (j + 2) →₀ ℤ) : lam0 P (tensL C (shiftC C) i j x y) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx', add_zero]
  | single a c =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy', add_zero]
    | single b e => rw [tensL_single, lam0_single_ne P i j hij]

lemma lam0_H (i j : ℕ) (x : C.S (i + 2) →₀ ℤ) (y : (shiftC C).S (j + 2) →₀ ℤ) :
    lam0 P (H C (shiftC C) i j x y) = 0 := by
  rcases i with _ | i
  · simp [H]
  · simp only [H]
    by_cases h : i = k ∧ j = k + 1
    · obtain ⟨hi, hj⟩ := h
      subst i; subst j
      rw [lam0_tensL, piZ_d, Submodule.Quotient.mk_zero, TensorProduct.zero_tmul]
    · exact lam0_tensL_ne P i j (by simpa [Prod.ext_iff] using h) _ _

lemma lam0_V (i j : ℕ) (x : C.S (i + 2) →₀ ℤ) (y : (shiftC C).S (j + 2) →₀ ℤ) :
    lam0 P (V C (shiftC C) i j x y) = 0 := by
  rcases j with _ | j
  · simp [V]
  · simp only [V]
    by_cases h : i = k ∧ j = k + 1
    · obtain ⟨hi, hj⟩ := h
      subst i; subst j
      rw [lam0_tensL, piZ'_d, Submodule.Quotient.mk_zero, TensorProduct.tmul_zero]
    · exact lam0_tensL_ne P i j (by simpa [Prod.ext_iff] using h) _ _

/-- `λ` kills boundaries. -/
lemma lam0_dT (w : TT C (shiftC C) →₀ ℤ) : lam0 P (dT C (shiftC C) w) = 0 := by
  induction w using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single c m =>
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    have hc : single (⟨(i, j), a, b⟩ : TT C (shiftC C)) m =
        tensL C (shiftC C) i j (single a m) (single b 1) := by
      rw [tensL_single, mul_one]
    rw [hc, dT_tensL, map_add, map_smul, lam0_H, lam0_V, smul_zero, add_zero]

/-- `λ` on the cycles of `D`. -/
noncomputable def lamZ : Zr (tensorC C (shiftC C)).d (2 * k + 2) →ₗ[ℤ]
    TensorProduct ℤ (Hr C.d (k + 1)) (Hr C.d (k + 1)) :=
  lam0 P ∘ₗ lmapDomain ℤ ℤ Subtype.val ∘ₗ (Zr (tensorC C (shiftC C)).d (2 * k + 2)).subtype

/-- **`λ : H_{2k+1}(D) → H̃_k(C) ⊗ H̃_k(C)`** (raw). -/
noncomputable def lam : Hr (tensorC C (shiftC C)).d (2 * k + 2) →ₗ[ℤ]
    TensorProduct ℤ (Hr C.d (k + 1)) (Hr C.d (k + 1)) :=
  (Br (tensorC C (shiftC C)).d (2 * k + 2)).liftQ (lamZ P) (fun z hz => by
    obtain ⟨w, hw⟩ := hz
    have h := mapDomain_val_d C (shiftC C) (2 * k + 2 + 1) w
    rw [hw] at h
    show lam0 P (mapDomain Subtype.val ((Zr _ _).subtype z)) = 0
    rw [h, lam0_dT])

lemma lam_mk (z : Zr (tensorC C (shiftC C)).d (2 * k + 2)) :
    lam P (Submodule.Quotient.mk z) =
      lam0 P (mapDomain Subtype.val (z.1 : ↥(Pg C (shiftC C) (2 * k + 3)) →₀ ℤ)) := rfl

/-- **`λ ∘ κ = id`.** -/
theorem lam_kappa (x : TensorProduct ℤ (Hr C.d (k + 1)) (Hr C.d (k + 1))) :
    lam P (kappa C k x) = x := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | tmul p q =>
    induction p using Submodule.Quotient.induction_on with
    | H a =>
    induction q using Submodule.Quotient.induction_on with
    | H b =>
    rw [kappa_tmul, lam_mk, cycTensor_val]
    erw [lam0_tensL]
    rw [mk_piZ, mk_piZ' P b]

lemma mv_add {n : ℕ} (u v : (tensorC C (shiftC C)).S n →₀ ℤ) :
    mapDomain Subtype.val (u + v) = mapDomain Subtype.val u + mapDomain Subtype.val v :=
  mapDomain_add

lemma mv_sub {n : ℕ} (u v : (tensorC C (shiftC C)).S n →₀ ℤ) :
    mapDomain Subtype.val (u - v) = mapDomain Subtype.val u - mapDomain Subtype.val v :=
  mapDomain_sub

lemma mv_smul {n : ℕ} (m : ℤ) (u : (tensorC C (shiftC C)).S n →₀ ℤ) :
    mapDomain Subtype.val (m • u) = m • mapDomain Subtype.val u :=
  mapDomain_smul _ _

lemma mv_zero {n : ℕ} :
    mapDomain Subtype.val (0 : (tensorC C (shiftC C)).S n →₀ ℤ) = 0 :=
  mapDomain_zero

/-- Bookkeeping for `κ ∘ λ`: on any chain `y` of `D` in dimension `2k + 1`,
`κ (λ y)` is the class of a cycle with underlying chain `PiA (PiB y)`. -/
lemma kappa_lam0 (y : ↥(Pg C (shiftC C) (2 * k + 3)) →₀ ℤ) :
    ∃ w : Zr (tensorC C (shiftC C)).d (2 * k + 2),
      mapDomain Subtype.val (w.1 : ↥(Pg C (shiftC C) (2 * k + 3)) →₀ ℤ) =
        PiA C (shiftC C) P.πA (PiB C (shiftC C) P.πB (mapDomain Subtype.val y)) ∧
      kappa C k (lam0 P (mapDomain Subtype.val y)) = Submodule.Quotient.mk w := by
  induction y using Finsupp.induction_linear with
  | zero =>
    refine ⟨0, ?_, ?_⟩
    · rw [mapDomain_zero, map_zero, map_zero]
      exact mapDomain_zero
    · rw [mapDomain_zero, map_zero, map_zero, Submodule.Quotient.mk_zero]
  | add y y' hy hy' =>
    obtain ⟨w, hw1, hw2⟩ := hy
    obtain ⟨w', hw1', hw2'⟩ := hy'
    refine ⟨w + w', ?_, ?_⟩
    · rw [Submodule.coe_add, mv_add, mapDomain_add, map_add, map_add, hw1, hw1']
    · rw [mapDomain_add, map_add, map_add, hw2, hw2', Submodule.Quotient.mk_add]
  | single s m =>
    obtain ⟨⟨⟨i, j⟩, a, b⟩, hs⟩ := s
    change i + j = 2 * k + 1 at hs
    rw [mapDomain_single]
    rw [show ((⟨⟨(i, j), a, b⟩, hs⟩ : ↥(Pg C (shiftC C) (2 * k + 3))) : TT C (shiftC C)) =
      mk C (shiftC C) i j a b from rfl]
    by_cases hij : (i, j) = (k, k + 1)
    · obtain ⟨hi, hj⟩ := Prod.mk.inj hij
      subst i; subst j
      refine ⟨m • cycTensor C k (piZ P (single a 1)) (piZ' P (single b 1)), ?_, ?_⟩
      · rw [Submodule.coe_smul, mv_smul, cycTensor_val,
          PiA_PiB_single, P.πA_k]
        erw [← smul_single_one a m, map_smul, map_smul, LinearMap.smul_apply]
        rfl
      · rw [
          lam0_single_mk, map_smul, kappa_tmul, Submodule.Quotient.mk_smul]
    · refine ⟨0, ?_, ?_⟩
      · have hj : j ≠ k + 1 := fun h => hij (by rw [h]; congr 1; omega)
        rw [
          PiA_PiB_single, P.πB_zero j hj, LinearMap.zero_apply, map_zero]
        exact mapDomain_zero
      · rw [
          lam0_single_ne P i j hij, map_zero, Submodule.Quotient.mk_zero]

/-- **`κ ∘ λ = id`.** -/
theorem kappa_lam (x : Hr (tensorC C (shiftC C)).d (2 * k + 2)) :
    kappa C k (lam P x) = x := by
  induction x using Submodule.Quotient.induction_on with
  | H z =>
  rw [lam_mk]
  obtain ⟨w, hw1, hw2⟩ := kappa_lam0 P (z.1 : ↥(Pg C (shiftC C) (2 * k + 3)) →₀ ℤ)
  rw [hw2, eq_comm, Submodule.Quotient.eq]
  have hZQ := mapDomain_val_mem (z.1 : ↥(Pg C (shiftC C) (2 * k + 3)) →₀ ℤ)
  have hdZ : dT C (shiftC C) (mapDomain Subtype.val
      (z.1 : ↥(Pg C (shiftC C) (2 * k + 3)) →₀ ℤ)) = 0 := by
    have h := mapDomain_val_d C (shiftC C) (2 * k + 2) z.1
    rw [LinearMap.mem_ker.mp z.2, mv_zero] at h
    exact h.symm
  have hcyc := cycle_eq (A := C) (B := shiftC C) P.hA0 P.hAs P.hB0 P.hBs P.hdπ P.hπd _ hdZ
  refine mem_Br_of_dT C k _ (HTB C (shiftC C) P.hB (mapDomain Subtype.val
      (z.1 : ↥(Pg C (shiftC C) (2 * k + 3)) →₀ ℤ)) +
    HTA C (shiftC C) P.hA (PiB C (shiftC C) P.πB (mapDomain Subtype.val
      (z.1 : ↥(Pg C (shiftC C) (2 * k + 3)) →₀ ℤ)))) ?_ ?_
  · exact add_mem (HTB_mem_Q P.hB _ _ hZQ) (HTA_mem_Q P.hA _ _ (PiB_mem_Q P.πB _ _ hZQ))
  · rw [Submodule.coe_sub, mv_sub, hw1]
    nth_rewrite 1 [hcyc]
    abel

/-- **`H̃_k(C) ⊗ H̃_k(C) ≅ H_{2k+1}(D)`** (raw, ℤ-linear). -/
noncomputable def kappaEquiv : TensorProduct ℤ (Hr C.d (k + 1)) (Hr C.d (k + 1)) ≃ₗ[ℤ]
    Hr (tensorC C (shiftC C)).d (2 * k + 2) :=
  LinearEquiv.ofLinear (kappa C k) (lam P) (LinearMap.ext (kappa_lam P))
    (LinearMap.ext (lam_kappa P))

end CDCompact.Smith.PermComplex.Tensor
