/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CWPi1.AddCell
import CDCompact.Shared.AlgebraicTopology.CWPi1.AttachCell
import CDCompact.Shared.AlgebraicTopology.CWPi1.PresentationAlgebra

/-!
# A presentation of `π₁(C)` relative to a subcomplex

Let `C` be a finite, path-connected relative CW complex of dimension at most `2` in a Hausdorff
space, and `A` a path-connected subcomplex with `x₀ ∈ A`. Then
```
π₁(C, x₀) ≃* (π₁(A, x₀) ∗ F(s)) ⧸ ⟨⟨w₁, …, w_r⟩⟩,
```
compatibly with the inclusion `A ⊆ C`, where `r` is the number of `2`-cells of `C ∖ A` and
`s + #(0-cells of C ∖ A) = #(1-cells of C ∖ A)`
(`Topology.RelCWComplex.exists_presentation_of_subcomplex`).

## Proof

The cells of `C ∖ A` are added to `A` one at a time, keeping a path-connected subcomplex `E`
together with a presentation of `π₁(E)` (`Subcomplex.Presents`): a surjection
`G ∗ F(S) →* π₁(E)`, `G = π₁(A, x₀)`, whose kernel is the normal closure of the relators. The
induction is on the number of cells not in `E`.
* If a `0`- or `1`-cell is missing, some `1`-cell `e ∉ E` has an end in `E`
  (`Subcomplex.exists_edge_of_notMem`, which uses that `C` is path connected). If its other end is
  in `E`, adding `e` adds a free generator (`AddsCell.edgeEquiv`). Otherwise the other end is a
  `0`-cell `v ∉ E`, and adding `v` and `e` does not change `π₁`
  (`Topology.fundamentalGroup_map_inclusion_bijective_of_whisker`).
* Otherwise every `2`-cell has its boundary in `E`, and adding one adds a relator
  (`AddsCell.twoCellEquiv`).
-/

open Set Topology Function

namespace Topology.RelCWComplex.Subcomplex

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]

/-- The number of `m`-cells of `F` not in `A`. -/
noncomputable def relCount (A F : Subcomplex C) (m : ℕ) : ℕ :=
  {j : cell C m | j ∈ F.I m ∧ j ∉ A.I m}.ncard

theorem coe_subset_of_le {A F : Subcomplex C} (h : A ≤ F) : (A : Set X) ⊆ F := h

/-- `π₁(F)` has a presentation relative to `π₁(A)`, with the relator and generator counts of
`F ∖ A`. -/
def Presents (A F : Subcomplex C) (hAF : A ≤ F) (x₀ : (A : Set X)) : Prop :=
  ∃ (S R : Type) (_ : Fintype S) (_ : Fintype R)
    (w : R → Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup S))
    (Φ : Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup S) →*
      FundamentalGroup (F : Set X) (ContinuousMap.inclusion (coe_subset_of_le hAF) x₀)),
    Surjective Φ ∧ Φ.ker = Subgroup.normalClosure (range w) ∧
    Φ.comp Monoid.Coprod.inl = FundamentalGroup.map
      (ContinuousMap.inclusion (coe_subset_of_le hAF)) x₀ ∧
    Fintype.card R = relCount A F 2 ∧ Fintype.card S + relCount A F 0 = relCount A F 1

/-- Maps induced by inclusions compose. -/
theorem map_inclusion_map_inclusion {S T U : Set X} (h₁ : S ⊆ T) (h₂ : T ⊆ U) (x : S)
    (γ : FundamentalGroup S x) :
    FundamentalGroup.map (ContinuousMap.inclusion h₂) (ContinuousMap.inclusion h₁ x)
        (FundamentalGroup.map (ContinuousMap.inclusion h₁) x γ) =
      FundamentalGroup.map (ContinuousMap.inclusion (h₁.trans h₂)) x γ := by
  obtain ⟨p, hp⟩ := Quotient.exists_rep γ.asHom
  ext
  change (FundamentalGroupoid.map (ContinuousMap.inclusion h₂)).map
    ((FundamentalGroupoid.map (ContinuousMap.inclusion h₁)).map γ.asHom) =
      (FundamentalGroupoid.map (ContinuousMap.inclusion (h₁.trans h₂))).map γ.asHom
  rw [← hp]
  rfl

