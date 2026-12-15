/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Counting orbits

For a group action `G ↷ X`:

* `card_orbits_eq_of_bijective`: an equivariant bijection preserves the number of orbits;
* `orbitRel_compHom`, `card_orbits_compHom`: for surjective `π : G' →* G`, the action of `G'`
  through `π` has the same orbits;
* `card_orbits_eq_sum_one_div_index`: for finite `G`, the number of orbits inside an invariant set
  `P` is `∑_{i ∈ P} 1 / [G : G_i]` (all of `X`: `card_orbits_eq_sum_one_div_index_univ`);
* `exists_fin_orbit_reps`: a finite `G`-set has a system of orbit representatives indexed by
  `Fin #(α / G)`;
* `sum_stabilizer_orbit_reps`: a sum of a conjugation-invariant function of stabilizers over a
  system of orbit representatives does not depend on the system.
-/

namespace MulAction

variable {G : Type*} [Group G]

/-- Equivariant bijections preserve the number of orbits. -/
theorem card_orbits_eq_of_bijective {Y Z : Type*} [MulAction G Y] [MulAction G Z] (f : Y → Z)
    (hf : Function.Bijective f) (hs : ∀ (g : G) y, f (g • y) = g • f y) :
    Nat.card (orbitRel.Quotient G Z) = Nat.card (orbitRel.Quotient G Y) := by
  refine (Nat.card_congr (Quotient.congr (Equiv.ofBijective f hf) fun a b => ?_)).symm
  simp only [Equiv.ofBijective_apply, orbitRel_apply, mem_orbit_iff]
  constructor
  · rintro ⟨g, rfl⟩; exact ⟨g, (hs g b).symm⟩
  · rintro ⟨g, hg⟩; exact ⟨g, hf.1 (by rw [hs, hg])⟩

