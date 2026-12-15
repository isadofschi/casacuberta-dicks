/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.Algebra.Group.Subgroup.Map

/-!
# Conjugates of subgroups

For `g : G` and `H : Subgroup G`, `Subgroup.conjugateBy g H = g H g⁻¹` is the image of `H`
under the inner automorphism `MulAut.conj g` (the form Mathlib uses in
`MulAction.stabilizer_smul_eq_stabilizer_map_conj`). It is an abbreviation, so every statement
below also applies to `H.map (MulAut.conj g).toMonoidHom`.

* Membership and order: `mem_conjugateBy`, `conj_mem_conjugateBy`, `card_conjugateBy`, `isPGroup_conjugateBy`.
* Action laws: `conjugateBy_mul`, `conjugateBy_conjugateBy`, `conjugateBy_one`, `conjugateBy_inv_conjugateBy`,
  `conjugateBy_conjugateBy_inv`; the same laws for the unfolded form (`map_conj_one`, …, next to
  TauCeti's `Subgroup.map_conj_map_conj`).
* Lattice operations: `conjugateBy` is an order automorphism (`conjugateBy_le_conjugateBy_iff`, `le_conjugateBy_iff`,
  `conjugateBy_lt_conjugateBy_iff`) commuting with `⊓`, `⊔`, `⊥`, `⊤` and commutators.
* Normalizers: `g ∈ N(H) ↔ gHg⁻¹ = H` (`mem_normalizer_iff_conjugateBy_eq`) and
  `N(gHg⁻¹) = g N(H) g⁻¹` (`normalizer_conjugateBy`).
* In a finite group a subgroup comparable with one of its conjugates equals it
  (`conjugateBy_eq_of_conjugateBy_le`, `conjugateBy_eq_of_le_conjugateBy`).
* Solvability, maximality and cyclic subgroups are conjugation invariant.
-/

open Set Subgroup

namespace Subgroup

variable {G : Type*} [Group G]

/-- The conjugate `g H g⁻¹` of a subgroup `H`. -/
abbrev conjugateBy (g : G) (H : Subgroup G) : Subgroup G := H.map (MulAut.conj g).toMonoidHom

/-! ### The unfolded form `H.map (MulAut.conj g).toMonoidHom` -/

theorem map_conj_one (H : Subgroup G) : H.map (MulAut.conj (1 : G)).toMonoidHom = H := by
  ext x
  simp [Subgroup.mem_map, MulAut.conj_apply]

theorem map_conj_inv_map_conj (H : Subgroup G) (a : G) :
    (H.map (MulAut.conj a).toMonoidHom).map (MulAut.conj a⁻¹).toMonoidHom = H := by
  rw [map_conj_map_conj, inv_mul_cancel, map_conj_one]

theorem map_conj_map_conj_inv (H : Subgroup G) (a : G) :
    (H.map (MulAut.conj a⁻¹).toMonoidHom).map (MulAut.conj a).toMonoidHom = H := by
  simpa using map_conj_inv_map_conj H a⁻¹

theorem le_map_conj_iff {H K : Subgroup G} {a : G} :
    H ≤ K.map (MulAut.conj a).toMonoidHom ↔ H.map (MulAut.conj a⁻¹).toMonoidHom ≤ K := by
  constructor
  · intro h
    have := Subgroup.map_mono (f := (MulAut.conj a⁻¹).toMonoidHom) h
    rwa [map_conj_inv_map_conj] at this
  · intro h
    have := Subgroup.map_mono (f := (MulAut.conj a).toMonoidHom) h
    rwa [map_conj_map_conj, mul_inv_cancel, map_conj_one] at this

/-! ### Membership and order -/

theorem mem_conjugateBy {g x : G} {H : Subgroup G} : x ∈ conjugateBy g H ↔ g⁻¹ * x * g ∈ H := by
  rw [Subgroup.mem_map_equiv, MulAut.conj_symm_apply]

theorem conj_mem_conjugateBy {g x : G} {H : Subgroup G} (hx : x ∈ H) : g * x * g⁻¹ ∈ conjugateBy g H := by
  rw [mem_conjugateBy]; simpa [mul_assoc] using hx

theorem card_conjugateBy (g : G) (H : Subgroup G) : Nat.card (conjugateBy g H) = Nat.card H :=
  Subgroup.card_map_of_injective (f := (MulAut.conj g).toMonoidHom) (MulAut.conj g).injective

theorem isPGroup_conjugateBy {p : ℕ} {H : Subgroup G} (hH : IsPGroup p H) (g : G) :
    IsPGroup p (conjugateBy g H) := hH.map _

theorem conjugateBy_zpowers (g x : G) : conjugateBy g (zpowers x) = zpowers (g * x * g⁻¹) := by
  show (zpowers x).map (MulAut.conj g).toMonoidHom = _
  rw [MonoidHom.map_zpowers]
  rfl

/-! ### Action laws -/

theorem conjugateBy_mul (g h : G) (H : Subgroup G) : conjugateBy (g * h) H = conjugateBy g (conjugateBy h H) :=
  (map_conj_map_conj H h g).symm

theorem conjugateBy_conjugateBy (a b : G) (H : Subgroup G) : conjugateBy a (conjugateBy b H) = conjugateBy (a * b) H :=
  map_conj_map_conj H b a

theorem conjugateBy_one (H : Subgroup G) : conjugateBy 1 H = H := map_conj_one H

theorem conjugateBy_inv_conjugateBy (g : G) (H : Subgroup G) : conjugateBy g⁻¹ (conjugateBy g H) = H :=
  map_conj_inv_map_conj H g

theorem conjugateBy_conjugateBy_inv (g : G) (H : Subgroup G) : conjugateBy g (conjugateBy g⁻¹ H) = H :=
  map_conj_map_conj_inv H g

theorem conjugateBy_eq_of_mem {H : Subgroup G} {g : G} (hg : g ∈ H) : conjugateBy g H = H := by
  ext x
  rw [mem_conjugateBy]
  constructor
  · intro h
    have := H.mul_mem (H.mul_mem hg h) (H.inv_mem hg)
    simpa [mul_assoc] using this
  · intro h
    exact H.mul_mem (H.mul_mem (H.inv_mem hg) h) hg

theorem conjugateBy_le_of_mem {g : G} {P H : Subgroup G} (hP : P ≤ H) (hg : g ∈ H) :
    conjugateBy g P ≤ H := by
  rw [← conjugateBy_eq_of_mem hg]
  exact Subgroup.map_mono hP

/-! ### Lattice operations -/

theorem conjugateBy_mono {g : G} {H K : Subgroup G} (h : H ≤ K) : conjugateBy g H ≤ conjugateBy g K :=
  Subgroup.map_mono h

theorem conjugateBy_le_conjugateBy_iff {g : G} {H K : Subgroup G} : conjugateBy g H ≤ conjugateBy g K ↔ H ≤ K := by
  refine ⟨fun h => ?_, conjugateBy_mono⟩
  have := conjugateBy_mono (g := g⁻¹) h
  rwa [conjugateBy_inv_conjugateBy, conjugateBy_inv_conjugateBy] at this

theorem le_conjugateBy_iff {g : G} {H K : Subgroup G} : H ≤ conjugateBy g K ↔ conjugateBy g⁻¹ H ≤ K := by
  rw [← conjugateBy_le_conjugateBy_iff (g := g⁻¹), conjugateBy_inv_conjugateBy]

theorem conjugateBy_lt_conjugateBy_iff {g : G} {H K : Subgroup G} : conjugateBy g H < conjugateBy g K ↔ H < K :=
  lt_iff_lt_of_le_iff_le' conjugateBy_le_conjugateBy_iff conjugateBy_le_conjugateBy_iff

theorem conjugateBy_lt_conjugateBy {g : G} {H K : Subgroup G} (h : H < K) : conjugateBy g H < conjugateBy g K :=
  conjugateBy_lt_conjugateBy_iff.mpr h

theorem conjugateBy_inf (g : G) (H K : Subgroup G) : conjugateBy g (H ⊓ K) = conjugateBy g H ⊓ conjugateBy g K :=
  Subgroup.map_inf_eq H K _ (MulAut.conj g).injective

theorem conjugateBy_sup (g : G) (H K : Subgroup G) : conjugateBy g (H ⊔ K) = conjugateBy g H ⊔ conjugateBy g K :=
  Subgroup.map_sup H K _

theorem inf_conjugateBy_eq (H K : Subgroup G) (g : G) :
    H ⊓ conjugateBy g K = conjugateBy g (K ⊓ conjugateBy g⁻¹ H) := by
  rw [conjugateBy_inf, conjugateBy_conjugateBy_inv, inf_comm]

theorem conjugateBy_bot (g : G) : conjugateBy g (⊥ : Subgroup G) = ⊥ := Subgroup.map_bot _

theorem conjugateBy_eq_bot_iff {g : G} {H : Subgroup G} : conjugateBy g H = ⊥ ↔ H = ⊥ :=
  Subgroup.map_eq_bot_iff_of_injective H (MulAut.conj g).injective

theorem conjugateBy_ne_bot {g : G} {H : Subgroup G} (h : H ≠ ⊥) : conjugateBy g H ≠ ⊥ :=
  fun h' => h (conjugateBy_eq_bot_iff.mp h')

