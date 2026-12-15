/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.Dickson
import CDCompact.Shared.GroupTheory.Subgroup.Map

/-!
# `PGL₂(q)`: subfield subgroups

For a subfield `K ⊆ F`, `ψ = PGL₂(K) → PGL₂(F)` is injective and equivariant for
`P¹(K) ⊆ P¹(F)`, and `PGLTwo.G0 K = ψ(PGL₂(K))`. Then:

* `G0 ⊓ B = ψ(B_K)`, `G0 ⊓ T = ψ(T_K)`, `G0 ⊓ N = ψ(N_K)` (`PGLTwo.G0_inf_borel`, …), hence the
  orders `|K|(|K|-1)`, `|K|-1`, `2(|K|-1)`, and `|G0| = |K|(|K|²-1)`;
* `PGLTwo.G0_B_coatom`: `G0 ⊓ B` is maximal in `G0`;
* `PGLTwo.splitTorus_max` (`p` odd): `T` is maximal in `B` (a non-diagonal element of an
  overgroup of `T` yields all translations); `PGLTwo.G0_T_max`;
* `PGLTwo.G0_normalizers`: `N(G0) ⊓ N(G0 ⊓ B) ⊓ N(G0 ⊓ T) = G0 ⊓ T` (`|K| ≥ 3`);
* `PGLTwo.not_isSolvable_G0` (`|K| ≥ 4`);
* `PGLTwo.G0_one_overgroups`: for `q = 3^k`, the proper overgroups of `PGL₂(3)` are not solvable
  (Dickson).
-/

open Matrix MulAction OnePoint
open CFSG.Glauberman.Dickson
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PGLTwo

/-! ### Field homomorphisms -/

section Map

variable {K F : Type*} [Field K] [Field F] [DecidableEq K] [DecidableEq F] (f : K →+* F)

theorem pglMap_mk (A : GL (Fin 2) K) :
    Matrix.ProjGenLinGroup.map f (mk A) = mk (Matrix.GeneralLinearGroup.map f A) := rfl

theorem pglMap_injective : Function.Injective (Matrix.ProjGenLinGroup.map (n := Fin 2) f) := by
  have h : Matrix.ProjGenLinGroup.map (n := Fin 2) f = h826_pglMap f := by
    ext x
    induction x using Matrix.ProjGenLinGroup.induction_on with
    | mk g => rw [h826_pglMap_mk]; rfl
  rw [h]
  exact h826_pglMap_injective _ f.injective

theorem pglMap_smul_map (x : PGL(2, K)) (c : OnePoint K) :
    Matrix.ProjGenLinGroup.map f x • OnePoint.map f c = OnePoint.map f (x • c) := by
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective x
  rw [pglMap_mk, mk_smul, mk_smul, OnePoint.map_smul]

theorem onePointMap_injective : Function.Injective (OnePoint.map (f : K → F)) := by
  intro a b h
  induction a using OnePoint.rec <;> induction b using OnePoint.rec <;>
    simp_all [f.injective.eq_iff]

theorem onePointMap_infty : OnePoint.map (f : K → F) ∞ = ∞ := rfl

theorem onePointMap_zero : OnePoint.map (f : K → F) ((0 : K) : OnePoint K) = ((0 : F) : OnePoint F) := by
  simp

theorem pglMap_mem_stabilizer_iff (x : PGL(2, K)) (c : OnePoint K) :
    Matrix.ProjGenLinGroup.map f x ∈ stabilizer PGL(2, F) (OnePoint.map f c) ↔
      x ∈ stabilizer PGL(2, K) c := by
  rw [mem_stabilizer_iff, mem_stabilizer_iff, pglMap_smul_map]
  exact (onePointMap_injective f).eq_iff

theorem pglMap_aff (a : Kˣ) (b : K) :
    Matrix.ProjGenLinGroup.map f (aff a b) = aff (Units.map (f : K →* F) a) (f b) := by
  rw [aff, aff, pglMap_mk]
  congr 1
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [affGL, Matrix.GeneralLinearGroup.map_apply]

theorem pglMap_wl : Matrix.ProjGenLinGroup.map f (wl K) = wl F := by
  rw [wl, wl, pglMap_mk]
  congr 1
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [wlGL, Matrix.GeneralLinearGroup.map_apply]

theorem pglMap_mem_borel_iff (x : PGL(2, K)) :
    Matrix.ProjGenLinGroup.map f x ∈ borel F ↔ x ∈ borel K :=
  pglMap_mem_stabilizer_iff f x ∞

