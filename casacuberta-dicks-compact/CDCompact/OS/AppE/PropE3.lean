/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.AppE.FourTransitive
import CDCompact.FiniteSimpleGroups.SmallIsos.Alternating
import CDCompact.OS.S1.Lemma12
import CDCompact.FiniteSimpleGroups.SmallIsos.A6PSL29
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.CarriersM23M24
import CDCompact.OS.S6.Prop64Perm
import CDCompact.OS.S1.Defs
import CDCompact.Shared.GroupTheory.Perm.AlternatingStabilizer

/-!
# [OS02, Prop. E.3] from Cor. E.2

`osPropE3`: Prop. E.3 from the Mathieu facts (`mathieuTransitivity`) and the base case
`HasFixedPoints2 (A₆)` (which [OS02] get from `A₆ ≅ L₂(9)`, Prop. 6.4: `hasFixedPoints2_A6`); Cor.
E.2 (`fourTransitiveFixedPoint`) and Segev's theorem are proved.

* `HasFixedPoints2` is invariant under group isomorphism (`hasFixedPoints2_of_mulEquiv`).
* `hasFixedPoints2_of_fourTransitive`: if `G` is `4`-transitive on `≥ 4` points and a point
  stabilizer has `HasFixedPoints2`, so does `G` (Cor. E.2).
* `Aₙ₊₁` (`n ≥ 6`) is `4`-transitive on `n + 1` points with point stabilizer `≅ Aₙ`
  (`alternatingGroup.stabilizerMulEquiv`), so induction from `A₆` gives all `Aₙ`, `n ≥ 6`.
* `M₁₀ ⊇ A₆` with index `2`: `X^{A₆}` is acyclic (Segev) and `M₁₀/A₆` is solvable, so `M₁₀`
  fixes a point (`hasFixedPoints2_of_normal`); then `M₁₁`, and `M₁₂` (stabilizer `≅ M₁₁`).
* `M₂₄` is `5`-transitive, so the point stabilizer `M₂₃` is `4`-transitive on the other `23`
  points, with two-point stabilizer `≅ M₂₂`.
-/

open Set MulAction Topology

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-! ### Transport of `HasFixedPoints2` -/

/-- `HasFixedPoints2` transfers along a group isomorphism. -/
theorem hasFixedPoints2_of_mulEquiv {G H : Type} [Group G] [Group H] (e : G ≃* H)
    (hH : HasFixedPoints2 H) : HasFixedPoints2 G := by
  intro X _ _ C _ _ hadm hdim hacyc
  let : MulAction H C := MulAction.compHom C e.symm.toMonoidHom
  have hadmH : IsAdmissibleAction H C :=
    { continuous_smul := fun k => hadm.continuous_smul (e.symm k)
      smul_openCell := fun k n i => hadm.smul_openCell (e.symm k) n i
      fix_of_smul_openCell := fun k n i x => hadm.fix_of_smul_openCell (e.symm k) n i x }
  obtain ⟨_, ⟨y, hy, rfl⟩⟩ := hH X C hadmH hdim hacyc
  refine ⟨y, ⟨y, fun g _ => ?_, rfl⟩⟩
  have := hy (e g) trivial
  simpa [MulAction.compHom_smul_def] using this

/-- `HasFixedPoints2` of a subgroup gives fixed points of that subgroup. -/
theorem HasFixedPoints2.fixedSet_nonempty {G : Type} [Group G] {K : Subgroup G}
    (hK : HasFixedPoints2 K) {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hacyc : IsAcyclic C) :
    (fixedSet K C).Nonempty := by
  rw [← fixedSet_top_subgroup]
  exact hK X C (hadm.restrict K) hdim hacyc

/-- **[OS02, Cor. E.2] in `HasFixedPoints2` form.** -/
theorem hasFixedPoints2_of_fourTransitive {G S : Type}
    [Group G] [Finite G] [Finite S] [MulAction G S] (hS : 4 ≤ Nat.card S)
    [IsMultiplyPretransitive G S 4] (s : S) (hs : HasFixedPoints2 (stabilizer G s)) :
    HasFixedPoints2 G := fun X _ _ C _ _ hadm hdim hacyc =>
  fourTransitiveFixedPoint G S hS inferInstance X C hadm hdim hacyc s
    (HasFixedPoints2.fixedSet_nonempty hs hadm hdim hacyc)

/-- If a normal subgroup `N` has fixed points and `G/N` is solvable, `G` has fixed points
(Segev for `G/N` on the acyclic `X^N`). -/
theorem fixedSet_top_of_normal {G : Type} [Group G] [Finite G]
    {C : Set X} [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C)
    (hdim : DimLE C 2) (hacyc : IsAcyclic C) (N : Subgroup G) [N.Normal]
    (hN : (fixedSet N C).Nonempty) (hsolv : Group.IsSolvable (G ⧸ N)) :
    (fixedSet (⊤ : Subgroup G) C).Nonempty := by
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

