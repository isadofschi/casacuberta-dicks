/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S2.Defs

/-!
# [OS02, Lemma 2.2]

`card_off_eq_index_mul`: if `G` acts on a finite set `α`, `I ⊆ α` is invariant and every
point outside `I` has stabilizer conjugate to `H`, then `#(α ∖ I) = [G:H] · #((α ∖ I)/G)`
(orbit–stabilizer, orbit by orbit). `osLemma22` applies it to the cells of each dimension.
-/

open Set Topology Topology.RelCWComplex MulAction

namespace CDCompact

section Count

variable {G α : Type} [Group G] [MulAction G α]

/-- **Orbit counting.** -/
theorem card_off_eq_index_mul [Finite G] [Finite α] (I : Set α)
    (hI : ∀ (g : G) (i : α), i ∈ I → g • i ∈ I) (H : Subgroup G)
    (hconj : ∀ i, i ∉ I → IsConjSubgroup (stabilizer G i) H) :
    Nat.card {i : α // i ∉ I} = H.index * Nat.card {ω : orbitRel.Quotient G α //
      ∀ i : α, (Quotient.mk _ i : orbitRel.Quotient G α) = ω → i ∉ I} := by
  classical
  set Q := {ω : orbitRel.Quotient G α //
      ∀ i : α, (Quotient.mk _ i : orbitRel.Quotient G α) = ω → i ∉ I}
  have hnot : ∀ i : α, i ∉ I → ∀ j : α,
      (Quotient.mk _ j : orbitRel.Quotient G α) = Quotient.mk _ i → j ∉ I := by
    intro i hi j hj hjI
    obtain ⟨g, hg⟩ := (orbitRel_apply).mp (Quotient.exact hj)
    have hg' : g • i = j := hg
    have := hI g⁻¹ j hjI
    rw [← hg', inv_smul_smul] at this
    exact hi this
  have : Fintype Q := Fintype.ofFinite Q
  let π : {i : α // i ∉ I} → Q := fun t => ⟨Quotient.mk _ t.1, fun j hj => hnot t.1 t.2 j hj⟩
  have hfib : ∀ q : Q, Nat.card {t // π t = q} = H.index := by
    intro q
    set a : α := q.1.out
    have ha : (Quotient.mk _ a : orbitRel.Quotient G α) = q.1 := Quotient.out_eq _
    have e1 : {t // π t = q} ≃ {j : α // (Quotient.mk _ j : orbitRel.Quotient G α) = q.1} :=
      { toFun := fun t => ⟨t.1.1, congrArg Subtype.val t.2⟩
        invFun := fun j => ⟨⟨j.1, q.2 j.1 j.2⟩, Subtype.ext j.2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    have e2 : {j : α // (Quotient.mk _ j : orbitRel.Quotient G α) = q.1} ≃ orbit G a :=
      Equiv.subtypeEquivRight fun j => by
        rw [← ha, Quotient.eq, orbitRel_apply]
    rw [Nat.card_congr (e1.trans e2), Nat.card_coe_set_eq, ← index_stabilizer]
    obtain ⟨g, hg⟩ := hconj a (q.2 a ha)
    rw [← hg]
    exact (Subgroup.index_map_equiv _ (MulAut.conj g)).symm
  rw [← Nat.card_congr (Equiv.sigmaFiberEquiv π), Nat.card_sigma]
  simp only [hfib, Finset.sum_const, Finset.card_univ, smul_eq_mul]
  rw [Nat.card_eq_fintype_card (α := Q)]
  ring

end Count

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- The index sets of a `G`-invariant subcomplex are invariant under the action on cells. -/
lemma smul_mem_I {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (E : CWComplex.Subcomplex C)
    (hE : IsInvariantSet G C (E : Set X)) (n : ℕ) (g : G) (i : cell C n) (hi : i ∈ E.I n) :
    Smith.cellSmul hadm g i ∈ E.I n := by
  by_contra hn
  obtain ⟨x, hx⟩ := Smith.ocell_nonempty n i
  have hxE : (x : X) ∈ (E : Set X) := CWComplex.Subcomplex.openCell_subset_of_mem E hi hx
  have h1 : ((g • x : C) : X) ∈ (E : Set X) := hE g x hxE
  have h2 : ((g • x : C) : X) ∈ openCell n (Smith.cellSmul hadm g i) :=
    Smith.cellSmul_spec hadm g i x hx
  exact (RelCWComplex.Subcomplex.disjoint_openCell_subcomplex_of_notMem E hn).ne_of_mem h2 h1 rfl

/-- **[OS02, Lemma 2.2]**. Let `X' ⊆ X` be finite `G`-complexes such
that every cell of `X ∖ X'` has isotropy conjugate to a fixed `H`. Then
`χ(X) - χ(X') = |G/H| (χ(X/G) - χ(X'/G))`.

**[OS02, Lemma 2.2]**. -/
theorem osLemma22 :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C)
      (E : CWComplex.Subcomplex C), IsInvariantSet G C (E : Set X) →
      ∀ H : Subgroup G,
        (∀ n (i : cell C n), i ∉ E.I n →
          letI := Smith.cellAction hadm n; IsConjSubgroup (stabilizer G i) H) →
        relCellEuler E.I = (H.index : ℤ) * relOrbitEuler hadm E.I := by
  intro G _ _ X _ _ C _ _ _ hadm E hE H hconj
  unfold relCellEuler relOrbitEuler
  rw [mul_finsum]
  refine finsum_congr fun n => ?_
  letI := Smith.cellAction hadm n
  have : Finite (cell C n) := RelCWComplex.FiniteType.finite_cell n
  have h := card_off_eq_index_mul (G := G) (E.I n) (fun g i hi => smul_mem_I hadm E hE n g i hi)
    H (hconj n)
  unfold orbitsOff
  rw [h]
  push_cast
  ring

end CDCompact