theorem pglMap_mem_splitTorus_iff (x : PGL(2, K)) :
    Matrix.ProjGenLinGroup.map f x ∈ splitTorus F ↔ x ∈ splitTorus K := by
  rw [splitTorus, splitTorus, Subgroup.mem_inf, Subgroup.mem_inf, pglMap_mem_borel_iff,
    ← onePointMap_zero f, pglMap_mem_stabilizer_iff]

theorem pglMap_mem_monomial_iff [Fintype K] [Fintype F] (hK : 3 ≤ Fintype.card K)
    (hF : 3 ≤ Fintype.card F) (x : PGL(2, K)) :
    Matrix.ProjGenLinGroup.map f x ∈ monomial F ↔ x ∈ monomial K := by
  rw [mem_monomial_iff hF, mem_monomial_iff hK, ← onePointMap_zero f, ← onePointMap_infty f]
  simp only [pglMap_smul_map, (onePointMap_injective f).eq_iff]

end Map

/-! ### Translations -/

theorem eq_infty_of_aff_one_smul {F : Type*} [Field F] [DecidableEq F] {b : F} (hb : b ≠ 0)
    {c : OnePoint F} (h : aff 1 b • c = c) : c = ∞ := by
  induction c using OnePoint.rec with
  | infty => rfl
  | coe z =>
    rw [aff_smul_coe, OnePoint.coe_eq_coe, Units.val_one, one_mul] at h
    exact absurd (by linear_combination h) hb

/-- **`T` is maximal in `B`** (`p` odd). -/
theorem splitTorus_max {K : Type*} [Field K] [DecidableEq K] (h2 : (2 : K) ≠ 0)
    {H : Subgroup PGL(2, K)} (h1 : splitTorus K ≤ H) (hB : H ≤ borel K) :
    H = splitTorus K ∨ H = borel K := by
  by_cases hT : H ≤ splitTorus K
  · exact Or.inl (le_antisymm hT h1)
  right
  apply le_antisymm hB
  obtain ⟨h, hh, hhT⟩ := Set.not_subset.mp hT
  obtain ⟨a, b, rfl⟩ := mem_borel_iff.mp (hB hh)
  have hb : b ≠ 0 := by
    rintro rfl
    exact hhT (aff_zero_mem_splitTorus a)
  -- `aff 1 ((c - 1) b) ∈ H` for `c ≠ 0`
  have key : ∀ c : Kˣ, aff 1 (((c : K) - 1) * b) ∈ H := by
    intro c
    have h3 : aff c 0 * aff a b * (aff c 0)⁻¹ * (aff a b)⁻¹ ∈ H :=
      H.mul_mem (H.mul_mem (H.mul_mem (h1 (aff_zero_mem_splitTorus c)) hh)
        (H.inv_mem (h1 (aff_zero_mem_splitTorus c)))) (H.inv_mem hh)
    have e : aff c 0 * aff a b * (aff c 0)⁻¹ * (aff a b)⁻¹ = aff 1 (((c : K) - 1) * b) := by
      apply ext_of_smul
      · simp [mul_smul, aff_inv]
      · intro z
        simp only [mul_smul, aff_inv, aff_smul_coe, OnePoint.coe_eq_coe, Units.val_inv_eq_inv_val,
          Units.val_one]
        field_simp
        ring
    rwa [e] at h3
  have hall : ∀ d : K, d ≠ -b → aff 1 d ∈ H := by
    intro d hd
    have hc : 1 + d / b ≠ 0 := by
      intro h0
      apply hd
      field_simp at h0
      linear_combination h0
    have := key (Units.mk0 _ hc)
    rwa [Units.val_mk0, add_sub_cancel_left, div_mul_cancel₀ _ hb] at this
  have hS : ∀ d : K, aff 1 d ∈ H := by
    intro d
    by_cases hd : d = -b
    · have hbb : b ≠ -b := by
        intro e
        have : (2 : K) * b = 0 := by linear_combination e
        rcases mul_eq_zero.mp this with h | h
        · exact h2 h
        · exact hb h
      have := H.inv_mem (hall b hbb)
      rw [aff_inv, inv_one, Units.val_one, one_mul] at this
      rwa [hd]
    · exact hall d hd
  rw [← unipotent_sup_splitTorus]
  refine sup_le (fun x hx => ?_) h1
  obtain ⟨d, rfl⟩ := mem_unipotent_iff.mp hx
  exact hS d

/-! ### Subfield subgroups -/

variable {F : Type*} [Field F] [DecidableEq F]

/-- The subfield subgroup `G0 K = PGL₂(K) ⊆ PGL₂(F)`. -/
def G0 (K : Subfield F) : Subgroup PGL(2, F) := (Matrix.ProjGenLinGroup.map K.subtype).range

section Sub

variable (K : Subfield F) [DecidableEq K]

local notation "ψ" => Matrix.ProjGenLinGroup.map (n := Fin 2) K.subtype