theorem map_inclusion_self {S : Set X} (h : S ⊆ S) (x : S) (γ : FundamentalGroup S x) :
    FundamentalGroup.map (ContinuousMap.inclusion h) x γ = γ := by
  obtain ⟨p, hp⟩ := Quotient.exists_rep γ.asHom
  ext
  change (FundamentalGroupoid.map (ContinuousMap.inclusion h)).map γ.asHom = γ.asHom
  rw [← hp]
  rfl

theorem ker_comp_of_injective {G P Q : Type*} [Group G] [Group P] [Group Q] (Φ : G →* P)
    (f : P →* Q) (hf : Injective f) : (f.comp Φ).ker = Φ.ker := by
  ext x
  simp only [MonoidHom.mem_ker, MonoidHom.comp_apply]
  exact ⟨fun h ↦ hf (h.trans f.map_one.symm), fun h ↦ by rw [h, map_one]⟩

/-! ### The steps -/

theorem presents_self (A : Subcomplex C) (x₀ : (A : Set X)) : Presents A A le_rfl x₀ := by
  let Φ : Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup Empty) →*
      FundamentalGroup (A : Set X) (ContinuousMap.inclusion (coe_subset_of_le le_rfl) x₀) :=
    Monoid.Coprod.lift (FundamentalGroup.map (ContinuousMap.inclusion _) x₀) 1
  have hΦ (γ) : Φ (Monoid.Coprod.inl γ) = γ := by
    simp only [Φ, Monoid.Coprod.lift_apply_inl]
    exact map_inclusion_self _ x₀ γ
  let ι : FundamentalGroup (A : Set X) x₀ →*
      Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup Empty) := Monoid.Coprod.inl
  have hleft : ι.comp Φ = MonoidHom.id _ := by
    apply Monoid.Coprod.hom_ext
    · refine MonoidHom.ext fun γ ↦ ?_
      exact congrArg ι (hΦ γ)
    · apply FreeGroup.ext_hom
      intro a
      exact a.elim
  have hinj : Injective Φ := fun a b hab ↦ by
    have h1 := DFunLike.congr_fun hleft a
    have h2 := DFunLike.congr_fun hleft b
    simp only [MonoidHom.comp_apply, MonoidHom.id_apply] at h1 h2
    rw [← h1, ← h2]
    exact congrArg ι hab
  refine ⟨Empty, Empty, inferInstance, inferInstance, Empty.elim, Φ, fun γ ↦ ⟨_, hΦ γ⟩, ?_,
    Monoid.Coprod.lift_comp_inl _ _, ?_, ?_⟩
  · rw [range_eq_empty, Subgroup.normalClosure_empty]
    exact (MonoidHom.ker_eq_bot_iff _).2 hinj
  · simp [relCount]
  · simp [relCount]

section Steps

variable {A E : Subcomplex C} {hAE : A ≤ E} {x₀ : (A : Set X)}

theorem presents_of_bijective {F : Subcomplex C} (hEF : E ≤ F) (hP : Presents A E hAE x₀)
    (hbij : Bijective (FundamentalGroup.map (ContinuousMap.inclusion (coe_subset_of_le hEF))
      (ContinuousMap.inclusion (coe_subset_of_le hAE) x₀)))
    (h0 : relCount A F 0 = relCount A E 0 + 1) (h1 : relCount A F 1 = relCount A E 1 + 1)
    (h2 : relCount A F 2 = relCount A E 2) :
    Presents A F (hAE.trans hEF) x₀ := by
  obtain ⟨S, R, _, _, w, Φ, hs, hk, hc, hR, hS⟩ := hP
  let f := FundamentalGroup.map (ContinuousMap.inclusion (coe_subset_of_le hEF))
      (ContinuousMap.inclusion (coe_subset_of_le hAE) x₀)
  refine ⟨S, R, inferInstance, inferInstance, w, f.comp Φ, hbij.2.comp hs, ?_, ?_, ?_, ?_⟩
  · exact (ker_comp_of_injective _ _ hbij.1).trans hk
  · refine MonoidHom.ext fun γ ↦ ?_
    exact (congrArg f (DFunLike.congr_fun hc γ)).trans (map_inclusion_map_inclusion _ _ x₀ γ)
  · rw [hR, h2]
  · omega

variable [PathConnectedSpace (E : Set X)] [RelCWComplex.FiniteType C]

