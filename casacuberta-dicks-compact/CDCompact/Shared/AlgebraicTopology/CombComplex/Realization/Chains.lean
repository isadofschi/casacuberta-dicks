/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Action
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.CWComplex.AlternatingIncidence

/-!
# The cellular chains of `|K.tri|` inside `N`

* `column_eq`: the cellular boundary column of a simplex is `εₙ` times its ordered simplicial
  boundary (TauCeti's alternating incidences).
* `fN`: the cells of `|K.tri|` as cells of `N`; it commutes with the differentials up to the units
  `εₙ` (`fN_comm`).
* `exactAt_iff_of_injective_smul`: exactness transfers along such a map.
-/

open Set Finsupp TauCeti Topology.RelCWComplex CDCompact.Comb.Realization CDCompact.Smith

noncomputable section

namespace CDCompact.Comb

/-- **Exactness along an injective cellular map commuting with `d` up to signs.** -/
lemma exactAt_iff_of_injective_smul {A B : ℕ → Type*}
    {dA : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)} {dB : ∀ n, (B (n + 1) →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ)}
    (f : ∀ n, A n → B n) (hf : ∀ n, Function.Injective (f n)) (u : ℕ → ℤ)
    (hu : ∀ n, u n * u n = 1)
    (hc : ∀ n x, dB n (mapDomain (f (n + 1)) x) = u n • mapDomain (f n) (dA n x))
    (PA : ∀ n, Set (A n)) (m : ℕ) :
    Smith.ExactAt dA (fun n => supported ℤ ℤ (PA n)) m ↔
      Smith.ExactAt dB (fun n => supported ℤ ℤ (f n '' PA n)) m := by
  have uu : ∀ n (y : B n →₀ ℤ), u n • u n • y = y := fun n y => by
    rw [smul_smul, hu, one_smul]
  constructor
  · intro h z hz hdz
    obtain ⟨z', hz', rfl⟩ := exists_mapDomain_of_mem _ hz
    have hd : dA m z' = 0 := by
      apply mapDomain_injective (hf m)
      rw [mapDomain_zero, ← uu m (mapDomain _ _), ← hc, hdz, smul_zero]
    obtain ⟨w', hw', rfl⟩ := h z' hz' hd
    refine ⟨u (m + 1) • mapDomain (f (m + 2)) w',
      Submodule.smul_mem _ _ (mapDomain_mem_image _ hw'), ?_⟩
    rw [map_smul, hc, uu]
  · intro h z' hz' hdz'
    obtain ⟨w, hw, hwz⟩ := h _ (mapDomain_mem_image _ hz')
      (by rw [hc, hdz', mapDomain_zero, smul_zero])
    obtain ⟨w', hw', rfl⟩ := exists_mapDomain_of_mem _ hw
    refine ⟨u (m + 1) • w', Submodule.smul_mem _ _ hw', ?_⟩
    apply mapDomain_injective (hf (m + 1))
    rw [map_smul, mapDomain_smul, ← hwz, hc]

namespace CombComplex

variable {G : Type} [Group G] {K : CombComplex G}

open TV

/-! ### No cells above dimension `2` -/

lemma isEmpty_realizationCell {m : ℕ} (hm : 3 ≤ m) :
    IsEmpty (AbstractSimplicialComplex.RealizationCell K.tri m) := by
  refine ⟨fun c => ?_⟩
  obtain ⟨-, t, ht, hst⟩ := c.1.2
  have := (Finset.card_le_card hst).trans (K.card_le_of_gen ht)
  rw [c.2] at this; omega

instance isEmpty_cell (m : ℕ) : IsEmpty (cell K.RC (m + 3)) :=
  isEmpty_realizationCell (by omega)

/-! ### Boundary columns -/

lemma isUnit_eps (n : ℕ) : realizationFaceIncidence ℤ n * realizationFaceIncidence ℤ n = 1 := by
  rcases Int.isUnit_iff.mp (isUnit_realizationFaceIncidence ℤ n) with h | h <;> rw [h] <;> norm_num

/-- **The cellular boundary of a simplex is `εₙ` times its ordered boundary.** -/
lemma column_eq {n : ℕ} (c : cell K.RC (n + 1)) :
    cellularBoundaryColumn K.RC ℤ n c =
      realizationFaceIncidence ℤ n • OrderedSimplicialChain.boundary ℤ n (single c 1) := by
  classical
  ext d
  rw [Finsupp.smul_apply, smul_eq_mul]
  by_cases hd : (d : AbstractSimplicialComplex.RealizationCell K.tri n).1.1 ⊆
      (c : AbstractSimplicialComplex.RealizationCell K.tri (n + 1)).1.1
  · obtain ⟨j, hj⟩ :=
      (AbstractSimplicialComplex.RealizationCell.exists_face_eq_iff_subset (K := K.tri) c d).mpr hd
    rw [← hj, OrderedSimplicialChain.boundary_single_one,
      OrderedSimplicialChain.boundaryCell_apply_face, mul_comm]
    exact cellularIncidence_realization_face_eq_neg_one_pow_mul_realizationFaceIncidence c j
  · rw [OrderedSimplicialChain.boundary_single_one,
      OrderedSimplicialChain.boundaryCell_apply_eq_zero_of_not_subset ℤ _ _ hd, mul_zero]
    by_contra hne
    have hs := support_cellularBoundaryColumn_realization_subset_faces (R := ℤ) (K := K.tri) c
      (Finsupp.mem_support_iff.mpr hne)
    obtain ⟨j, -, hj⟩ := Finset.mem_image.mp hs
    apply hd
    rw [← hj]
    exact AbstractSimplicialComplex.RealizationCell.face_val_subset c j

/-! ### The cellular complex inside `N` -/

/-- The cells of `|K.tri|` (shifted) as cells of `N`. -/
def fN : ∀ n, cS K.RC n → K.NA n
  | 0, c => c
  | 1, c => c
  | 2, c => c
  | 3, c => Sum.inl c
  | 4, c => Sum.inl c
  | _ + 5, c => (isEmpty_cell _).elim c

lemma fN_injective : ∀ n, Function.Injective (fN (K := K) n)
  | 0 => fun _ _ h => h
  | 1 => fun _ _ h => h
  | 2 => fun _ _ h => h
  | 3 => fun _ _ h => Sum.inl_injective h
  | 4 => fun _ _ h => Sum.inl_injective h
  | _ + 5 => fun c => (isEmpty_cell _).elim c

/-- The signs. -/
def uN : ℕ → ℤ
  | 2 => realizationFaceIncidence ℤ 0
  | 3 => realizationFaceIncidence ℤ 1
  | _ => 1

lemma uN_sq : ∀ n, uN n * uN n = 1
  | 0 => rfl
  | 1 => rfl
  | 2 => isUnit_eps 0
  | 3 => isUnit_eps 1
  | _ + 4 => rfl

lemma fN_comm : ∀ n (x : cS K.RC (n + 1) →₀ ℤ),
    K.nd n (mapDomain (fN (n + 1)) x) = uN n • mapDomain (fN n) (cd K.RC ℤ n x)
  | 0, _ => Subsingleton.elim _ _
  | 1, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add, smul_add]
    | single v a =>
      rw [mapDomain_single, cd_one_single, mapDomain_single]
      simp [nd, uN, fN]
  | 2, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add, smul_add]
    | single c a =>
      rw [mapDomain_single, ← smul_single_one, map_smul, nd2_single, cd_succ_succ_single,
        column_eq]
      change a • K.nd2 (Sum.inl c) = _
      simp only [nd2, uN]
      have he := isUnit_eps 0
      ext d
      erw [Finsupp.smul_apply, Finsupp.smul_apply, mapDomain_apply_of_injective (fN_injective 2) _ d,
        Finsupp.smul_apply]
      simp only [smul_eq_mul]
      erw [Finsupp.smul_apply, smul_eq_mul]
      linear_combination (-(a * ((OrderedSimplicialChain.boundary ℤ 0) (single c 1)) d)) * he
  | 3, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add, smul_add]
    | single c a =>
      rw [mapDomain_single, ← smul_single_one, map_smul, nd3_single, cd_succ_succ_single,
        column_eq]
      change a • K.nd3 (Sum.inl c) = _
      simp only [nd3, uN]
      have he := isUnit_eps 1
      ext x
      rcases x with d | e
      · erw [Finsupp.smul_apply, Finsupp.smul_apply, mapDomain_inl_inl,
          mapDomain_apply_of_injective (fN_injective 3) _ d, Finsupp.smul_apply]
        simp only [smul_eq_mul]
        erw [Finsupp.smul_apply, smul_eq_mul]
        linear_combination (-(a * ((OrderedSimplicialChain.boundary ℤ 1) (single c 1)) d)) * he
      · rw [Finsupp.smul_apply, Finsupp.smul_apply, mapDomain_inl_inr,
          mapDomain_of_notMem_range _ _ (by rintro ⟨y, hy⟩; cases hy)]
        simp
  | 4, x => by
    have : x = 0 := by
      ext c; exact (isEmpty_cell 0).elim c
    subst this; simp
  | _ + 5, x => by
    have : x = 0 := by
      ext c; exact (isEmpty_cell _).elim c
    subst this; simp

end CombComplex

end CDCompact.Comb