theorem G0_inf_borel : G0 K ⊓ borel F = (borel K).map ψ :=
  MonoidHom.range_inf_eq_map _ _ _ (pglMap_mem_borel_iff K.subtype)

theorem G0_inf_splitTorus : G0 K ⊓ splitTorus F = (splitTorus K).map ψ :=
  MonoidHom.range_inf_eq_map _ _ _ (pglMap_mem_splitTorus_iff K.subtype)

theorem G0_inf_monomial [Fintype K] [Fintype F] (hK : 3 ≤ Fintype.card K)
    (hF : 3 ≤ Fintype.card F) : G0 K ⊓ monomial F = (monomial K).map ψ :=
  MonoidHom.range_inf_eq_map _ _ _ (pglMap_mem_monomial_iff K.subtype hK hF)

theorem card_map_psi (S : Subgroup PGL(2, K)) : Nat.card (S.map ψ) = Nat.card S :=
  Subgroup.card_map_of_injective (pglMap_injective K.subtype)

theorem card_G0 [Fintype K] :
    Nat.card (G0 K) = Fintype.card K * (Fintype.card K ^ 2 - 1) := by
  rw [G0, MonoidHom.range_eq_map, card_map_psi, Subgroup.card_top, card_PGL]

theorem G0_B_coatom {H : Subgroup PGL(2, F)} (h1 : G0 K ⊓ borel F ≤ H) (h2 : H ≤ G0 K) :
    H = G0 K ⊓ borel F ∨ H = G0 K := by
  rw [G0_inf_borel] at h1 ⊢
  have hle : borel K ≤ H.comap ψ := Subgroup.map_le_iff_le_comap.mp h1
  have hH : (H.comap ψ).map ψ = H := Subgroup.map_comap_eq_self h2
  rcases (isCoatom_stabilizer (F := K) ∞).le_iff.mp hle with htop | heq
  · right; rw [← hH, htop, G0, MonoidHom.range_eq_map]
  · left; rw [← hH, heq]; rfl

theorem G0_T_max (h2 : (2 : K) ≠ 0) {H : Subgroup PGL(2, F)} (h1 : G0 K ⊓ splitTorus F ≤ H)
    (hB : H ≤ G0 K ⊓ borel F) : H = G0 K ⊓ splitTorus F ∨ H = G0 K ⊓ borel F := by
  rw [G0_inf_borel] at hB ⊢
  rw [G0_inf_splitTorus] at h1 ⊢
  have hle : splitTorus K ≤ H.comap ψ := Subgroup.map_le_iff_le_comap.mp h1
  have hH : (H.comap ψ).map ψ = H :=
    Subgroup.map_comap_eq_self (hB.trans (Subgroup.map_le_range _ _))
  have hB' : H.comap ψ ≤ borel K := by
    have := Subgroup.comap_mono (f := ψ) hB
    rwa [Subgroup.comap_map_eq_self_of_injective (pglMap_injective K.subtype)] at this
  rcases splitTorus_max h2 hle hB' with e | e
  · left; rw [← hH, e]
  · right; rw [← hH, e]

theorem not_isSolvable_G0 [Fintype K] (hK : 4 ≤ Fintype.card K) : ¬ Group.IsSolvable (G0 K) :=
  Group.not_isSolvable_of_mulEquiv (MonoidHom.ofInjective (pglMap_injective K.subtype)).symm
    (PSL2.not_isSolvable_PGL K hK)

theorem aff_one_one_mem_G0 : (aff 1 1 : PGL(2, F)) ∈ G0 K :=
  ⟨aff 1 1, by rw [pglMap_aff]; simp⟩

theorem wl_mem_G0 : wl F ∈ G0 K := ⟨wl K, pglMap_wl K.subtype⟩

