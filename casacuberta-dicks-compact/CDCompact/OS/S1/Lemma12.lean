/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Solvable
import CDCompact.Shared.AlgebraicTopology.GCW.QuotientAction
import CDCompact.OS.S4.Thm41.Core
import CDCompact.OS.Defs

/-!
# [OS02, Lemma 1.2]: fixed point sets of 2-dimensional acyclic complexes

[OS02, Lemma 1.2]. From Segev's theorem (`segevAcyclicFixedSet`): for a fixed point free
`2`-dimensional acyclic `G`-complex, `F = {H | X^H ≠ ∅}` is a separating family and each `X^H`,
`H ∈ F`, is acyclic. The only non-formal axiom is closure under solvable extensions, which uses
the action of `K ⧸ H` on `X^H` (`isAdmissibleAction_quotient`).
-/

open Set Topology

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- **Fixed point sets of 2-dimensional acyclic complexes** ([OS02, Lemma 1.2]). For a fixed point
free 2-dimensional acyclic `G`-complex, the family `F = {H ≤ G | X^H ≠ ∅}` is separating, and `X^H`
is acyclic for every `H ∈ F` (so `X` is an H-universal `(G, F)`-complex; the isotropy groups lie in
`F` by definition of `F`).

**[OS02, Lemma 1.2]**, from Segev's theorem (`Segev.segevAcyclicFixedSet`). -/
theorem osLemma12 :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → FixedPointFree G C →
      IsSeparatingFamily {H : Subgroup G | (fixedSet H C).Nonempty} ∧
      ∀ H : Subgroup G, (fixedSet H C).Nonempty → IsAcyclic (fixedSet H C) := by
  intro G _ _ X _ _ C _ _ hadm hdim hacyc hfree
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, fun H hH =>
    isAcyclic_fixedSet hadm hdim hacyc H hH⟩
  · obtain ⟨x, hx⟩ := hacyc.1
    refine ⟨⊥, x, ⟨⟨x, hx⟩, fun h hh => ?_, rfl⟩⟩
    rw [(Subgroup.mem_bot).mp hh, one_smul]
  · rintro H ⟨_, y, hy, rfl⟩ g
    refine ⟨_, g • y, fun h' hh' => ?_, rfl⟩
    obtain ⟨h, hh, rfl⟩ := Subgroup.mem_map.mp hh'
    have := hy h hh
    have e : (MulAut.conj g).toMonoidHom h = g * h * g⁻¹ := rfl
    rw [e, mul_smul, mul_smul, inv_smul_smul, this]
  · rintro ⟨_, y, hy, rfl⟩
    obtain ⟨g, hg⟩ := hfree y
    exact hg (hy g trivial)
  · rintro H ⟨_, y, hy, rfl⟩ K hKH
    exact ⟨_, y, fun k hk => hy k (hKH hk), rfl⟩
  · intro H hH K hHK hnorm hsolv
    have hHne : (fixedSet H C).Nonempty := hH
    let hadmK := hadm.restrict K
    let N' : Subgroup K := H.subgroupOf K
    have hacycN : IsAcyclic (fixedSub hadmK N') := by
      change IsAcyclic (fixedSet N' C)
      rw [fixedSet_subgroupOf hHK]
      exact isAcyclic_fixedSet hadm hdim hacyc H hHne
    have hadmQ := isAdmissibleAction_quotient (hadm := hadmK) (N := N')
    have hdimQ : DimLE (fixedSub hadmK N') 2 := dimLE_subcomplex (hdim) _
    have hacycFix :=
      ((Segev.segevAcyclicFixedSet (K ⧸ N') X (fixedSub hadmK N') hadmQ hdimQ hacycN).2 hsolv)
    obtain ⟨_, x, hx, rfl⟩ := hacycFix.1
    refine ⟨_, toC x, fun k hk => ?_, rfl⟩
    have h1 := hx ((⟨k, hk⟩ : K) : K ⧸ N') trivial
    rw [mk_smul_fixedSub] at h1
    have h2 := congrArg toC h1
    rwa [toC_smul] at h2

end CDCompact