theorem conjugateBy_top (g : G) : conjugateBy g (⊤ : Subgroup G) = ⊤ :=
  Subgroup.map_top_of_surjective _ (MulAut.conj g).surjective

theorem conjugateBy_eq_top_iff {g : G} {H : Subgroup G} : conjugateBy g H = ⊤ ↔ H = ⊤ := by
  constructor
  · intro h
    rw [← conjugateBy_inv_conjugateBy g H, h, conjugateBy_top]
  · rintro rfl
    exact conjugateBy_top g

theorem isCoatom_conjugateBy_iff {g : G} {H : Subgroup G} : IsCoatom (conjugateBy g H) ↔ IsCoatom H := by
  have key : ∀ (g : G) (H : Subgroup G), IsCoatom H → IsCoatom (conjugateBy g H) := by
    intro g H hH
    refine ⟨fun h => hH.1 (conjugateBy_eq_top_iff.mp h), fun L hL => ?_⟩
    have : H < conjugateBy g⁻¹ L := by
      have := conjugateBy_lt_conjugateBy (g := g⁻¹) hL
      rwa [conjugateBy_inv_conjugateBy] at this
    rw [← conjugateBy_conjugateBy_inv g L, hH.2 _ this, conjugateBy_top]
  refine ⟨fun h => ?_, key g H⟩
  have := key g⁻¹ _ h
  rwa [conjugateBy_inv_conjugateBy] at this

