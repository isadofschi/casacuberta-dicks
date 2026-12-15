/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.GerstenhaberRothaus.WordMap

/-!
# Gerstenhaber–Rothaus: generation and surjectivity of `T^*`

* `CDCompact.GR.le_span_pb_proj_sup_Dec` (N4): in positive degrees, `H^d(Gⁿ)` is spanned by the
  pullbacks along the projections and the decomposables.
* `CDCompact.GR.surjective_pb_systemMap` (N5): if the exponent-sum matrix of
  `w : Fin n → G ∗ F(n)` is invertible over `ℚ`, then the system map
  `T = (T_{w_i})_i : Gⁿ → Gⁿ` is onto on rational cohomology in every positive degree.
-/

namespace CDCompact.GR

open CategoryTheory MonoidalCategory CartesianMonoidalCategory

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- `Gⁿ⁺¹ → G × Gⁿ`, `x ↦ (x 0, tail x)`. -/
noncomputable def splitHom (n : ℕ) :
    TopCat.of (Fin (n + 1) → G) ⟶ TopCat.of G ⊗ TopCat.of (Fin n → G) :=
  TopCat.ofHom ⟨fun x : Fin (n + 1) → G => (x 0, Fin.tail x), by fun_prop⟩

/-- `G × Gⁿ → Gⁿ⁺¹`, `(g, x) ↦ cons g x`. -/
noncomputable def consHom (n : ℕ) :
    TopCat.of G ⊗ TopCat.of (Fin n → G) ⟶ TopCat.of (Fin (n + 1) → G) :=
  TopCat.ofHom ⟨fun p : G × (Fin n → G) => Fin.cons (α := fun _ => G) p.1 p.2,
    Continuous.finCons (A := fun _ => G) continuous_fst continuous_snd⟩

omit [Group G] [IsTopologicalGroup G] in
theorem splitHom_consHom (n : ℕ) : splitHom (G := G) n ≫ consHom n = 𝟙 _ := by
  ext x i
  exact congrFun (Fin.cons_self_tail x) i

omit [Group G] [IsTopologicalGroup G] in
theorem splitHom_fst (n : ℕ) :
    splitHom (G := G) n ≫ fst _ _ = projQ (G := G) (0 : Fin (n + 1)) := rfl

omit [Group G] [IsTopologicalGroup G] in
theorem splitHom_snd_projQ (n : ℕ) (j : Fin n) :
    splitHom (G := G) n ≫ snd _ _ ≫ projQ j = projQ (G := G) j.succ := rfl

/-- The span of the pullbacks along the projections `Gⁿ → G`. -/
noncomputable abbrev projSpan (G : Type) [TopologicalSpace G] (n d : ℕ) :
    Submodule ℚ (HQ (TopCat.of (Fin n → G)) d) :=
  Submodule.span ℚ (⋃ j : Fin n, Set.range (pb (projQ (G := G) j) d))

omit [Group G] [IsTopologicalGroup G] in
theorem pb_projQ_mem_projSpan {n d : ℕ} (j : Fin n) (y : HQ (TopCat.of G) d) :
    pb (projQ (G := G) j) d y ∈ projSpan G n d :=
  Submodule.subset_span (Set.mem_iUnion.2 ⟨j, y, rfl⟩)

