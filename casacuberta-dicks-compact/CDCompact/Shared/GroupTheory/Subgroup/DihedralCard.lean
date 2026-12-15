/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.SubgroupConj
import CDCompact.Shared.GroupTheory.Subgroup.Card
import CDCompact.Shared.GroupTheory.Subgroup.Involution

/-!
# Orders and solvability of dihedral-type subgroups

Let `D = A ∪ A w⁻¹` (every `x ∈ D` has `x ∈ A` or `x w ∈ A`).

* `Subgroup.card_le_two_of_mul_self`: a subgroup of a cyclic group all of whose elements square
  to `1` has order at most `2`;
* `Subgroup.card_le_two_mul_inf`: every `X ≤ D` has `|X| ≤ 2 |X ⊓ A|`;
* `Subgroup.card_le_two_of_inf_eq_bot`: a subgroup of `D` meeting `A` trivially has order `≤ 2`;
* `Subgroup.isSolvable_of_dihedral`: `D` is solvable when `A` is commutative and normalized by `D`;
* `Subgroup.inf_conjugateBy_eq_bot_of_odd_card`: if `|A|` is odd and every element of `D ∖ A` is
  an involution, `A` meets a different conjugate of `D` trivially (given a uniqueness property
  of `A`).
-/

open Subgroup (conjugateBy mem_conjugateBy)

namespace Subgroup

variable {G : Type*} [Group G]

/-- A subgroup of a cyclic group all of whose elements square to `1` has order at most `2`. -/
theorem card_le_two_of_mul_self [Finite G] {A K : Subgroup G} [IsCyclic A] (hKA : K ≤ A)
    (hK : ∀ x ∈ K, x * x = 1) : Nat.card K ≤ 2 :=
  Subgroup.card_le_two_of_unique fun x hx y hy hx1 hy1 =>
    Subgroup.eq_of_mem_of_isCyclic_of_mul_self_eq_one (hKA hy) (hKA hx) (hK y hy) (hK x hx) hy1 hx1