/-- For surjective `π`, the action through `π` has the same orbit relation. -/
theorem orbitRel_compHom {G' X : Type*} [Group G'] [MulAction G X] (π : G' →* G)
    (hπ : Function.Surjective π) :
    @MulAction.orbitRel G' X _ (MulAction.compHom X π) = MulAction.orbitRel G X := by
  ext x y
  constructor
  · rintro ⟨g, rfl⟩
    exact ⟨π g, rfl⟩
  · rintro ⟨g, rfl⟩
    obtain ⟨g', rfl⟩ := hπ g
    exact ⟨g', rfl⟩

/-- For surjective `π`, the action through `π` has as many orbits. -/
theorem card_orbits_compHom {G' X : Type*} [Group G'] [MulAction G X] (π : G' →* G)
    (hπ : Function.Surjective π) :
    Nat.card (@MulAction.orbitRel.Quotient G' X _ (MulAction.compHom X π)) =
      Nat.card (MulAction.orbitRel.Quotient G X) := by
  unfold MulAction.orbitRel.Quotient
  rw [orbitRel_compHom π hπ]

/-- **Counting orbits by `1/[G:G_i]`**: the number of orbits inside an invariant set. -/
theorem card_orbits_eq_sum_one_div_index {α : Type*} [Finite G] [MulAction G α] [Fintype α]
    (P : α → Prop) [DecidablePred P] (hP : ∀ (g : G) i, P i → P (g • i)) :
    (Nat.card {ω : orbitRel.Quotient G α //
        ∀ i : α, (Quotient.mk _ i : orbitRel.Quotient G α) = ω → P i} : ℚ) =
      ∑ i ∈ Finset.univ.filter P, (1 : ℚ) / ((stabilizer G i).index : ℚ) := by
  classical
  set Q := {ω : orbitRel.Quotient G α //
    ∀ i : α, (Quotient.mk _ i : orbitRel.Quotient G α) = ω → P i}
  have : Fintype Q := Fintype.ofFinite Q
  have htr : ∀ i j : α, (Quotient.mk _ j : orbitRel.Quotient G α) = Quotient.mk _ i →
      ∃ g : G, g • i = j := fun i j h => by
    obtain ⟨g, hg⟩ := orbitRel_apply.mp (Quotient.exact h)
    exact ⟨g, hg⟩
  have hinv : ∀ i, P i → ∀ j : α,
      (Quotient.mk _ j : orbitRel.Quotient G α) = Quotient.mk _ i → P j := by
    intro i hi j hj
    obtain ⟨g, rfl⟩ := htr i j hj
    exact hP g i hi
  let π : {i // P i} → Q := fun t => ⟨Quotient.mk _ t.1, fun j hj => hinv t.1 t.2 j hj⟩
  have hidx : ∀ i j : α, (Quotient.mk _ j : orbitRel.Quotient G α) = Quotient.mk _ i →
      (stabilizer G j).index = (stabilizer G i).index := by
    intro i j h
    obtain ⟨g, rfl⟩ := htr i j h
    rw [stabilizer_smul_eq_stabilizer_map_conj]
    exact Subgroup.index_map_equiv _ (MulAut.conj g)
  have hfib : ∀ q : Q, Nat.card {t // π t = q} = (stabilizer G q.1.out).index := by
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
  rw [Finset.sum_subtype (Finset.univ.filter P) (p := P) (fun _ => by simp),
    ← Fintype.sum_equiv (Equiv.sigmaFiberEquiv π) _ _ (fun _ => rfl), Fintype.sum_sigma,
    Nat.card_eq_fintype_card, ← Finset.card_univ, Finset.card_eq_sum_ones, Nat.cast_sum]
  refine Finset.sum_congr rfl fun q _ => ?_
  have hpos : ((stabilizer G q.1.out).index : ℚ) ≠ 0 := by
    exact_mod_cast Subgroup.index_ne_zero_of_finite
  have hc : ∀ t : {t // π t = q},
      (1 : ℚ) / ((stabilizer G ((Equiv.sigmaFiberEquiv π) ⟨q, t⟩).1).index : ℚ) =
      1 / ((stabilizer G q.1.out).index : ℚ) := fun t => by
    rw [Equiv.sigmaFiberEquiv_apply,
      hidx q.1.out t.1.1 (by rw [Quotient.out_eq]; exact congrArg Subtype.val t.2)]
  rw [Finset.sum_congr rfl fun t _ => hc t]
  rw [Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card, hfib, nsmul_eq_mul,
    Nat.cast_one, mul_one_div_cancel hpos]

/-- **Counting orbits by `1/[G:G_i]`**: `#(α / G) = ∑ᵢ 1/[G:G_i]`. -/
theorem card_orbits_eq_sum_one_div_index_univ (α : Type*) [Finite G] [MulAction G α] [Fintype α] :
    (Nat.card (orbitRel.Quotient G α) : ℚ) = ∑ i : α, 1 / ((stabilizer G i).index : ℚ) := by
  classical
  have e : Nat.card (orbitRel.Quotient G α) =
      Nat.card {ω : orbitRel.Quotient G α //
        ∀ i : α, (Quotient.mk _ i : orbitRel.Quotient G α) = ω → True} :=
    (Nat.card_congr (Equiv.subtypeUnivEquiv fun _ _ _ => trivial)).symm
  rw [e, card_orbits_eq_sum_one_div_index (fun _ : α => True) (fun _ _ _ => trivial),
    Finset.filter_true]

/-- **Enumeration of orbit representatives** of a finite `G`-set. -/
theorem exists_fin_orbit_reps (α : Type*) [MulAction G α] [Finite α] :
    ∃ σ : Fin (Nat.card (orbitRel.Quotient G α)) → α,
      (∀ f : α, ∃ (j : Fin (Nat.card (orbitRel.Quotient G α))) (g : G), g • σ j = f) ∧
      (∀ (i j : Fin (Nat.card (orbitRel.Quotient G α))) (g : G), g • σ i = σ j → i = j) := by
  let e : orbitRel.Quotient G α ≃ Fin (Nat.card (orbitRel.Quotient G α)) :=
    Finite.equivFin _
  refine ⟨fun j => (e.symm j).out, fun f => ?_, fun i j g h => ?_⟩
  · refine ⟨e (Quotient.mk (orbitRel G α) f), ?_⟩
    show ∃ g : G, g • (e.symm (e (Quotient.mk (orbitRel G α) f))).out = f
    rw [Equiv.symm_apply_apply]
    have h1 : (Quotient.mk (orbitRel G α) f).out ∈ orbit G f :=
      Quotient.mk_out (s := orbitRel G α) f
    obtain ⟨a, ha⟩ := mem_orbit_iff.1 h1
    exact ⟨a⁻¹, by rw [← ha, inv_smul_smul]⟩
  · apply e.symm.injective
    have h1 : (Quotient.mk (orbitRel G α) (e.symm i).out : orbitRel.Quotient G α) =
        Quotient.mk (orbitRel G α) (e.symm j).out :=
      (Quotient.sound (mem_orbit_iff.2 ⟨g, h⟩ : (e.symm j).out ∈ orbit G (e.symm i).out)).symm
    rwa [Quotient.out_eq, Quotient.out_eq] at h1

/-- Summing a function of stabilizers that is constant on orbits over a system `f` of orbit
representatives gives the sum over the orbits. -/
theorem sum_stabilizer_orbit_reps {ι X : Type*} [Fintype ι] [MulAction G X] [Finite X]
    (f : ι → X)
    (hf : Function.Bijective (fun i => (Quotient.mk (orbitRel G X) (f i) : orbitRel.Quotient G X)))
    (g : Subgroup G → ℤ) (hg : ∀ (a : G) (x : X), g (stabilizer G (a • x)) = g (stabilizer G x)) :
    ∑ i, g (stabilizer G (f i)) = ∑ᶠ q : orbitRel.Quotient G X, g (stabilizer G q.out) := by
  classical
  haveI : Fintype (orbitRel.Quotient G X) := Fintype.ofFinite _
  rw [finsum_eq_sum_of_fintype]
  rw [← Equiv.sum_comp (Equiv.ofBijective _ hf)]
  refine Finset.sum_congr rfl fun i _ => ?_
  show g (stabilizer G (f i)) = g (stabilizer G (Quotient.mk (orbitRel G X) (f i)).out)
  have h1 : (Quotient.mk (orbitRel G X) (f i)).out ∈ orbit G (f i) :=
    Quotient.mk_out (s := orbitRel G X) (f i)
  obtain ⟨a, ha⟩ := mem_orbit_iff.1 h1
  rw [← ha, hg]

end MulAction