/-- A group with an index-`2` subgroup satisfying `HasFixedPoints2` satisfies it too. -/
theorem hasFixedPoints2_of_index_two {G : Type} [Group G]
    [Finite G] (K : Subgroup G) (hK2 : K.index = 2) (hK : HasFixedPoints2 K) :
    HasFixedPoints2 G := by
  intro X _ _ C _ _ hadm hdim hacyc
  have : K.Normal := Subgroup.normal_of_index_eq_two hK2
  have hcard : Nat.card (G ⧸ K) = 2 := by rw [← Subgroup.index]; exact hK2
  have : Fact (Nat.Prime (Nat.card (G ⧸ K))) := ⟨hcard ▸ Nat.prime_two⟩
  have : IsCyclic (G ⧸ K) := isCyclic_of_prime_card rfl
  let : CommGroup (G ⧸ K) := IsCyclic.commGroup
  exact fixedSet_top_of_normal hadm hdim hacyc K (HasFixedPoints2.fixedSet_nonempty hK hadm hdim hacyc)
    (Group.isSolvable_of_comm mul_comm)

/-- **[OS02, Prop. E.3], alternating part**: induction on `n` from `A₆` with Cor. E.2. -/
theorem hasFixedPoints2_alternating (h6 : HasFixedPoints2 (alternatingGroup (Fin 6))) :
    ∀ n : ℕ, 6 ≤ n → HasFixedPoints2 (alternatingGroup (Fin n)) := by
  intro n hn
  induction n, hn using Nat.le_induction with
  | base => exact h6
  | succ n hn ih =>
    have := alternatingFourTransitive (n + 1) (by omega)
    refine hasFixedPoints2_of_fourTransitive (S := Fin (n + 1)) (by simp; omega) 0 ?_
    exact hasFixedPoints2_of_mulEquiv ((alternatingGroup.stabilizerMulEquiv (0 : Fin (n + 1))).trans
      (Equiv.altCongrHom (finSuccAboveEquiv (0 : Fin (n + 1))).symm)) ih

/-! ### Mathieu groups -/

/-- In a pretransitive `5`-transitive action, a point stabilizer is `4`-transitive on the
remaining points, and its point stabilizers are two-point stabilizers. -/
theorem hasFixedPoints2_stabilizer_of_fiveTransitive
    {G S : Type} [Group G] [Finite G] [Finite S] [MulAction G S] (hS : 6 ≤ Nat.card S)
    [IsMultiplyPretransitive G S 5] (a b : S) (hab : b ≠ a)
    (h2 : HasFixedPoints2 (stabilizer G a ⊓ stabilizer G b : Subgroup G)) :
    HasFixedPoints2 (stabilizer G a) := by
  have : IsPretransitive G S := by
    rw [← is_one_pretransitive_iff]
    exact isMultiplyPretransitive_of_le (n := 5) (by norm_num) (by omega)
  have : IsMultiplyPretransitive (stabilizer G a) (SubMulAction.ofStabilizer G a) 4 :=
    SubMulAction.ofStabilizer.isMultiplyPretransitive.mp ‹_›
  have hcard : 4 ≤ Nat.card (SubMulAction.ofStabilizer G a) := by
    have := SubMulAction.nat_card_ofStabilizer_eq G a
    omega
  refine hasFixedPoints2_of_fourTransitive hcard
    ⟨b, (SubMulAction.mem_ofStabilizer_iff G a).mpr hab⟩ ?_
  refine hasFixedPoints2_of_mulEquiv ?_ h2
  have hle : stabilizer G a ⊓ stabilizer G b ≤ stabilizer G a := inf_le_left
  refine (MulEquiv.subgroupCongr ?_).trans (Subgroup.subgroupOfEquivOfLe hle)
  ext g
  simp only [Subgroup.mem_subgroupOf, Subgroup.mem_inf, mem_stabilizer_iff]
  constructor
  · intro h
    exact ⟨g.2, congrArg Subtype.val h⟩
  · intro h
    exact Subtype.ext h.2

/-! ### The base case `A₆ ≅ L₂(9)` -/