/-- **Index-two bound.** If every element of `D` lies in `A` or `A w⁻¹`, then every subgroup
`X ≤ D` has `|X| ≤ 2 |X ⊓ A|`. -/
theorem card_le_two_mul_inf [Finite G] {A D X : Subgroup G} {w : G}
    (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) (hXD : X ≤ D) :
    Nat.card X ≤ 2 * Nat.card (X ⊓ A : Subgroup G) := by
  classical
  by_cases hex : ∃ x₀ ∈ X, x₀ ∉ A
  · obtain ⟨x₀, hx₀X, hx₀A⟩ := hex
    have hw₀ : x₀ * w ∈ A := (hD x₀ (hXD hx₀X)).resolve_left hx₀A
    have hmem : ∀ x : X, (x : G) ∉ A → (x : G) * x₀⁻¹ ∈ A := by
      intro x hx
      have h1 := (hD x (hXD x.2)).resolve_left hx
      have := A.mul_mem h1 (A.inv_mem hw₀)
      simpa [mul_assoc] using this
    let f : X → (X ⊓ A : Subgroup G) ⊕ (X ⊓ A : Subgroup G) := fun x =>
      if hx : (x : G) ∈ A then Sum.inl ⟨x, x.2, hx⟩ else
        Sum.inr ⟨x * x₀⁻¹, X.mul_mem x.2 (X.inv_mem hx₀X), hmem x hx⟩
    have hf : Function.Injective f := by
      intro x y hxy
      by_cases hx : (x : G) ∈ A <;> by_cases hy : (y : G) ∈ A <;>
        simp only [f, hx, hy, dif_pos, dif_neg, not_false_eq_true, Sum.inl.injEq, Sum.inr.injEq,
          reduceCtorEq] at hxy
      all_goals have h' := congrArg (fun z : (X ⊓ A : Subgroup G) => (z : G)) hxy
      all_goals simp only at h'
      all_goals first
        | exact Subtype.ext h'
        | exact Subtype.ext (mul_right_cancel h')
    have := Nat.card_le_card_of_injective f hf
    rwa [Nat.card_sum, ← two_mul] at this
  · push Not at hex
    rw [inf_eq_left.mpr hex]
    omega


/-- A dihedral-type subgroup `D = A ∪ A w⁻¹` (`A ≤ D` commutative and normalized by `D`,
`w ∈ D`) is solvable. -/
theorem isSolvable_of_dihedral {A D : Subgroup G} {w : G}
    (hA : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a) (hDA : ∀ d ∈ D, ∀ a ∈ A, d * a * d⁻¹ ∈ A)
    (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) (hwD : w ∈ D) : Group.IsSolvable D := by
  set E' := A.subgroupOf D
  have hnorm : E'.Normal := ⟨fun n hn h => hDA h h.2 n hn⟩
  have := hnorm
  have : Group.IsSolvable E' := Group.isSolvable_of_comm fun a b =>
    Subtype.ext (Subtype.ext (hA _ a.2 _ b.2))
  have hcases : ∀ a : D ⧸ E', a = 1 ∨ a = ((⟨w, hwD⟩ : D) : D ⧸ E')⁻¹ := by
    intro a
    induction a using QuotientGroup.induction_on with | H x => ?_
    rcases hD x x.2 with hx | hx
    · left
      exact (QuotientGroup.eq_one_iff x).mpr hx
    · right
      rw [eq_inv_iff_mul_eq_one, ← QuotientGroup.mk_mul, QuotientGroup.eq_one_iff]
      exact hx
  have : Group.IsSolvable (D ⧸ E') := Group.isSolvable_of_comm fun a b => by
    rcases hcases a with rfl | rfl <;> rcases hcases b with rfl | rfl <;> simp
  exact Group.isSolvable_of_ker_le_range E'.subtype (QuotientGroup.mk' E')
    (by rw [QuotientGroup.ker_mk', Subgroup.range_subtype])

/-- If `D = A ∪ A w⁻¹` (every `x ∈ D` has `x ∈ A` or `x w ∈ A`) and `K ≤ D` meets `A` trivially,
then `|K| ≤ 2`. -/
theorem card_le_two_of_inf_eq_bot [Finite G] {A D K : Subgroup G} {w : G}
    (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) (hKD : K ≤ D) (hKA : K ⊓ A = ⊥) : Nat.card K ≤ 2 := by
  have hnot : ∀ x ∈ K, x ≠ 1 → x * w ∈ A := by
    intro x hx hx1
    refine (hD x (hKD hx)).resolve_left fun hxA => hx1 ?_
    have : x ∈ K ⊓ A := ⟨hx, hxA⟩
    rwa [hKA, Subgroup.mem_bot] at this
  refine Subgroup.card_le_two_of_unique fun x hx y hy hx1 hy1 => ?_
  have hm : x * y⁻¹ ∈ A := by
    have := A.mul_mem (hnot x hx hx1) (A.inv_mem (hnot y hy hy1))
    have e : x * w * (y * w)⁻¹ = x * y⁻¹ := by group
    rwa [e] at this
  have : x * y⁻¹ ∈ K ⊓ A := ⟨K.mul_mem hx (K.inv_mem hy), hm⟩
  rw [hKA, Subgroup.mem_bot, mul_inv_eq_one] at this
  exact this

/-- **Dihedral-type subgroups meet other conjugates trivially.** Let `A ≤ D` with `|A|` odd and
`x² = 1` for `x ∈ D ∖ A`. If every nontrivial `x ∈ A ⊓ g A g⁻¹` forces `g D g⁻¹ = D`, then
`A ⊓ g D g⁻¹ = ⊥` whenever `g D g⁻¹ ≠ D`. -/
theorem inf_conjugateBy_eq_bot_of_odd_card {A D : Subgroup G} (hodd : Odd (Nat.card A))
    (hsq : ∀ x ∈ D, x ∉ A → x * x = 1) {g : G}
    (huniq : ∀ x, x ≠ 1 → x ∈ A → x ∈ conjugateBy g A → conjugateBy g D = D) (hne : conjugateBy g D ≠ D) :
    A ⊓ conjugateBy g D = ⊥ := by
  rw [eq_bot_iff]
  intro x hx
  obtain ⟨hxA, hxD⟩ := Subgroup.mem_inf.mp hx
  rw [Subgroup.mem_bot]
  by_contra hx1
  rw [mem_conjugateBy] at hxD
  by_cases hy : g⁻¹ * x * g ∈ A
  · exact hne (huniq x hx1 hxA (mem_conjugateBy.mpr hy))
  · have h := hsq _ hxD hy
    have hxx : x * x = 1 := by
      have e : g * ((g⁻¹ * x * g) * (g⁻¹ * x * g)) * g⁻¹ = x * x := by group
      rw [← e, h]
      group
    exact hx1 (Subgroup.eq_one_of_mem_of_mul_self_eq_one_of_odd_card hodd hxA hxx)

end Subgroup
