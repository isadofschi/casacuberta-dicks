/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.GerstenhaberRothaus.Axes
import CDCompact.Shared.GroupTheory.ExponentSum
import CDCompact.Cited.GerstenhaberRothaus.Statement
import Mathlib.Topology.ContinuousMap.Algebra

/-!
# Gerstenhaber–Rothaus: word maps are linear modulo decomposables

For a path-connected topological group `G` of finite rational type and a word
`w ∈ G ∗ F(n)`, the word map `T_w : Gⁿ → G` satisfies, for every `y ∈ H^d(G; ℚ)` with `d > 0`,
`T_w^* y ≡ Σ_j e_j(w) • pr_j^* y (mod Dec)`, where `e_j(w)` is the exponent sum of the
`j`-th free generator. Constants of `w` contribute nothing.

* `CDCompact.GR.exponentSum'`: `CDCompact.exponentSumOf` (same formula as `CDCompact.exponentSum`).
* `CDCompact.GR.wordMap`, `CDCompact.GR.wordMap_apply`.
* `CDCompact.GR.pb_mul_sub_mem_Dec`: `(f·g)^* y ≡ f^* y + g^* y`.
* `CDCompact.GR.pb_wordMap_sub_mem_Dec`: (N3).
-/

namespace CDCompact.GR

open CategoryTheory MonoidalCategory CartesianMonoidalCategory

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-! ### The multiplication rule -/

/-- Multiplication `G × G → G`, as a morphism of `TopCat`. -/
noncomputable def mulHom : TopCat.of G ⊗ TopCat.of G ⟶ TopCat.of G :=
  TopCat.ofHom ⟨fun p : G × G => p.1 * p.2, continuous_mul⟩

/-- **Products are additive modulo decomposables.** -/
theorem pb_mul_sub_mem_Dec [PathConnectedSpace G] (hG : FiniteTypeQ (TopCat.of G))
    {X : TopCat.{0}} (f g : C(X, G)) {d : ℕ} (hd : 0 < d) (y : HQ (TopCat.of G) d) :
    pb (TopCat.ofHom (f * g)) d y - pb (TopCat.ofHom f) d y - pb (TopCat.ofHom g) d y
      ∈ Dec X d := by
  have hax := sub_pb_axes_mem_Dec (TopCat.of G) (TopCat.of G) hG (1 : G) (1 : G) hd
    (pb mulHom d y)
  have e1 : lift (𝟙 (TopCat.of G)) (TopCat.const (1 : G)) ≫ (mulHom : _ ⟶ TopCat.of G) =
      𝟙 _ := by
    ext x; show (x : G) * 1 = x; exact mul_one _
  have e2 : lift (TopCat.const (1 : G)) (𝟙 (TopCat.of G)) ≫ (mulHom : _ ⟶ TopCat.of G) =
      𝟙 _ := by
    ext x; show (1 : G) * x = x; exact one_mul _
  have e1' : pb (lift (𝟙 (TopCat.of G)) (TopCat.const (1 : G))) d (pb mulHom d y) = y := by
    rw [← pb_comp, e1, pb_id]
  have e2' : pb (lift (TopCat.const (1 : G)) (𝟙 (TopCat.of G))) d (pb mulHom d y) = y := by
    rw [← pb_comp, e2, pb_id]
  rw [e1', e2'] at hax
  have h := pb_mem_Dec (lift (TopCat.ofHom f) (TopCat.ofHom g)) hax
  have e3 : lift (TopCat.ofHom f) (TopCat.ofHom g) ≫ (mulHom : _ ⟶ TopCat.of G) =
      TopCat.ofHom (f * g) := by
    ext x; rfl
  rw [map_sub, map_sub, ← pb_comp, ← pb_comp, ← pb_comp, lift_fst, lift_snd, e3] at h
  exact h