/-- **`L2Data.G0_normalizers`**. -/
theorem G0_normalizers [Fintype K] (hK3 : 3 ≤ Fintype.card K) :
    Subgroup.normalizer (G0 K : Set PGL(2, F)) ⊓
      Subgroup.normalizer ((G0 K ⊓ borel F : Subgroup PGL(2, F)) : Set PGL(2, F)) ⊓
      Subgroup.normalizer ((G0 K ⊓ splitTorus F : Subgroup PGL(2, F)) : Set PGL(2, F)) =
      G0 K ⊓ splitTorus F := by
  apply le_antisymm
  · rintro x ⟨⟨hG, hB⟩, hT⟩
    have hu : (aff 1 1 : PGL(2, F)) ∈ G0 K ⊓ borel F := ⟨aff_one_one_mem_G0 K, aff_mem_borel _ _⟩
    -- `x` fixes `∞`
    have hxi : x • (∞ : OnePoint F) = ∞ := by
      have hc : x⁻¹ * aff 1 1 * x⁻¹⁻¹ ∈ G0 K ⊓ borel F :=
        (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hB) _).mp hu
      rw [inv_inv] at hc
      have h' : (x⁻¹ * aff 1 1 * x) • (∞ : OnePoint F) = ∞ := hc.2
      apply eq_infty_of_aff_one_smul (one_ne_zero (α := F))
      calc (aff 1 1 : PGL(2, F)) • x • (∞ : OnePoint F)
          = x • ((x⁻¹ * aff 1 1 * x) • (∞ : OnePoint F)) := by simp [mul_smul]
        _ = x • ∞ := by rw [h']
    -- `x` fixes `0`
    obtain ⟨c, hc1⟩ : ∃ c : Kˣ, c ≠ 1 := by
      by_contra h
      push_neg at h
      have : Fintype.card Kˣ ≤ 1 := Fintype.card_le_one_iff.mpr fun x y => (h x).trans (h y).symm
      rw [Fintype.card_units] at this
      omega
    set c' : Fˣ := Units.map (K.subtype : K →* F) c
    have hc' : c' ≠ 1 := by
      intro e
      apply hc1
      apply Units.ext
      have := congrArg Units.val e
      simp only [c', Units.coe_map, MonoidHom.coe_coe, Units.val_one] at this
      exact Subtype.ext this
    have ht : (aff c' 0 : PGL(2, F)) ∈ G0 K ⊓ splitTorus F :=
      ⟨⟨aff c 0, by rw [pglMap_aff, map_zero]⟩, aff_zero_mem_splitTorus _⟩
    have hx0 : x • ((0 : F) : OnePoint F) = (0 : F) := by
      have hc : x⁻¹ * aff c' 0 * x⁻¹⁻¹ ∈ G0 K ⊓ splitTorus F :=
        (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hT) _).mp ht
      rw [inv_inv] at hc
      have h' : (x⁻¹ * aff c' 0 * x) • ((0 : F) : OnePoint F) = (0 : F) := hc.2.2
      have hfix : aff c' 0 • (x • ((0 : F) : OnePoint F)) = x • ((0 : F) : OnePoint F) := by
        calc aff c' 0 • x • ((0 : F) : OnePoint F)
            = x • ((x⁻¹ * aff c' 0 * x) • ((0 : F) : OnePoint F)) := by simp [mul_smul]
          _ = _ := by rw [h']
      induction hy : x • ((0 : F) : OnePoint F) using OnePoint.rec with
      | infty =>
        exfalso
        rw [← hxi] at hy
        exact coe_ne_infty 0 (smul_left_cancel x hy)
      | coe z =>
        rw [hy, aff_smul_eq_iff hc'] at hfix
        rw [hfix, zero_div]
    have hxT : x ∈ splitTorus F := ⟨hxi, hx0⟩
    refine ⟨?_, hxT⟩
    obtain ⟨a, rfl⟩ := mem_splitTorus_iff.mp hxT
    -- `a ∈ K`
    have hconj : aff a 0 * aff 1 1 * (aff a 0)⁻¹ ∈ G0 K :=
      (Subgroup.mem_normalizer_iff.mp hG _).mp (aff_one_one_mem_G0 K)
    have e : aff a 0 * aff 1 1 * (aff a 0)⁻¹ = aff 1 (a : F) := by
      rw [aff_inv, aff_mul, aff_mul]
      simp
    rw [e] at hconj
    obtain ⟨y, hy⟩ := hconj
    have h0 := congrArg (· • ((0 : F) : OnePoint F)) hy
    rw [aff_smul_coe] at h0
    rw [← onePointMap_zero K.subtype, pglMap_smul_map] at h0
    induction hz : y • ((0 : K) : OnePoint K) using OnePoint.rec with
    | infty =>
      rw [hz] at h0
      exact absurd h0.symm (coe_ne_infty _)
    | coe k =>
      rw [hz] at h0
      simp only [OnePoint.map_some, Units.val_one, one_mul, add_zero, mul_zero, zero_add,
        OnePoint.coe_eq_coe] at h0
      have hk0 : k ≠ 0 := by
        rintro rfl
        exact a.ne_zero (by rw [← h0]; simp)
      refine ⟨aff (Units.mk0 k hk0) 0, ?_⟩
      rw [pglMap_aff, map_zero]
      congr 1
      apply Units.ext
      simp [h0]
  · exact le_inf (le_inf (inf_le_left.trans Subgroup.le_normalizer)
      ((inf_le_inf_left _ splitTorus_le_borel).trans Subgroup.le_normalizer)) Subgroup.le_normalizer

end Sub

end PGLTwo

end
