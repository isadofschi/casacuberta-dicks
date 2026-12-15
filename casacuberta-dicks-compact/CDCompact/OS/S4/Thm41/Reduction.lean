/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import Mathlib.GroupTheory.Solvable
import CDCompact.Shared.AlgebraicTopology.GCW.QuotientAction
import CDCompact.OS.S4.Thm41.PGroup
import CDCompact.OS.S1.Lemma16DimTwo

/-!
# [OS02, Theorem 4.1] (Segev): reduction to nonabelian simple groups and connectivity
(first half of the proof)

The statement is Segev's [S1, Theorem 3.4]; the proof formalized here is [OS02]'s proof of
Theorem 4.1, whose first half (this file) follows [S1].

The proof of `Segev.segevAcyclicFixedSet` (in `Core.lean`) reduces to the core
`Segev.segevSimpleCore`: the case where `G` is nonabelian simple, every proper fixed set is acyclic, `C^G` is nonempty
and has no reduced homology in degrees `≥ 1`. It asks for `C^G` to be connected (`H̃₀ = 0`).

The reduction is the minimal-counterexample argument of [OS02, Thm. 4.1]:
* **`p`-groups:** `smith_integral`.
* **A proper nontrivial normal subgroup `N`:** use induction on `N`, then on `G ⧸ N` acting on
  `C^N` (`isAdmissibleAction_quotient`). Note that `(C^N)^{G/N} = C^G`
  (`fixedSet_top_quotient`).
* **Simple `G`:** a solvable simple group is cyclic of prime order. If `G` is nonsolvable and
  `C^G ≠ ∅`, every proper `C^H` contains `C^G`, so it is acyclic by induction. Proper subgroups
  generate `G`, since `G` is not cyclic. So `H̃_{q+1}(C^G) = 0` by `fixedSet_homDimZero`
  ([OS02, Lemma 1.6]). Only `H̃₀` is left, and that is the core.
-/

open Set Topology

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

lemma fixedSet_top_quotient {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    {hadm : IsAdmissibleAction G C} {N : Subgroup G} [N.Normal] :
    fixedSet (⊤ : Subgroup (G ⧸ N)) (fixedSub hadm N) = fixedSet (⊤ : Subgroup G) C := by
  ext z
  constructor
  · intro hz
    have := mem_fixedSet_comap hz
    rwa [Subgroup.comap_top] at this
  · rintro ⟨y, hy, rfl⟩
    have hyN : (y : X) ∈ fixedSub hadm N := ⟨y, fun n _ => hy n trivial, rfl⟩
    refine ⟨⟨y, hyN⟩, fun q _ => ?_, rfl⟩
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    rw [mk_smul_fixedSub]
    exact Subtype.ext (show ((g • y : C) : X) = y from congrArg Subtype.val (hy g trivial))

end CDCompact