omit [Group G] [IsTopologicalGroup G] in
theorem pb_ofHom_const {X : TopCat.{0}} (c : G) {d : ℕ} (hd : d ≠ 0) :
    pb (TopCat.ofHom (ContinuousMap.const X c)) d = 0 :=
  pb_eq_zero_of_const _ ⟨c, fun _ => rfl⟩ hd

/-- **Inverses are negatives modulo decomposables.** -/
theorem pb_inv_add_mem_Dec [PathConnectedSpace G] (hG : FiniteTypeQ (TopCat.of G))
    {X : TopCat.{0}} (f : C(X, G)) {d : ℕ} (hd : 0 < d) (y : HQ (TopCat.of G) d) :
    pb (TopCat.ofHom f⁻¹) d y + pb (TopCat.ofHom f) d y ∈ Dec X d := by
  have h := pb_mul_sub_mem_Dec hG f f⁻¹ hd y
  have e : f * f⁻¹ = ContinuousMap.const X 1 := by ext x; simp
  rw [e, pb_ofHom_const _ hd.ne', LinearMap.zero_apply, zero_sub, sub_eq_add_neg, ← neg_add,
    neg_mem_iff, add_comm] at h
  exact h

/-! ### Exponent sums and word maps -/

/-- The exponent-sum vector of a word: `CDCompact.exponentSumOf w j = expVec w j`. -/
noncomputable def expVec {n : ℕ} (w : Monoid.Coprod G (FreeGroup (Fin n))) : Fin n → ℤ :=
  Multiplicative.toAdd (Monoid.Coprod.lift (1 : G →* Multiplicative (Fin n → ℤ))
    (FreeGroup.lift fun i => Multiplicative.ofAdd (Pi.single i (1 : ℤ))) w)

/-- The exponent sum of the free generator `j` in `w ∈ G ∗ F(n)`; this is
`CDCompact.exponentSumOf`, so for `G = U(m)` it is `CDCompact.exponentSum` by `rfl`. -/
noncomputable abbrev exponentSum' {n : ℕ} (w : Monoid.Coprod G (FreeGroup (Fin n)))
    (j : Fin n) : ℤ :=
  CDCompact.exponentSumOf w j

omit [TopologicalSpace G] [IsTopologicalGroup G] in
theorem exponentSum'_eq_expVec {n : ℕ} (w : Monoid.Coprod G (FreeGroup (Fin n))) (j : Fin n) :
    exponentSum' w j = expVec w j := rfl