theorem conjugateBy_commutator (g : G) (H K : Subgroup G) :
    conjugateBy g ⁅H, K⁆ = ⁅conjugateBy g H, conjugateBy g K⁆ :=
  Subgroup.map_commutator _ _ _

/-! ### Normalizers -/

theorem conjugateBy_eq_of_mem_normalizer {g : G} {H : Subgroup G}
    (hg : g ∈ normalizer (H : Set G)) : conjugateBy g H = H := by
  ext x
  rw [mem_conjugateBy]
  exact ((mem_normalizer_iff''.mp hg) x).symm

theorem mem_normalizer_of_conjugateBy_eq {g : G} {H : Subgroup G} (h : conjugateBy g H = H) :
    g ∈ normalizer (H : Set G) := by
  rw [mem_normalizer_iff'']
  intro x
  rw [← mem_conjugateBy, h]

theorem mem_normalizer_iff_conjugateBy_eq {g : G} {H : Subgroup G} :
    g ∈ normalizer (H : Set G) ↔ conjugateBy g H = H :=
  ⟨conjugateBy_eq_of_mem_normalizer, mem_normalizer_of_conjugateBy_eq⟩

/-- `a H a⁻¹ = b H b⁻¹` when `a⁻¹ b ∈ H`. -/
theorem conjugateBy_eq_conjugateBy_of_inv_mul_mem {a b : G} {H : Subgroup G} (h : a⁻¹ * b ∈ H) :
    conjugateBy a H = conjugateBy b H := by
  rw [show b = a * (a⁻¹ * b) by group, conjugateBy_mul, conjugateBy_eq_of_mem h]

