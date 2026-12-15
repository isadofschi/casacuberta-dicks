/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S4.CW
import CDCompact.OS.AppE.FourSubgroup
import CDCompact.Shared.GroupTheory.GroupAction.MultipleTransitivity

/-!
# [OS02, Cor. E.2]: 4-transitive actions

`fourTransitiveFixedPoint`: Cor. E.2 from the four-subgroup criterion (Prop. E.1,
`fourSubgroupCriterion`), using Segev's theorem.

* `|S| = 4`: the kernel `N` of `G → Sym(S)` lies in a point stabilizer, so `X^N ≠ ∅`, and `G/N`
  embeds in `S₄`, hence is solvable; Segev for `G/N` acting on the acyclic `X^N` gives a point
  of `X^G`.
* `|S| ≥ 5`: for distinct `s₁, …, s₄` let `Hᵢ` be the pointwise stabilizer of `{sⱼ | j ≠ i}`.
  Any three `Hⱼ` fix the remaining `sᵢ`, so they lie in a point stabilizer, which has fixed
  points. All four generate `G` (`MulAction.iSup_fixingSubgroup_image_ne_eq_top`, via
  `MulAction.fixingSubgroup_le_sup_fixingSubgroup_insert`): if `T` is a set of at most two points
  and `a ≠ b` lie outside it, then `G_(T) ≤ G_(T ∪ a) ⊔ G_(T ∪ b)`).
-/

open Set MulAction

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- **[OS02, Cor. E.2]**. If `G` acts `4`-transitively on a finite set `S`
with at least `4` elements and `X` is a 2-dimensional acyclic `G`-complex on which a point
stabilizer has fixed points, then `X^G ≠ ∅`.

**[OS02, Cor. E.2]**, unconditionally: the four-subgroup criterion is `fourSubgroupCriterion`. -/
theorem fourTransitiveFixedPoint :
    ∀ (G : Type) [Group G] [Finite G] (S : Type) [Finite S] [MulAction G S],
      4 ≤ Nat.card S → MulAction.IsMultiplyPretransitive G S 4 →
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [Topology.CWComplex C]
        [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      ∀ s : S, (fixedSet (MulAction.stabilizer G s) C).Nonempty →
        (fixedSet (⊤ : Subgroup G) C).Nonempty := by
  intro G _ _ S _ _ hS4 h4 X _ _ C _ _ hadm hdim hacyc s hs
  classical
  have : Fintype S := Fintype.ofFinite S
  rcases (show Nat.card S = 4 ∨ 5 ≤ Nat.card S by omega) with hS | hS
  · -- `|S| = 4`: `G` acts on `X^N` through a subgroup of `S₄`
    let φ := MulAction.toPermHom G S
    let N := φ.ker
    have hNs : N ≤ stabilizer G s := by
      intro g hg
      rw [mem_stabilizer_iff]
      have := congrArg (fun π : Equiv.Perm S => π s) (MonoidHom.mem_ker.mp hg)
      simpa [φ] using this
    have hN : (fixedSet N C).Nonempty := hs.mono (fixedSet_anti hNs C)
    have hsolv : Group.IsSolvable (G ⧸ N) := by
      have : Group.IsSolvable (Equiv.Perm S) := Equiv.Perm.isSolvable (by omega)
      exact Group.isSolvable_of_isSolvable_injective (QuotientGroup.kerLift_injective φ)
    have hacycN : IsAcyclic (fixedSub hadm N) :=
      isAcyclic_fixedSet hadm hdim hacyc N hN
    have hadmQ := isAdmissibleAction_quotient (hadm := hadm) (N := N)
    have hdimQ : DimLE (fixedSub hadm N) 2 := dimLE_subcomplex hdim _
    obtain ⟨_, x, hx, rfl⟩ :=
      ((Segev.segevAcyclicFixedSet (G ⧸ N) X (fixedSub hadm N) hadmQ hdimQ hacycN).2 hsolv).1
    refine ⟨_, toC x, fun g _ => ?_, rfl⟩
    have h1 := hx (g : G ⧸ N) trivial
    rw [mk_smul_fixedSub] at h1
    have h2 := congrArg toC h1
    rwa [toC_smul] at h2
  · -- `|S| ≥ 5`: the four-subgroup criterion
    obtain ⟨e⟩ : Nonempty (Fin 4 ↪ S) :=
      Function.Embedding.nonempty_of_card_le (by
        rw [Fintype.card_fin, ← Nat.card_eq_fintype_card]; omega)
    have hstab : ∀ t : S, (fixedSet (stabilizer G t) C).Nonempty := by
      intro t
      have : IsMultiplyPretransitive G S 1 :=
        isMultiplyPretransitive_of_le (n := 4) (by norm_num) hS4
      obtain ⟨g, hg⟩ := exists_smul_eq_of_injective (G := G) ![s] ![t]
        (Function.injective_of_subsingleton _) (Function.injective_of_subsingleton _)
      have hgt : g • s = t := by simpa using hg 0
      rw [← hgt, stabilizer_smul_eq_stabilizer_map_conj]
      exact fixedSet_map_conj_nonempty g hs
    have htop := MulAction.iSup_fixingSubgroup_image_ne_eq_top (G := G) hS e
    have := fourSubgroupCriterion G X C hadm hdim hacyc (fun i => fixingSubgroup G (e '' {j | j ≠ i})) (by
      intro i
      refine (hstab (e i)).mono (fixedSet_anti ?_ C)
      refine iSup₂_le fun j hji g hg => ?_
      rw [mem_stabilizer_iff]
      exact (mem_fixingSubgroup_iff G).mp hg _ ⟨i, Ne.symm hji, rfl⟩)
    rwa [htop] at this

end CDCompact
