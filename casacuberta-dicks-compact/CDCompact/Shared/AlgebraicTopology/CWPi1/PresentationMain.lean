/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CWPi1.Presentation

/-!
# A presentation of `π₁(C)` relative to a subcomplex: the induction

This file finishes `CDCompact/Shared/AlgebraicTopology/CWPi1/Presentation.lean`: the vertex+edge
step (`Subcomplex.presents_of_vertexEdge`), the induction on the number of missing cells
(`Subcomplex.presents_top`) and the final statement with `Fin`-indexed generators and relators
(`Topology.RelCWComplex.exists_presentation_of_subcomplex`).
-/

open Set Topology Function Metric

namespace Topology.RelCWComplex.Subcomplex

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]

/-! ### The vertex+edge step -/

theorem endpoints_cases {s t : ℝ} (hst : (s = -1 ∧ t = 1) ∨ (s = 1 ∧ t = -1)) (e : cell C 1)
    {x : X} (hx : x ∈ cellFrontier 1 e) : x = map 1 e (fun _ ↦ s) ∨ x = map 1 e (fun _ ↦ t) := by
  rcases cellFrontier_one_subset e hx with rfl | rfl <;>
    rcases hst with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp

theorem presents_of_vertexEdge [RelCWComplex.FiniteType C] {A E : Subcomplex C} {hAE : A ≤ E}
    {x₀ : (A : Set X)} (hE : IsPathConnected (E : Set X)) (e : cell C 1) {s t : ℝ}
    (hst : (s = -1 ∧ t = 1) ∨ (s = 1 ∧ t = -1))
    (hin : map 1 e (fun _ ↦ s) ∈ E) (hout : map 1 e (fun _ ↦ t) ∉ E)
    (hP : Presents A E hAE x₀) :
    ∃ (F : Subcomplex C) (hEF : E ≤ F), e ∈ F.I 1 ∧ IsPathConnected (F : Set X) ∧
      Presents A F (hAE.trans hEF) x₀ := by
  have habs : |t| = 1 := by rcases hst with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> simp
  have habs' : |s| = 1 := by rcases hst with ⟨rfl, -⟩ | ⟨rfl, -⟩ <;> simp
  obtain ⟨v, hvE, hv⟩ := exists_zeroCell_of_mem_skeletonLT_one E
    (map_one_mem_skeletonLT_one e habs) hout
  have hv' : closedCell 0 v = {map 1 e (fun _ ↦ t)} := by
    rw [closedCell_zero_eq_singleton]
    rw [openCell_zero_eq_singleton] at hv
    exact (mem_singleton_iff.1 hv ▸ rfl)
  have hfrv : cellFrontier 0 v ⊆ (E : Set X) := by
    rw [cellFrontier_zero_eq_empty]; exact empty_subset _
  set E1 := insertCell E v hfrv
  have hfre : cellFrontier 1 e ⊆ (E1 : Set X) := fun x hx ↦ by
    rcases endpoints_cases hst e hx with rfl | rfl
    · exact .inl hin
    · exact .inr (hv' ▸ rfl)
  set F := insertCell E1 e hfre
  have heE : e ∉ E.I 1 := fun he ↦ hout (E.closedCell_subset_of_mem he
    (cellFrontier_subset_closedCell 1 e ⟨fun _ ↦ t, by
      rw [mem_sphere_zero_iff_norm, pi_norm_const, Real.norm_eq_abs, habs], rfl⟩))
  have hE1 : AddsCell E E1 v := insertCell_addsCell E v hfrv hvE
  have heE1 : e ∉ E1.I 1 := by
    rintro (h | h)
    · exact heE h
    · exact absurd (congrArg Sigma.fst h) (by norm_num)
  have hF : AddsCell E1 F e := insertCell_addsCell E1 e hfre heE1
  have hEF : E ≤ F := hE1.le.trans hF.le
  -- `F` is `E` with the closed edge.
  have hC : (F : Set X) = (E : Set X) ∪ map 1 e '' closedBall 0 1 := by
    change ((E : Set X) ∪ closedCell 0 v) ∪ closedCell 1 e = _
    rw [hv', union_assoc, singleton_union, insert_eq_of_mem]
    · rfl
    · exact cellFrontier_subset_closedCell 1 e ⟨fun _ ↦ t, by
        rw [mem_sphere_zero_iff_norm, pi_norm_const, Real.norm_eq_abs, habs], rfl⟩
  have hDK : (E : Set X) ∩ map 1 e '' closedBall 0 1 ⊆ {map 1 e (fun _ ↦ s)} := by
    rintro x ⟨hxE, hx⟩
    change x ∈ closedCell 1 e at hx
    rw [← cellFrontier_union_openCell_eq_closedCell] at hx
    rcases hx with hx | hx
    · rcases endpoints_cases hst e hx with rfl | rfl
      · rfl
      · exact absurd hxE hout
    · exact absurd hxE ((E.disjoint_openCell_subcomplex_of_notMem heE).notMem_of_mem_left hx)
  have hne : map 1 e (fun _ ↦ (-1 : ℝ)) ≠ map 1 e (fun _ ↦ (1 : ℝ)) := by
    rcases hst with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact fun h ↦ hout (h ▸ hin)
    · exact fun h ↦ hout (h.symm ▸ hin)
  have hs₀ : (fun _ ↦ s : Fin 1 → ℝ) ∈ closedBall (0 : Fin 1 → ℝ) 1 := by
    rw [mem_closedBall_zero_iff, pi_norm_const, Real.norm_eq_abs, habs']
  have hbij := Topology.fundamentalGroup_map_inclusion_bijective_of_whisker (map 1 e)
    (continuousOn 1 e) (injOn_map_one e hne) hs₀ E.closed hC hDK hin
    (ContinuousMap.inclusion (coe_subset_of_le hAE) x₀)
  refine ⟨F, hEF, .inr rfl, ?_, presents_of_bijective hEF hP hbij ?_ ?_ ?_⟩
  · rw [hC]
    exact hE.union (isPathConnected_closedCell 1 e) ⟨_, hin,
      cellFrontier_subset_closedCell 1 e ⟨fun _ ↦ s, by
        rw [mem_sphere_zero_iff_norm, pi_norm_const, Real.norm_eq_abs, habs'], rfl⟩⟩
  · have h1 := ncard_addsCell_self hE1 (A := A) (le_iff_I_subset.1 hAE)
    have h2 := ncard_addsCell_of_ne hF (A := A) (by norm_num : (0 : ℕ) ≠ 1)
    simp only [relCount] at h1 h2 ⊢
    omega
  · have h1 := ncard_addsCell_of_ne hE1 (A := A) (by norm_num : (1 : ℕ) ≠ 0)
    have h2 := ncard_addsCell_self hF (A := A)
      (fun m ↦ (le_iff_I_subset.1 hAE m).trans (le_iff_I_subset.1 hE1.le m))
    simp only [relCount] at h1 h2 ⊢
    omega
  · have h1 := ncard_addsCell_of_ne hE1 (A := A) (by norm_num : (2 : ℕ) ≠ 0)
    have h2 := ncard_addsCell_of_ne hF (A := A) (by norm_num : (2 : ℕ) ≠ 1)
    simp only [relCount] at h1 h2 ⊢
    omega

/-! ### The induction -/

/-- The number of cells not in `E`. -/
noncomputable def missing (E : Subcomplex C) : ℕ :=
  {c : Σ m, cell C m | c.2 ∉ E.I c.1}.ncard

theorem missing_lt [RelCWComplex.Finite C] {E F : Subcomplex C} (hEF : E ≤ F) {m : ℕ}
    {j : cell C m} (hjE : j ∉ E.I m) (hjF : j ∈ F.I m) : missing F < missing E := by
  have : _root_.Finite (Σ m, cell C m) := finite_cells_of_finite
  refine ncard_lt_ncard ⟨fun c hc hcE ↦ hc (le_iff_I_subset.1 hEF c.1 hcE), fun h ↦ ?_⟩
    (toFinite _)
  exact h (show (⟨m, j⟩ : Σ m, cell C m) ∈ _ from hjE) hjF

theorem cellFrontier_two_subset {E : Subcomplex C} (hall : ∀ m ≤ 1, ∀ j : cell C m, j ∈ E.I m)
    (i : cell C 2) : cellFrontier 2 i ⊆ (E : Set X) := by
  intro x hx
  have hx' : x ∈ (skeletonLT C ((1 : ℕ) + 1) : Set X) := by
    have := cellFrontier_subset_skeletonLT 2 i hx
    convert this using 3
    norm_num
  rcases mem_skeletonLT_two hx' with hD | ⟨m, hm, j, hj⟩
  · exact E.base_subset hD
  · exact E.openCell_subset_of_mem (hall m hm j) hj

theorem eq_top_of_forall_mem {E : Subcomplex C} (h : ∀ m (j : cell C m), j ∈ E.I m) : E = ⊤ :=
  le_antisymm le_top (le_iff_I_subset.2 fun m j _ ↦ h m j)

/-- **Growing `A` to `C` cell by cell.** -/
theorem presents_top [RelCWComplex.Finite C] [PathConnectedSpace C]
    (hdim : ∀ n, 2 < n → IsEmpty (cell C n)) (A : Subcomplex C)
    [PathConnectedSpace (A : Set X)] (x₀ : (A : Set X)) : Presents A ⊤ le_top x₀ := by
  suffices key : ∀ k (E : Subcomplex C) (hAE : A ≤ E), missing E = k →
      IsPathConnected (E : Set X) → Presents A E hAE x₀ → Presents A ⊤ le_top x₀ from
    key _ A le_rfl rfl (isPathConnected_iff_pathConnectedSpace.2 inferInstance)
      (presents_self A x₀)
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro E hAE hk hE hP
  have : PathConnectedSpace (E : Set X) := isPathConnected_iff_pathConnectedSpace.1 hE
  by_cases h01 : (∃ v : cell C 0, v ∉ E.I 0) ∨ ∃ e : cell C 1, e ∉ E.I 1
  · obtain ⟨e, he, hend⟩ := exists_edge_of_notMem hAE ⟨x₀.1, x₀.2⟩ h01
    by_cases hboth : map 1 e (fun _ ↦ (-1 : ℝ)) ∈ E ∧ map 1 e (fun _ ↦ (1 : ℝ)) ∈ E
    · have hfr : cellFrontier 1 e ⊆ (E : Set X) := fun x hx ↦ by
        rcases cellFrontier_one_subset e hx with rfl | rfl
        · exact hboth.1
        · exact hboth.2
      have hF := insertCell_addsCell E e hfr he
      exact ih _ (hk ▸ missing_lt hF.le he (.inr rfl)) _ _ rfl
        (isPathConnected_insertCell one_ne_zero e hfr hE) (presents_of_edge hF hP)
    · have hst : ∃ s t : ℝ, ((s = -1 ∧ t = 1) ∨ (s = 1 ∧ t = -1)) ∧
          map 1 e (fun _ ↦ s) ∈ E ∧ map 1 e (fun _ ↦ t) ∉ E := by
        rcases hend with h | h
        · exact ⟨-1, 1, .inl ⟨rfl, rfl⟩, h, fun h' ↦ hboth ⟨h, h'⟩⟩
        · exact ⟨1, -1, .inr ⟨rfl, rfl⟩, h, fun h' ↦ hboth ⟨h', h⟩⟩
      obtain ⟨s, t, hst, hin, hout⟩ := hst
      obtain ⟨F, hEF, heF, hFc, hPF⟩ := presents_of_vertexEdge hE e hst hin hout hP
      exact ih _ (hk ▸ missing_lt hEF he heF) _ _ rfl hFc hPF
  · push_neg at h01
    have hall : ∀ m ≤ 1, ∀ j : cell C m, j ∈ E.I m := by
      intro m hm j
      interval_cases m
      · exact h01.1 j
      · exact h01.2 j
    by_cases h2 : ∃ i : cell C 2, i ∉ E.I 2
    · obtain ⟨i, hi⟩ := h2
      have hfr := cellFrontier_two_subset hall i
      have hF := insertCell_addsCell E i hfr hi
      exact ih _ (hk ▸ missing_lt hF.le hi (.inr rfl)) _ _ rfl
        (isPathConnected_insertCell two_ne_zero i hfr hE) (presents_of_twoCell hF hP)
    · push_neg at h2
      have htop : E = ⊤ := eq_top_of_forall_mem fun m j ↦ by
        rcases Nat.lt_or_ge 2 m with hm | hm
        · exact ((hdim m hm).false j).elim
        · interval_cases m
          · exact hall 0 zero_le_one j
          · exact hall 1 le_rfl j
          · exact h2 j
      subst htop
      exact hP

theorem relCount_top (A : Subcomplex C) (m : ℕ) :
    relCount A ⊤ m = Nat.card {i : cell C m // i ∉ A.I m} := by
  simp only [relCount, top_I, mem_univ, true_and]
  exact (Nat.card_coe_set_eq _).symm

end Topology.RelCWComplex.Subcomplex

namespace Topology.RelCWComplex

open Subcomplex

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]

/-- **A presentation of `π₁(C)` relative to a subcomplex.** Let `C` be a finite path-connected
relative CW complex of dimension at most `2` and `A` a path-connected subcomplex, `x₀ ∈ A`. Then
`(π₁(A, x₀) ∗ F(s)) ⧸ ⟨⟨w⟩⟩ ≃* π₁(C, x₀)` compatibly with the inclusion, for `r` words `w`, where
`r` is the number of `2`-cells of `C ∖ A` and `s + #(0-cells of C ∖ A) = #(1-cells of C ∖ A)`. -/
theorem exists_presentation_of_subcomplex [RelCWComplex.Finite C] [PathConnectedSpace C]
    (hdim : ∀ n, 2 < n → IsEmpty (cell C n)) (A : Subcomplex C)
    [PathConnectedSpace (A : Set X)] (hAC : (A : Set X) ⊆ C) (x₀ : (A : Set X)) :
    ∃ (s r : ℕ) (w : Fin r → Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup (Fin s)))
      (e : (Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup (Fin s)) ⧸
          Subgroup.normalClosure (Set.range w)) ≃*
        FundamentalGroup C (Set.inclusion hAC x₀)),
      (∀ γ : FundamentalGroup (A : Set X) x₀,
        e (QuotientGroup.mk (Monoid.Coprod.inl γ)) =
          FundamentalGroup.map ⟨Set.inclusion hAC, continuous_inclusion hAC⟩ x₀ γ) ∧
      r = Nat.card {i : cell C 2 // i ∉ A.I 2} ∧
      s + Nat.card {i : cell C 0 // i ∉ A.I 0} = Nat.card {i : cell C 1 // i ∉ A.I 1} := by
  obtain ⟨S, R, _, _, w, Φ, hs, hk, hc, hR, hS⟩ := presents_top hdim A x₀
  set G := FundamentalGroup (A : Set X) x₀
  let eS := Fintype.equivFin S
  let eR := Fintype.equivFin R
  let θ : Monoid.Coprod G (FreeGroup (Fin (Fintype.card S))) ≃* Monoid.Coprod G (FreeGroup S) :=
    MulEquiv.coprodCongr (MulEquiv.refl G) (FreeGroup.freeGroupCongr eS.symm)
  let Φ' : Monoid.Coprod G (FreeGroup (Fin (Fintype.card S))) →*
      FundamentalGroup C (Set.inclusion hAC x₀) := Φ.comp θ.toMonoidHom
  let w' : Fin (Fintype.card R) → Monoid.Coprod G (FreeGroup (Fin (Fintype.card S))) :=
    θ.symm ∘ w ∘ eR.symm
  have hs' : Surjective Φ' := hs.comp θ.surjective
  have hk' : Φ'.ker = Subgroup.normalClosure (Set.range w') := by
    change (Φ.comp θ.toMonoidHom).ker = _
    rw [← MonoidHom.comap_ker, hk]
    refine (Subgroup.comap_equiv_eq_map_symm θ _).trans ?_
    refine (Subgroup.map_normalClosure _ θ.symm.toMonoidHom
      (fun y ↦ ⟨θ y, θ.symm_apply_apply y⟩)).trans ?_
    congr 1
    ext x
    constructor
    · rintro ⟨_, ⟨r, rfl⟩, rfl⟩
      exact ⟨eR r, by simp [w']⟩
    · rintro ⟨r, rfl⟩
      exact ⟨w (eR.symm r), ⟨_, rfl⟩, rfl⟩
  refine ⟨Fintype.card S, Fintype.card R, w',
    (QuotientGroup.quotientMulEquivOfEq hk').symm.trans
      (QuotientGroup.quotientKerEquivOfSurjective Φ' hs'), fun γ ↦ ?_, ?_, ?_⟩
  · exact DFunLike.congr_fun hc γ
  · rw [hR, relCount_top]
  · rw [← relCount_top A 0, ← relCount_top A 1]
    exact hS

end Topology.RelCWComplex