theorem normalizer_conjugateBy (g : G) (H : Subgroup G) :
    normalizer ((conjugateBy g H : Subgroup G) : Set G) = conjugateBy g (normalizer (H : Set G)) :=
  (Subgroup.map_equiv_normalizer_eq H (MulAut.conj g)).symm

theorem mem_normalizer_conjugateBy {H : Subgroup G} {g x : G}
    (hx : g⁻¹ * x * g ∈ normalizer (H : Set G)) :
    x ∈ normalizer ((conjugateBy g H : Subgroup G) : Set G) := by
  rw [normalizer_conjugateBy, mem_conjugateBy]
  exact hx

theorem conjugateBy_le_normalizer_conjugateBy {H M : Subgroup G} (g : G)
    (h : M ≤ normalizer (H : Set G)) :
    conjugateBy g M ≤ normalizer ((conjugateBy g H : Subgroup G) : Set G) := by
  rw [normalizer_conjugateBy]
  exact conjugateBy_mono h

theorem normalizer_conjugateBy_le_conjugateBy {H M : Subgroup G} (g : G)
    (h : normalizer (H : Set G) ≤ M) :
    normalizer ((conjugateBy g H : Subgroup G) : Set G) ≤ conjugateBy g M := by
  rw [normalizer_conjugateBy]
  exact conjugateBy_mono h

/-! ### Finite groups -/

/-- A subgroup contained in a conjugate of a subgroup of at most its order equals it. -/
theorem eq_conjugateBy_of_le_of_card_le [Finite G] {g : G} {P Q : Subgroup G} (h : Q ≤ conjugateBy g P)
    (hc : Nat.card P ≤ Nat.card Q) : Q = conjugateBy g P :=
  Subgroup.eq_of_le_of_card_ge h (by rw [card_conjugateBy]; exact hc)

/-- A conjugate of `H` contained in `H` equals `H`. -/
theorem conjugateBy_eq_of_conjugateBy_le [Finite G] {g : G} {H : Subgroup G} (h : conjugateBy g H ≤ H) :
    conjugateBy g H = H :=
  Subgroup.eq_of_le_of_card_ge h (by rw [card_conjugateBy])

/-- A subgroup contained in one of its conjugates equals it. -/
theorem conjugateBy_eq_of_le_conjugateBy [Finite G] {g : G} {H : Subgroup G} (h : H ≤ conjugateBy g H) :
    conjugateBy g H = H :=
  (Subgroup.eq_of_le_of_card_ge h (by rw [card_conjugateBy])).symm

/-! ### Invariant properties -/

theorem isSolvable_conjugateBy (g : G) {H : Subgroup G} (h : Group.IsSolvable H) :
    Group.IsSolvable (conjugateBy g H) :=
  Group.isSolvable_of_surjective ((MulAut.conj g).toMonoidHom.subgroupMap_surjective H)

theorem isSolvable_conjugateBy_iff {g : G} {H : Subgroup G} :
    Group.IsSolvable (conjugateBy g H) ↔ Group.IsSolvable H :=
  ⟨fun h => by have h' := isSolvable_conjugateBy g⁻¹ h; rwa [conjugateBy_inv_conjugateBy] at h',
    isSolvable_conjugateBy g⟩

/-- The conjugacy class of a subgroup. -/
def conjClass (K : Subgroup G) : Set (Subgroup G) := range fun g : G => conjugateBy g K

theorem conjugateBy_mem_conjClass (K : Subgroup G) (g : G) : conjugateBy g K ∈ conjClass K := ⟨g, rfl⟩

end Subgroup