theorem presents_of_edge {F : Subcomplex C} {e : cell C 1} (h : AddsCell E F e)
    (hP : Presents A E hAE x₀) : Presents A F (hAE.trans h.le) x₀ := by
  letI := relOver h.le
  obtain ⟨S, R, _, _, w, Φ, hs, hk, hc, hR, hS⟩ := hP
  let y := ContinuousMap.inclusion (coe_subset_of_le hAE) x₀
  let δa := PathConnectedSpace.somePath y h.isOneCell.aD
  let δb := PathConnectedSpace.somePath y h.isOneCell.bD
  let eq := h.edgeEquiv δa δb
  refine ⟨Option S, R, inferInstance, inferInstance,
    MonoidHom.coprodOptionInclusion _ S ∘ w, eq.toMonoidHom.comp Φ.edgeExt,
    eq.surjective.comp (Φ.surjective_edgeExt hs), ?_, ?_, ?_, ?_⟩
  · exact (ker_comp_of_injective _ _ eq.injective).trans (Φ.ker_edgeExt hs w hk)
  · refine MonoidHom.ext fun γ ↦ ?_
    have e1 : Φ.edgeExt (Monoid.Coprod.inl γ) =
        Monoid.Coprod.inl (FundamentalGroup.map
          (ContinuousMap.inclusion (coe_subset_of_le hAE)) x₀ γ) := by
      rw [MonoidHom.edgeExt_inl]
      exact congrArg _ (DFunLike.congr_fun hc γ)
    exact (congrArg eq e1).trans ((h.edgeEquiv_inl δa δb _).trans
      (map_inclusion_map_inclusion _ _ x₀ γ))
  · rw [hR]
    exact (ncard_addsCell_of_ne h (A := A) (by norm_num : (2 : ℕ) ≠ 1)).symm
  · rw [Fintype.card_option]
    have h1 := ncard_addsCell_self h (A := A) (le_iff_I_subset.1 hAE)
    have h0 := ncard_addsCell_of_ne h (A := A) (by norm_num : (0 : ℕ) ≠ 1)
    simp only [relCount] at hS ⊢
    omega

theorem presents_of_twoCell {F : Subcomplex C} {i : cell C 2} (h : AddsCell E F i)
    (hP : Presents A E hAE x₀) : Presents A F (hAE.trans h.le) x₀ := by
  letI := relOver h.le
  obtain ⟨S, R, _, _, w, Φ, hs, hk, hc, hR, hS⟩ := hP
  let y := ContinuousMap.inclusion (coe_subset_of_le hAE) x₀
  let δ := PathConnectedSpace.somePath y (h.isOneCell.attach 1)
  let eq := h.twoCellEquiv δ
  let π := eq.toMonoidHom.comp (QuotientGroup.mk' (h.isOneCell.relN δ))
  obtain ⟨r, hr⟩ := hs (h.isOneCell.relator δ)
  have hπ : π.ker = Subgroup.normalClosure {Φ r} := by
    refine (ker_comp_of_injective _ _ eq.injective).trans ?_
    rw [QuotientGroup.ker_mk', hr]
  refine ⟨S, Option R, inferInstance, inferInstance, fun o ↦ Option.elim o r w, π.comp Φ,
    (eq.surjective.comp (QuotientGroup.mk'_surjective _)).comp hs,
    MonoidHom.ker_comp_of_ker_eq_normalClosure Φ hs w hk r π hπ, ?_, ?_, ?_⟩
  · refine MonoidHom.ext fun γ ↦ ?_
    have e1 : Φ (Monoid.Coprod.inl γ) =
        FundamentalGroup.map (ContinuousMap.inclusion (coe_subset_of_le hAE)) x₀ γ :=
      DFunLike.congr_fun hc γ
    change eq (QuotientGroup.mk (Φ (Monoid.Coprod.inl γ))) = _
    rw [e1]
    exact (h.twoCellEquiv_mk δ _).trans (map_inclusion_map_inclusion _ _ x₀ γ)
  · rw [Fintype.card_option, hR]
    exact (ncard_addsCell_self h (A := A) (le_iff_I_subset.1 hAE)).symm
  · have h1 := ncard_addsCell_of_ne h (A := A) (by norm_num : (1 : ℕ) ≠ 2)
    have h0 := ncard_addsCell_of_ne h (A := A) (by norm_num : (0 : ℕ) ≠ 2)
    simp only [relCount] at hS ⊢
    omega

end Steps

end Topology.RelCWComplex.Subcomplex
