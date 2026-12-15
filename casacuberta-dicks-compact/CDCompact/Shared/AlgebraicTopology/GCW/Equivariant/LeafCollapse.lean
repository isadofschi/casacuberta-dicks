/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Collapsing a free arc

Let `Y'` be a closed subset of a Hausdorff space `X` and `γ : [0, 1] → X` an injective path whose
image meets `Y'` only at its end `γ 1 ∈ Y'`. Then `Y' ∪ range γ` deformation retracts onto `Y'`
(push the arc to its end, `γ s ↦ γ (s + τ (1 - s))`, identity on `Y'`). In particular, if `Y'` is
contractible, so is `Y' ∪ range γ` (`contractibleSpace_union_arc`).

This is the geometric step of the proof that finite trees are contractible
(`CDCompact.Equivariant.Tree`): removing a leaf and its edge.
-/

open Set Topology unitInterval

namespace CDCompact.Equivariant

/-- The reparametrization `(τ, s) ↦ s + τ (1 - s)` of the unit interval, pushing `s` to `1`. -/
def pushOne (p : I × I) : I :=
  ⟨p.2 + p.1 * (1 - p.2), by
    obtain ⟨⟨a, ha0, ha1⟩, ⟨b, hb0, hb1⟩⟩ := p
    constructor <;> dsimp only <;> nlinarith⟩

lemma continuous_pushOne : Continuous pushOne :=
  Continuous.subtype_mk (by fun_prop) _

@[simp] lemma pushOne_zero (s : I) : pushOne (0, s) = s := by
  apply Subtype.ext; simp [pushOne]

@[simp] lemma pushOne_one (s : I) : pushOne (1, s) = 1 := by
  apply Subtype.ext; simp [pushOne]

@[simp] lemma pushOne_right_one (τ : I) : pushOne (τ, 1) = 1 := by
  apply Subtype.ext; simp [pushOne]

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- **Collapsing a free arc.** If `γ` is an injective path meeting the closed set `Y'` only at
`γ 1 ∈ Y'`, and `Y'` is contractible, then `Y' ∪ range γ` is contractible. -/
theorem contractibleSpace_union_arc {Y' : Set X} (γ : C(I, X)) (hγ : Function.Injective γ)
    (hY' : IsClosed Y') (h1 : γ 1 ∈ Y') (hmeet : ∀ t, γ t ∈ Y' → γ t = γ 1)
    [ContractibleSpace Y'] : ContractibleSpace ↥(Y' ∪ range γ) := by
  classical
  set Y := Y' ∪ range γ with hYdef
  have hemb : IsEmbedding γ := (γ.continuous.isClosedEmbedding hγ).isEmbedding
  let e : I ≃ₜ range γ := hemb.toHomeomorph
  have he : ∀ t, e.symm ⟨γ t, mem_range_self t⟩ = t := fun t =>
    e.symm_apply_eq.mpr (Subtype.ext rfl)
  have heγ : ∀ (y : X) (h : y ∈ range γ), γ (e.symm ⟨y, h⟩) = y := fun y h =>
    congrArg Subtype.val (e.apply_symm_apply ⟨y, h⟩)
  have hclosedγ : IsClosed (range γ) := (isCompact_range γ.continuous).isClosed
  -- the homotopy, as a function to `X`
  let F : I × Y → X := fun q =>
    if h : (q.2 : X) ∈ range γ then γ (pushOne (q.1, e.symm ⟨q.2, h⟩)) else q.2
  have hFA : ContinuousOn F {q | (q.2 : X) ∈ range γ} := by
    rw [continuousOn_iff_continuous_domRestrict]
    have : ({q | (q.2 : X) ∈ range γ} : Set (I × Y)).domRestrict F = fun q =>
        γ (pushOne (q.1.1, e.symm ⟨q.1.2, q.2⟩)) := by
      funext q; exact dite_eq_left q.2
    rw [this]
    refine γ.continuous.comp (continuous_pushOne.comp (Continuous.prodMk (by fun_prop) ?_))
    exact e.symm.continuous.comp (Continuous.subtype_mk (by fun_prop) _)
  have hFB : ContinuousOn F {q | (q.2 : X) ∈ Y'} := by
    refine (continuous_subtype_val.comp continuous_snd).continuousOn.congr ?_
    intro q hq
    simp only [F, Function.comp_apply]
    split_ifs with h
    · obtain ⟨t, ht⟩ := h
      have h1' : (q.2 : X) = γ 1 := ht ▸ hmeet t (ht ▸ hq)
      have : e.symm ⟨q.2, ⟨t, ht⟩⟩ = 1 := by
        simp_rw [h1']; exact he 1
      rw [this, pushOne_right_one, h1']
    · rfl
  have hF : Continuous F := by
    rw [← continuousOn_univ]
    have hU : (univ : Set (I × Y)) = {q | (q.2 : X) ∈ range γ} ∪ {q | (q.2 : X) ∈ Y'} := by
      ext q
      simp only [mem_univ, mem_union, mem_ofPred_eq, true_iff]
      rcases q.2.2 with h | h
      · exact Or.inr h
      · exact Or.inl h
    rw [hU]
    refine hFA.union_of_isClosed hFB ?_ ?_
    · exact hclosedγ.preimage (continuous_subtype_val.comp continuous_snd)
    · exact hY'.preimage (continuous_subtype_val.comp continuous_snd)
  have hFmem : ∀ q, F q ∈ Y := by
    intro q
    simp only [F]
    split_ifs with h
    · exact Or.inr (mem_range_self _)
    · exact q.2.2
  have hF1 : ∀ y : Y, F (1, y) ∈ Y' := by
    intro y
    simp only [F]
    split_ifs with h
    · rw [pushOne_one]; exact h1
    · rcases y.2 with h' | h'
      · exact h'
      · exact absurd h' h
  let i : C(Y', Y) := ⟨fun y => ⟨y, Or.inl y.2⟩, by fun_prop⟩
  let r : C(Y, Y') := ⟨fun y => ⟨F (1, y), hF1 y⟩,
    Continuous.subtype_mk (hF.comp (Continuous.prodMk continuous_const continuous_id)) _⟩
  let H : ContinuousMap.Homotopy (ContinuousMap.id Y) (i.comp r) :=
    { toFun := fun q => ⟨F q, hFmem q⟩
      continuous_toFun := Continuous.subtype_mk hF _
      map_zero_left := by
        intro y
        apply Subtype.ext
        simp only [F, ContinuousMap.id_apply]
        split_ifs with h
        · rw [pushOne_zero, heγ]
        · rfl
      map_one_left := fun y => rfl }
  have hnull : (i.comp r).Nullhomotopic := by
    have := ((id_nullhomotopic Y').comp_right i).comp_left r
    simpa using this
  obtain ⟨y₀, hy₀⟩ := hnull
  rw [contractible_iff_id_nullhomotopic]
  exact ⟨y₀, (ContinuousMap.Homotopic.trans ⟨H⟩ hy₀)⟩

end CDCompact.Equivariant