/-- If `(G, F) ∉ 𝒰` for every separating family, then `G` has a fixed point on every
2-dimensional acyclic complex: otherwise Lemma 1.2 makes `X` an H-universal `(G, F)`-complex for
the separating family `F = {H | X^H ≠ ∅}`. -/
theorem hasFixedPoints2_of_notInU {G : Type} [Group G] [Finite G]
    (hU : ∀ F : Set (Subgroup G), IsSeparatingFamily F → ¬ InU G F) : HasFixedPoints2 G := by
  intro X _ _ C _ _ hadm hdim hacyc
  by_contra hne
  have hfree : FixedPointFree G C := by
    intro x
    by_contra h
    push_neg at h
    exact hne ⟨x, x, fun g _ => h g, rfl⟩
  obtain ⟨hsep, hac⟩ := osLemma12 G X C hadm hdim hacyc hfree
  refine hU _ hsep ⟨X, inferInstance, inferInstance, C, inferInstance, inferInstance, hadm, hdim,
    fun x => ⟨x, x, fun h hh => mem_stabilizer_iff.mp hh, rfl⟩, fun H hH => hac H hH⟩

/-- **`A₆` has fixed points** ([OS02, Prop. E.3], first step): `A₆ ≅ L₂(9)` and `9 ≡ 1 (mod 8)`,
so `(A₆, F) ∉ 𝒰` by Prop. 6.4 (`RankOne.osProp64`, with `L = G`, whose centralizer is the trivial
center). -/
theorem hasFixedPoints2_A6 : HasFixedPoints2 (alternatingGroup (Fin 6)) := by
  refine hasFixedPoints2_of_notInU fun F hF hU => ?_
  obtain ⟨e⟩ := a6PSL29Iso
  have hL : IsPSL2 (⊤ : Subgroup (alternatingGroup (Fin 6))) 3 2 :=
    ⟨Nat.prime_three, ⟨Subgroup.topEquiv.trans e⟩⟩
  have hc : Subgroup.centralizer
      ((⊤ : Subgroup (alternatingGroup (Fin 6))) : Set (alternatingGroup (Fin 6))) = ⊥ := by
    rw [Subgroup.coe_top, Subgroup.centralizer_univ]
    exact alternatingGroup.center_eq_bot (by simp)
  have := ((RankOne.osProp64 _ ⊤ inferInstance hc F hF).1 3 2 (by norm_num) hL).mp hU
  rcases this.2.2 with h | h | h <;> norm_num at h

open TauCeti.Sporadic in
/-- **[OS02, Prop. E.3]**, [S1, 3.6]. `Aₙ` (`n ≥ 6`), `M₁₁` and `M₁₂`
have a fixed point on every 2-dimensional acyclic complex; so do `M₂₃` and `M₂₄`, provided
`M₂₂` does. The Mathieu groups are TauCeti's models (`M₂₃` is the presentation group).

**[OS02, Prop. E.3]**: from the Mathieu facts (`mathieuTransitivity`) and the `A₆` case
(`hasFixedPoints2_A6`, from Prop. 6.4 and `A₆ ≅ L₂(9)`); Cor. E.2 and Segev's theorem are
proved. -/
theorem osPropE3 :
    (∀ n : ℕ, 6 ≤ n → HasFixedPoints2 (alternatingGroup (Fin n))) ∧
    HasFixedPoints2 M11 ∧ HasFixedPoints2 M12 ∧
    (HasFixedPoints2 M22 →
      HasFixedPoints2 TauCeti.SporadicName.M23.Group ∧ HasFixedPoints2 M24) := by
  have h6 := hasFixedPoints2_A6
  obtain ⟨h11, ⟨K, hK2, ⟨eK⟩⟩, h12, ⟨e12⟩, h24, ⟨e23⟩, ⟨e22⟩⟩ := mathieuTransitivity
  have hM11 : HasFixedPoints2 M11 :=
    hasFixedPoints2_of_fourTransitive (S := Fin 11) (by simp) 0
      (hasFixedPoints2_of_index_two K hK2 (hasFixedPoints2_of_mulEquiv eK h6))
  refine ⟨hasFixedPoints2_alternating h6, hM11, ?_, fun h22 => ?_⟩
  · have : IsMultiplyPretransitive M12 (Fin 12) 4 :=
      isMultiplyPretransitive_of_le (n := 5) (by norm_num) (by simp)
    exact hasFixedPoints2_of_fourTransitive (S := Fin 12) (by simp) 0
      (hasFixedPoints2_of_mulEquiv e12 hM11)
  · have hst : HasFixedPoints2 (stabilizer M24 (0 : Fin 24)) :=
      hasFixedPoints2_stabilizer_of_fiveTransitive (by simp) 0 1 (by decide)
        (hasFixedPoints2_of_mulEquiv e22 h22)
    have : IsMultiplyPretransitive M24 (Fin 24) 4 :=
      isMultiplyPretransitive_of_le (n := 5) (by norm_num) (by simp)
    exact ⟨hasFixedPoints2_of_mulEquiv e23.symm hst,
      hasFixedPoints2_of_fourTransitive (S := Fin 24) (by simp) 0 hst⟩

end CDCompact
