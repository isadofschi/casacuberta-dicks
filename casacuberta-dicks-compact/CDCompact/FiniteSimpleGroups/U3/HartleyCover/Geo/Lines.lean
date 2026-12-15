/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Geo.Sylow

/-!
# Witt transitivity and stabilizers of lines and frames (G0.6, G0.7)

For `H ≤ G = PSUJ K 2 k` and `H̃ = proj⁻¹ H`:

* `FixesLine H v`: every `x ∈ H̃` maps `v` to a multiple of `v`;
* `exists_SUJ_mulVec_e1`: (Witt) `SU₃` is transitive on vectors of norm `1`;
* **G0.7** `le_conjS_M1E_of_fixesLine` (isotropic line), `le_conjS_M2E_of_fixesLine` (nondegenerate
  line), `listed_of_fixesLine`;
* **G0.6/G0.7** `le_conjS_M3E_of_frame`: if `H̃` permutes the lines of an orthogonal frame
  `w₀, w₁, w₂` (nondegenerate, pairwise orthogonal), then `H` lies in a conjugate of `M3E`.
-/

open Subgroup (conjugateBy mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

local notation "σ" => unitaryInvolution K 2 k

/-- `e₁`. -/
abbrev e1 : Fin 3 → K := Pi.single 1 1

/-- `H̃` maps the line `K ∙ v` into itself. -/
def FixesLine (H : Subgroup (PSUJ K 2 k)) (v : Fin 3 → K) : Prop :=
  ∀ x : SUJ K 2 k, proj K 2 k x ∈ H → ∃ c : K, mx x *ᵥ v = c • v

theorem FixesLine.smul {H : Subgroup (PSUJ K 2 k)} {v : Fin 3 → K} (h : FixesLine H v) (a : K) :
    FixesLine H (a • v) := by
  intro x hx
  obtain ⟨c, hc⟩ := h x hx
  exact ⟨c, by rw [mulVec_smul, hc, smul_comm]⟩

omit [Finite K] [CharP K 2] in
theorem mulVec_single_one (A : Matrix (Fin 3) (Fin 3) K) (i l : Fin 3) :
    (A *ᵥ Pi.single i 1) l = A l i := by
  simp [mulVec, dotProduct, Pi.single_apply]

/-- If `y e = v` and `x v = c v`, then `y⁻¹ x y e = c e`. -/
theorem conj_mulVec_of_fix {x y : SUJ K 2 k} {e v : Fin 3 → K} {c : K} (hy : mx y *ᵥ e = v)
    (hx : mx x *ᵥ v = c • v) : mx (y⁻¹ * x * y) *ᵥ e = c • e := by
  have hyy : mx y⁻¹ * mx y = 1 := by rw [← mx_mul, inv_mul_cancel, mx_one]
  rw [mx_mul, mx_mul, ← mulVec_mulVec, ← mulVec_mulVec, hy, hx, mulVec_smul, ← hy, mulVec_mulVec,
    hyy, one_mulVec]

theorem formJ_self_fixed (v : Fin 3 → K) (hF : Nat.card K = (2 ^ k) ^ 2) :
    σ (formJ K 2 k v v) = formJ K 2 k v v := by
  rw [formJ_apply]
  simp only [map_add, map_mul, σσ _ hF]
  ring

theorem formJ_smul (a b : K) (v w : Fin 3 → K) :
    formJ K 2 k (a • v) (b • w) = σ a * b * formJ K 2 k v w := by
  rw [formJ_apply, formJ_apply]
  simp only [Pi.smul_apply, smul_eq_mul, map_mul]
  ring

/-! ### Witt transitivity on norm-one vectors -/

include hF hk in
/-- **G0.6** `SU₃` is transitive on vectors of norm `1`. -/
theorem exists_SUJ_mulVec_e1 {v : Fin 3 → K} (hv : formJ K 2 k v v = 1) :
    ∃ y : SUJ K 2 k, mx y *ᵥ e1 = v := by
  have hσ := CFSG.ClassicalGroups.Unitary.isUnitaryInvolution_unitaryInvolution hF
  obtain ⟨P, hP⟩ := exists_wittMatrix hF 3
  have hherm : ∀ w w' : Fin 3 → K, CFSG.ClassicalGroups.Unitary.herm σ
      ((P : Matrix (Fin 3) (Fin 3) K) *ᵥ w) ((P : Matrix (Fin 3) (Fin 3) K) *ᵥ w') =
        formJ K 2 k w w' := fun w w' => by
    rw [CFSG.ClassicalGroups.Unitary.herm_mulVec, hP]; rfl
  have hPinj : ∀ w : Fin 3 → K, (P : Matrix (Fin 3) (Fin 3) K) *ᵥ w = 0 → w = 0 := fun w hw => by
    have := congrArg (fun z => ((P⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *ᵥ z) hw
    simpa [mulVec_mulVec, ← Units.val_mul] using this
  have he1 : formJ K 2 k (e1 : Fin 3 → K) e1 = 1 := by rw [formJ_apply]; simp
  obtain ⟨t, -, ht⟩ := CFSG.ClassicalGroups.Unitary.exists_mem_T_smul_eq_of_norm_one hσ
    (Or.inr ⟨le_rfl, CFSG.ClassicalGroups.Unitary.exists_norm_ne_one hF (two_pow_ne_two hk)⟩)
    (x := (P : Matrix (Fin 3) (Fin 3) K) *ᵥ e1) (y := (P : Matrix (Fin 3) (Fin 3) K) *ᵥ v)
    (by rw [hherm, he1]) (by rw [hherm, hv])
  set x := (conjEquiv P hP).symm t
  have hx : (conjEquiv P hP x : GL (Fin 3) K) = P * x * P⁻¹ := coe_conjEquiv P hP x
  have hxt : conjEquiv P hP x = t := (conjEquiv P hP).apply_symm_apply t
  refine ⟨x, ?_⟩
  rw [CFSG.ClassicalGroups.Unitary.smul_def, ← hxt, hx] at ht
  have e : (((P * x * P⁻¹ : GL (Fin 3) K)) : Matrix (Fin 3) (Fin 3) K) *
      (P : Matrix (Fin 3) (Fin 3) K) = (P : Matrix (Fin 3) (Fin 3) K) * mx x := by
    rw [← Units.val_mul, show P * (x : GL (Fin 3) K) * P⁻¹ * P = P * x by group, Units.val_mul]
  rw [mulVec_mulVec, e, ← mulVec_mulVec] at ht
  have h0 := hPinj (mx x *ᵥ e1 - v) (by rw [mulVec_sub, ht, sub_self])
  exact sub_eq_zero.mp h0

/-! ### G0.7: fixed lines -/

/-- Membership in `borel` from the first column. -/
theorem mem_borel_of_mulVec_e0 {z : SUJ K 2 k} {c : K} (h : mx z *ᵥ e0 = c • e0) :
    z ∈ borel K 2 k := by
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  rw [mx_mulVec_e0] at h1 h2
  simp at h1 h2
  exact ⟨h1, h2⟩

/-- Membership in `stabMid` from the middle column. -/
theorem mem_stabMid_of_mulVec_e1 {z : SUJ K 2 k} {c : K} (h : mx z *ᵥ e1 = c • e1) :
    z ∈ stabMid K 2 k := by
  have h0 := congrFun h 0
  have h2 := congrFun h 2
  rw [mulVec_single_one] at h0 h2
  simp at h0 h2
  exact ⟨h0, h2⟩

theorem le_conjS_of_conj {H : Subgroup (PSUJ K 2 k)} {A : Subgroup (SUJ K 2 k)} (y : SUJ K 2 k)
    (h : ∀ x : SUJ K 2 k, proj K 2 k x ∈ H → y⁻¹ * x * y ∈ A) :
    H ≤ conjugateBy (proj K 2 k y) (A.map (proj K 2 k)) := by
  intro g hg
  obtain ⟨x, rfl⟩ := proj_surjective g
  rw [mem_conjugateBy]
  exact ⟨_, h x hg, by simp [map_mul, map_inv]⟩

include hF in
/-- **G0.7** `H̃` fixing an isotropic line lies in a conjugate of `M1E`. -/
theorem le_conjS_M1E_of_fixesLine {H : Subgroup (PSUJ K 2 k)} {v : Fin 3 → K} (hv0 : v ≠ 0)
    (hv : formJ K 2 k v v = 0) (h : FixesLine H v) : ∃ g, H ≤ conjugateBy g (M1E K k) := by
  obtain ⟨y, hy⟩ := isoLine_surjective hF ⟨K ∙ v, v, hv0, hv, rfl⟩
  have hspan : K ∙ (mx y *ᵥ e0) = K ∙ v := congrArg Subtype.val hy
  obtain ⟨u, hu⟩ := (Submodule.span_singleton_eq_span_singleton.mp hspan.symm)
  have h' : FixesLine H (mx y *ᵥ e0) := by rw [← hu]; exact h.smul _
  refine ⟨proj K 2 k y, le_conjS_of_conj y fun x hx => ?_⟩
  obtain ⟨c, hc⟩ := h' x hx
  exact mem_borel_of_mulVec_e0 (conj_mulVec_of_fix rfl hc)

include hF hk in
/-- **G0.7** `H̃` fixing a nondegenerate line lies in a conjugate of `M2E`. -/
theorem le_conjS_M2E_of_fixesLine {H : Subgroup (PSUJ K 2 k)} {v : Fin 3 → K}
    (hv : formJ K 2 k v v ≠ 0) (h : FixesLine H v) : ∃ g, H ≤ conjugateBy g (M2E K k) := by
  obtain ⟨l, hl⟩ := CFSG.ClassicalGroups.Unitary.exists_norm_eq_of_fixed hF
    (d := (formJ K 2 k v v)⁻¹) (by rw [map_inv₀, formJ_self_fixed v hF]) (inv_ne_zero hv)
  have hn : formJ K 2 k (l • v) (l • v) = 1 := by
    rw [formJ_smul, hl, inv_mul_cancel₀ hv]
  obtain ⟨y, hy⟩ := exists_SUJ_mulVec_e1 hF hk hn
  have h' := h.smul l
  refine ⟨proj K 2 k y, le_conjS_of_conj y fun x hx => ?_⟩
  obtain ⟨c, hc⟩ := h' x hx
  exact mem_stabMid_of_mulVec_e1 (conj_mulVec_of_fix hy hc)

include hF hk in
theorem listed_of_fixesLine {H : Subgroup (PSUJ K 2 k)} {v : Fin 3 → K} (hv0 : v ≠ 0)
    (h : FixesLine H v) : Listed hF hk H := by
  by_cases hv : formJ K 2 k v v = 0
  · exact Or.inl (le_conjS_M1E_of_fixesLine hF hv0 hv h)
  · exact Or.inr (Or.inl (le_conjS_M2E_of_fixesLine hF hk hv h))

end CDCompact.HartleyCover