omit [TopologicalSpace G] [IsTopologicalGroup G] in
theorem expVec_mul {n : ℕ} (w w' : Monoid.Coprod G (FreeGroup (Fin n))) :
    expVec (w * w') = expVec w + expVec w' := by
  simp [expVec]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
theorem expVec_inv {n : ℕ} (w : Monoid.Coprod G (FreeGroup (Fin n))) :
    expVec w⁻¹ = -expVec w := by
  simp [expVec]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
theorem expVec_inl {n : ℕ} (g : G) :
    expVec (Monoid.Coprod.inl g : Monoid.Coprod G (FreeGroup (Fin n))) = 0 := by
  simp [expVec]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
theorem expVec_one {n : ℕ} : expVec (1 : Monoid.Coprod G (FreeGroup (Fin n))) = 0 := by
  simp [expVec]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
theorem expVec_inr_of {n : ℕ} (i : Fin n) :
    expVec (Monoid.Coprod.inr (FreeGroup.of i) : Monoid.Coprod G (FreeGroup (Fin n))) =
      Pi.single i 1 := by
  simp [expVec]

theorem continuous_wordEval {ι : Type} (w : Monoid.Coprod G (FreeGroup ι)) :
    Continuous fun x : ι → G => Monoid.Coprod.lift (MonoidHom.id G) (FreeGroup.lift x) w := by
  induction w using Monoid.Coprod.induction_on with
  | inl g => simpa using continuous_const
  | inr v =>
    simp only [Monoid.Coprod.lift_apply_inr]
    induction v using FreeGroup.induction_on with
    | one => simpa using continuous_const
    | of i => simpa [FreeGroup.lift_apply_of] using continuous_apply i
    | inv_of i ih => simp only [map_inv]; exact ih.inv
    | mul a b ha hb => simp only [map_mul]; exact ha.mul hb
  | mul a b ha hb => simp only [map_mul]; exact ha.mul hb

/-- The word map `x ↦ w(x)` of `w ∈ G ∗ F(ι)`, constants included. -/
noncomputable def wordMap {ι : Type} (w : Monoid.Coprod G (FreeGroup ι)) : C(ι → G, G) :=
  ⟨fun x => Monoid.Coprod.lift (MonoidHom.id G) (FreeGroup.lift x) w, continuous_wordEval w⟩

theorem wordMap_apply {ι : Type} (w : Monoid.Coprod G (FreeGroup ι)) (x : ι → G) :
    wordMap w x = Monoid.Coprod.lift (MonoidHom.id G) (FreeGroup.lift x) w := rfl

theorem wordMap_mul {ι : Type} (w w' : Monoid.Coprod G (FreeGroup ι)) :
    wordMap (w * w') = wordMap w * wordMap w' := by
  ext x; simp [wordMap_apply]

theorem wordMap_inv {ι : Type} (w : Monoid.Coprod G (FreeGroup ι)) :
    wordMap w⁻¹ = (wordMap w)⁻¹ := by
  ext x; simp [wordMap_apply]

/-! ### Linearity modulo decomposables -/

/-- The `j`-th projection `Gⁿ → G`. -/
noncomputable abbrev projQ {n : ℕ} (j : Fin n) : TopCat.of (Fin n → G) ⟶ TopCat.of G :=
  TopCat.ofHom ⟨fun x : Fin n → G => x j, by fun_prop⟩

/-- `f^* y ≡ Σ_j e_j • pr_j^* y (mod Dec)`. -/
def IsLinMod {n : ℕ} {d : ℕ} (y : HQ (TopCat.of G) d) (f : C(Fin n → G, G)) (e : Fin n → ℤ) :
    Prop :=
  pb (TopCat.ofHom f) d y - ∑ j, (e j : ℚ) • pb (projQ (G := G) j) d y ∈
    Dec (TopCat.of (Fin n → G)) d

section Lin

variable [PathConnectedSpace G] (hG : FiniteTypeQ (TopCat.of G)) {n d : ℕ} (hd : 0 < d)
  (y : HQ (TopCat.of G) d)
include hG hd

theorem IsLinMod.mul {f g : C(Fin n → G, G)} {e e' : Fin n → ℤ} (hf : IsLinMod y f e)
    (hg : IsLinMod y g e') : IsLinMod y (f * g) (e + e') := by
  have h0 := pb_mul_sub_mem_Dec (X := TopCat.of (Fin n → G)) hG f g hd y
  have := add_mem (add_mem h0 hf) hg
  unfold IsLinMod
  convert this using 1
  simp only [Pi.add_apply, Int.cast_add, add_smul, Finset.sum_add_distrib]
  abel

theorem IsLinMod.inv {f : C(Fin n → G, G)} {e : Fin n → ℤ} (hf : IsLinMod y f e) :
    IsLinMod y f⁻¹ (-e) := by
  have h0 := pb_inv_add_mem_Dec (X := TopCat.of (Fin n → G)) hG f hd y
  have := sub_mem h0 hf
  unfold IsLinMod
  convert this using 1
  simp only [Pi.neg_apply, Int.cast_neg, neg_smul, Finset.sum_neg_distrib]
  abel

omit [Group G] [IsTopologicalGroup G] [PathConnectedSpace G] hG in
theorem isLinMod_const (c : G) : IsLinMod (n := n) y (ContinuousMap.const _ c) 0 := by
  unfold IsLinMod
  rw [pb_ofHom_const (X := TopCat.of (Fin n → G)) c hd.ne', LinearMap.zero_apply]
  simp

omit [Group G] [IsTopologicalGroup G] [PathConnectedSpace G] hG hd in
theorem isLinMod_proj (i : Fin n) :
    IsLinMod (n := n) y ⟨fun x : Fin n → G => x i, by fun_prop⟩ (Pi.single i 1) := by
  unfold IsLinMod
  have : ∑ j, (((Pi.single i (1 : ℤ) : Fin n → ℤ) j : ℤ) : ℚ) • pb (projQ (G := G) j) d y =
      pb (projQ (G := G) i) d y := by
    rw [Finset.sum_eq_single i (fun j _ hj => by simp [hj]) (by simp)]
    simp
  rw [this, sub_self]
  exact zero_mem _

theorem isLinMod_wordMap (w : Monoid.Coprod G (FreeGroup (Fin n))) :
    IsLinMod y (wordMap w) (expVec w) := by
  induction w using Monoid.Coprod.induction_on with
  | inl g =>
    have e : wordMap (Monoid.Coprod.inl g : Monoid.Coprod G (FreeGroup (Fin n))) =
        ContinuousMap.const _ g := by
      ext x; simp [wordMap_apply]
    rw [e, expVec_inl]
    exact isLinMod_const hd y g
  | inr v =>
    induction v using FreeGroup.induction_on with
    | one =>
      have e : wordMap (Monoid.Coprod.inr 1 : Monoid.Coprod G (FreeGroup (Fin n))) =
          ContinuousMap.const _ 1 := by
        ext x; simp [wordMap_apply]
      rw [e, map_one, expVec_one]
      exact isLinMod_const hd y 1
    | of i =>
      have e : wordMap (Monoid.Coprod.inr (FreeGroup.of i) :
          Monoid.Coprod G (FreeGroup (Fin n))) = ⟨fun x : Fin n → G => x i, by fun_prop⟩ := by
        ext x; simp [wordMap_apply, FreeGroup.lift_apply_of]
      rw [e, expVec_inr_of]
      exact isLinMod_proj y i
    | inv_of i ih =>
      rw [map_inv, wordMap_inv, expVec_inv]
      exact ih.inv hG hd y
    | mul a b ha hb =>
      rw [map_mul, wordMap_mul, expVec_mul]
      exact ha.mul hG hd y hb
  | mul a b ha hb =>
    rw [wordMap_mul, expVec_mul]
    exact ha.mul hG hd y hb

end Lin

/-- **Word maps are linear modulo decomposables (N3).** -/
theorem pb_wordMap_sub_mem_Dec [PathConnectedSpace G] (hG : FiniteTypeQ (TopCat.of G))
    {n : ℕ} (w : Monoid.Coprod G (FreeGroup (Fin n))) {d : ℕ} (hd : 0 < d)
    (y : HQ (TopCat.of G) d) :
    pb (TopCat.ofHom (wordMap w)) d y
      - ∑ j, (exponentSum' w j : ℚ) • pb (TopCat.ofHom ⟨fun x : Fin n → G => x j, by fun_prop⟩) d y
      ∈ Dec (TopCat.of (Fin n → G)) d :=
  isLinMod_wordMap hG hd y w

/-! ### Bridge to `CDCompact.gerstenhaberRothausU` -/

/-- `CDCompact.exponentSum` is `exponentSum'` at `G = U(m)`. -/
theorem exponentSum_eq_exponentSum' {m n : ℕ} (w : Monoid.Coprod (U m) (FreeGroup (Fin n)))
    (j : Fin n) : CDCompact.exponentSum w j = exponentSum' w j := rfl

/-- `CDCompact.evalWord` is the word map, for any group topology on `U(m)`. -/
theorem evalWord_eq_wordMap {m n : ℕ} [TopologicalSpace (U m)] [IsTopologicalGroup (U m)]
    (x : Fin n → U m) (w : Monoid.Coprod (U m) (FreeGroup (Fin n))) :
    CDCompact.evalWord x w = wordMap w x := rfl

end CDCompact.GR
