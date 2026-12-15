/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.GroupTheory.SubgroupConj
import CFSG.GroupTheory.SolvableHallNodes

/-!
# Hall subgroups of solvable subgroups

* `Subgroup.exists_mem_conjugateBy_le_of_isHallSubgroup`: in a finite solvable subgroup `M`, every
  `π`-subgroup `U ≤ M` has an `M`-conjugate inside any given Hall `π`-subgroup `T` of `M`
  (Hall containment and Hall conjugacy in solvable groups, from the vendored AxiomMath/CFSG
  library: `CFSG.SolvableHall.solvable_hall_containment`,
  `CFSG.exists_conj_eq_of_isHallSubgroup_of_solvable`).
-/

namespace Subgroup

variable {G : Type*} [Group G]

theorem exists_mem_conjugateBy_le_of_isHallSubgroup [Finite G] {M T U : Subgroup G}
    (hsolv : Group.IsSolvable M) {π : Set Nat.Primes} (hT : CFSG.IsHallSubgroup π (T.subgroupOf M))
    (hU : U ≤ M) (hUπ : CFSG.IsPiSubgroup π (U.subgroupOf M)) :
    ∃ m ∈ M, conjugateBy m U ≤ T := by
  obtain ⟨H, hH, hUH⟩ := CFSG.SolvableHall.solvable_hall_containment hsolv π _ hUπ
  obtain ⟨f, hf⟩ := CFSG.exists_conj_eq_of_isHallSubgroup_of_solvable hsolv hH hT
  refine ⟨f, f.2, ?_⟩
  intro y hy
  rw [mem_conjugateBy] at hy
  have h1 : (⟨(f : G)⁻¹ * y * f, hU hy⟩ : M) ∈ H := hUH hy
  have h2 : (MulAut.conj f).toMonoidHom ⟨(f : G)⁻¹ * y * f, hU hy⟩ ∈ T.subgroupOf M := by
    rw [hf]; exact Subgroup.mem_map_of_mem _ h1
  rw [Subgroup.mem_subgroupOf] at h2
  simpa [mul_assoc] using h2

end Subgroup