omit [IsTopologicalGroup G] in
/-- **Generation (N4).** -/
theorem le_span_pb_proj_sup_Dec [PathConnectedSpace G] (hG : FiniteTypeQ (TopCat.of G))
    (n : ℕ) {d : ℕ} (hd : 0 < d) :
    ⊤ ≤ projSpan G n d ⊔ Dec (TopCat.of (Fin n → G)) d := by
  induction n with
  | zero =>
    intro z _
    have h0 : pb (𝟙 (TopCat.of (Fin 0 → G))) d = 0 :=
      pb_eq_zero_of_const _ ⟨fun i => i.elim0, fun x => funext fun i => i.elim0⟩ hd.ne'
    have : z = 0 := by rw [← pb_id _ d z, h0, LinearMap.zero_apply]
    rw [this]
    exact zero_mem _
  | succ n ih =>
    intro z _
    set M := projSpan G (n + 1) d ⊔ Dec (TopCat.of (Fin (n + 1) → G)) d
    set z' := pb (consHom (G := G) n) d z
    have hz : z = pb (splitHom n) d z' := by
      rw [← pb_comp, splitHom_consHom, pb_id]
    have hax := sub_pb_axes_mem_Dec (TopCat.of G) (TopCat.of (Fin n → G)) hG (1 : G)
      (fun _ => (1 : G)) hd z'
    set a := pb (lift (𝟙 (TopCat.of G)) (TopCat.const (fun _ => (1 : G)))) d z'
    set b := pb (lift (TopCat.const (1 : G)) (𝟙 (TopCat.of (Fin n → G)))) d z'
    -- the three pieces
    have h1 : pb (splitHom n) d (z' - pb (fst _ _) d a - pb (snd _ _) d b) ∈ M :=
      Submodule.mem_sup_right (pb_mem_Dec _ hax)
    have h2 : pb (splitHom n) d (pb (fst _ _) d a) ∈ M := by
      rw [← pb_comp, splitHom_fst]
      exact Submodule.mem_sup_left (pb_projQ_mem_projSpan _ a)
    have hle : projSpan G n d ⊔ Dec (TopCat.of (Fin n → G)) d ≤
        M.comap (pb (splitHom (G := G) n ≫ snd _ _) d) := by
      refine sup_le (Submodule.span_le.2 ?_)
        ((Dec_le_comap _ d).trans (Submodule.comap_mono le_sup_right))
      intro v hv
      obtain ⟨j, c, rfl⟩ := Set.mem_iUnion.1 hv
      change pb (splitHom n ≫ snd _ _) d (pb (projQ j) d c) ∈ M
      rw [← pb_comp, Category.assoc, splitHom_snd_projQ]
      exact Submodule.mem_sup_left (pb_projQ_mem_projSpan _ c)
    have h3 : pb (splitHom n) d (pb (snd _ _) d b) ∈ M := by
      rw [← pb_comp]
      exact hle (ih (Submodule.mem_top (x := b)))
    have := add_mem (add_mem h1 h2) h3
    have e : z' - pb (fst _ _) d a - pb (snd _ _) d b + pb (fst _ _) d a + pb (snd _ _) d b = z' := by
      abel
    rwa [← map_add, ← map_add, e, ← hz] at this

/-- The system map `T : Gⁿ → Gⁿ`, `x ↦ (w_i(x))_i`. -/
noncomputable def systemMap {n : ℕ} (w : Fin n → Monoid.Coprod G (FreeGroup (Fin n))) :
    C(Fin n → G, Fin n → G) :=
  ⟨fun x i => wordMap (w i) x, continuous_pi fun i => (wordMap (w i)).continuous⟩

theorem systemMap_apply {n : ℕ} (w : Fin n → Monoid.Coprod G (FreeGroup (Fin n)))
    (x : Fin n → G) (i : Fin n) : systemMap w x i = wordMap (w i) x := rfl

theorem systemMap_projQ {n : ℕ} (w : Fin n → Monoid.Coprod G (FreeGroup (Fin n))) (i : Fin n) :
    TopCat.ofHom (systemMap w) ≫ projQ i = TopCat.ofHom (wordMap (w i)) := rfl

/-- **Surjectivity of `T^*` (N5).** If the exponent-sum matrix is invertible over `ℚ`, the
system map is onto on rational cohomology in every positive degree. -/
theorem surjective_pb_systemMap [PathConnectedSpace G] (hG : FiniteTypeQ (TopCat.of G))
    {n : ℕ} (w : Fin n → Monoid.Coprod G (FreeGroup (Fin n)))
    (hdet : (Matrix.of fun i j => (exponentSum' (w i) j : ℚ)).det ≠ 0) {d : ℕ} (hd : 0 < d) :
    Function.Surjective (pb (TopCat.ofHom (systemMap w)) d) := by
  refine surjective_pb_of_le_range_sup_Dec _ (fun d hd => ?_) d hd
  set T := TopCat.ofHom (systemMap w)
  refine (le_span_pb_proj_sup_Dec hG n hd).trans (sup_le (Submodule.span_le.2 ?_) le_sup_right)
  intro v hv
  obtain ⟨l, y, rfl⟩ := Set.mem_iUnion.1 hv
  set D : Matrix (Fin n) (Fin n) ℚ := Matrix.of fun i j => (exponentSum' (w i) j : ℚ)
  set u : Fin n → HQ (TopCat.of (Fin n → G)) d := fun i => pb T d (pb (projQ i) d y)
  set v : Fin n → HQ (TopCat.of (Fin n → G)) d := fun j => pb (projQ j) d y
  have hu : ∀ i, u i - ∑ j, D i j • v j ∈ Dec _ d := by
    intro i
    simp only [u, v, ← pb_comp, systemMap_projQ, T]
    exact pb_wordMap_sub_mem_Dec hG (w i) hd y
  have hsum : ∑ i, D⁻¹ l i • (u i - ∑ j, D i j • v j) ∈ Dec _ d :=
    Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (hu i)
  have hcalc : ∑ i, D⁻¹ l i • ∑ j, D i j • v j = v l := by
    simp_rw [Finset.smul_sum, smul_smul]
    rw [Finset.sum_comm]
    simp_rw [← Finset.sum_smul]
    have hinv : D⁻¹ * D = 1 := Matrix.nonsing_inv_mul D (isUnit_iff_ne_zero.2 hdet)
    have : ∀ j, ∑ i, D⁻¹ l i * D i j = (1 : Matrix (Fin n) (Fin n) ℚ) l j := fun j => by
      rw [← hinv, Matrix.mul_apply]
    simp_rw [this, Matrix.one_apply, ite_smul, one_smul, zero_smul]
    simp
  have hrange : ∑ i, D⁻¹ l i • u i ∈ LinearMap.range (pb T d) :=
    ⟨∑ i, D⁻¹ l i • pb (projQ i) d y, by simp [u, map_sum, map_smul]⟩
  have key : v l = ∑ i, D⁻¹ l i • u i - ∑ i, D⁻¹ l i • (u i - ∑ j, D i j • v j) := by
    rw [← hcalc]
    simp only [smul_sub, Finset.sum_sub_distrib]
    abel
  change v l ∈ _
  rw [key]
  exact sub_mem (Submodule.mem_sup_left hrange) (Submodule.mem_sup_right hsum)

end CDCompact.GR
