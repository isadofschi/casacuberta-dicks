/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic
import CDCompact.Shared.AlgebraicTopology.Smith.Lefschetz

/-!
# The orbit Euler characteristic of an acyclic combinatorial complex

For a finite group `G` and a finite acyclic combinatorial `G`-2-complex `K`,
`#(V/G) - #(E/G) + #(F/G) = 1` (`CombComplex.Acyclic.card_orbits_sub_add_eq_one`). This is the
Euler characteristic of the orbit complex `K/G`, which is acyclic by Smith's orbit theorem
(`Smith.PermComplex.orbit_euler_eq_zero`).
-/

open MulAction Set

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-- **Orbit Euler characteristic of an acyclic complex.** -/
theorem Acyclic.card_orbits_sub_add_eq_one [Finite G] {K : CombComplex G} [Finite K.V]
    [Finite K.E] [Finite K.F] (hK : K.Acyclic) :
    (Nat.card (orbitRel.Quotient G K.V) : ℤ) - Nat.card (orbitRel.Quotient G K.E) +
      Nat.card (orbitRel.Quotient G K.F) = 1 := by
  have hfin : ∀ n, Finite (K.perm.S n) := fun n => by
    match n with
    | 0 => exact inferInstanceAs (Finite PEmpty)
    | 1 => exact inferInstanceAs (Finite PUnit)
    | 2 => exact inferInstanceAs (Finite K.V)
    | 3 => exact inferInstanceAs (Finite K.E)
    | 4 => exact inferInstanceAs (Finite K.F)
    | _ + 5 => exact inferInstanceAs (Finite PEmpty)
  let _ : ∀ n, MulAction G (K.perm.S n) := K.perm.mulAction
  have h := Smith.PermComplex.orbit_euler_eq_zero K.perm_bounded K.perm_h0 hK ⊤
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h
  have h0 : Nat.card (Smith.OrbitQ (⊤ : Subgroup G) (K.perm.S 0)) = 0 := by
    have : IsEmpty (Smith.OrbitQ (⊤ : Subgroup G) (K.perm.S 0)) :=
      ⟨fun q => K.perm_h0.false q.out⟩
    exact Nat.card_of_isEmpty
  have h1 : Nat.card (Smith.OrbitQ (⊤ : Subgroup G) (K.perm.S 1)) = 1 :=
    Nat.card_eq_one_iff_unique.mpr ⟨⟨fun a b => Quotient.inductionOn₂ a b fun x y =>
      Quotient.sound (by exact (orbitRel_apply).mpr ⟨1, rfl⟩)⟩, ⟨Quotient.mk _ PUnit.unit⟩⟩
  have h2 : Nat.card (Smith.OrbitQ (⊤ : Subgroup G) (K.perm.S 2)) =
      Nat.card (orbitRel.Quotient G K.V) := Smith.card_orbitQ_top K.V
  have h3 : Nat.card (Smith.OrbitQ (⊤ : Subgroup G) (K.perm.S 3)) =
      Nat.card (orbitRel.Quotient G K.E) := Smith.card_orbitQ_top K.E
  have h4 : Nat.card (Smith.OrbitQ (⊤ : Subgroup G) (K.perm.S 4)) =
      Nat.card (orbitRel.Quotient G K.F) := Smith.card_orbitQ_top K.F
  simp only [h0, h1, h2, h3, h4] at h
  push_cast at h
  linarith

end CDCompact.Comb.CombComplex
