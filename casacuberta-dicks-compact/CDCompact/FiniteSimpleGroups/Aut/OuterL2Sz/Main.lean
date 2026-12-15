/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.GroupTheory.OuterAutomorphism
import CDCompact.FiniteSimpleGroups.Aut.OuterL2Sz.SzTwo
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoAllFields
import CFSG.LieType.Suzuki.SuzukiOuterCyclic
import CFSG.LocalAnalysis.GLTheoremA.CatA.T1428SuzukiGroupEq

/-!
# `outerSolvableL2Sz`

`outerSolvableL2Sz`: for `L ⊴ G` with `C_G(L) = 1` and
`L ≅ L₂(p^k)` or `L ≅ Sz(2^(2n+1))`, `G/L` is solvable.

* `G/L ↪ Out(L)` (`Subgroup.isSolvable_quotient_of_centralizer_eq_bot`).
* `L₂(q)`, any finite field (including `q = 2, 3`): Axiom's
  `CatalogueSchreierLinearTwo.outer_solvable_of_equiv` (`Out(PSL₂(K)) ≅ PΓL₂(K)/PSL₂(K)`,
  second derived subgroup trivial).
* `Sz(2^(2n+1))`, `n ≥ 1`: Axiom's `suzukiGroup_outer_isCyclic_card_dvd` (`Out` cyclic of order
  dividing `2n+1`), transported to TauCeti's `suzukiGroup n` along
  `blueprint_suzukiGroup_eq_tauCeti` (`outer_suzuki_isCyclic_card_dvd`).
* `Sz(2)` (`n = 0`, allowed by the statement): `Aut(Sz(2))` is solvable (`SzTwo`).
-/

namespace CDCompact.OuterL2Sz

open CFSG.ComponentClassification.OuterAutomorphisms
open scoped MatrixGroups

/-- **`Out(Sz(2^(2n+1)))` is cyclic of order dividing `2n+1`** (`n ≥ 1`), for any group `L`
isomorphic to TauCeti's `suzukiGroup n`. `Outer L = MulAut L ⧸ inner L` is Axiom's notion
(`CFSG.ComponentClassification.OuterAutomorphisms.Outer`). Source: Axiom
`CFSG.LieType.Suzuki.suzukiGroup_outer_isCyclic_card_dvd` (Suzuki's model over a field of order
`2^(2n+1)`), transported along `blueprint_suzukiGroup_eq_tauCeti`. (Equality `|Out| = 2n+1`
follows once the field automorphisms are shown to be outer; input for `autPrimeIndexL2Sz`.) -/
theorem outer_suzuki_isCyclic_card_dvd {n : ℕ} (hn : 1 ≤ n) {L : Type*} [Group L]
    (e : L ≃* TauCeti.suzukiGroup n) :
    IsCyclic (Outer L) ∧ Nat.card (Outer L) ∣ 2 * n + 1 := by
  have hK : Nat.card (GaloisField 2 (2 * n + 1)) = 2 ^ (2 * n + 1) :=
    GaloisField.card 2 _ (by omega)
  have h := CFSG.LieType.Suzuki.suzukiGroup_outer_isCyclic_card_dvd
    (a := n) (K := GaloisField 2 (2 * n + 1)) hn hK
  let e' : L ≃* CFSG.Blueprint.suzukiGroup n (GaloisField 2 (2 * n + 1)) :=
    e.trans (MulEquiv.subgroupCongr
      (CFSG.LocalAnalysis.GLTheoremA.blueprint_suzukiGroup_eq_tauCeti n).symm)
  exact CFSG.LieType.Suzuki.isCyclic_card_dvd_of_injective h (equivalence e').toMonoidHom
    (equivalence e').injective

/-- `Out(Sz(2^(2n+1)))` (`n ≥ 1`) is solvable. -/
theorem outer_suzuki_isSolvable {n : ℕ} (hn : 1 ≤ n) {L : Type*} [Group L]
    (e : L ≃* TauCeti.suzukiGroup n) : Group.IsSolvable (Outer L) :=
  haveI := (outer_suzuki_isCyclic_card_dvd hn e).1
  Group.isSolvable_of_comm fun a b => (IsCyclic.commGroup (α := Outer L)).mul_comm a b

/-- **Part (i) of `RankOne.autAlmostSimpleL2Sz`**: for `L ⊴ G` with `C_G(L) = 1` and
`L ≅ L₂(p^k)` or `Sz(2^(2n+1))`, `G/L` is solvable. -/
theorem outerSolvableL2Sz :
    ∀ (G : Type) [Group G] [Finite G] (L : Subgroup G) [L.Normal],
      Subgroup.centralizer (L : Set G) = ⊥ →
      ((∃ p k : ℕ, 1 ≤ k ∧ IsPSL2 L p k) ∨ (∃ n : ℕ, IsSuzuki L n) →
        Group.IsSolvable (G ⧸ L)) := by
  intro G _ _ L _ hc h
  rcases h with ⟨p, k, -, hp, ⟨e⟩⟩ | ⟨n, ⟨e⟩⟩
  · have := Fact.mk hp
    exact Subgroup.isSolvable_quotient_of_centralizer_eq_bot L hc
      (CFSG.ComponentClassification.CatalogueSchreierLinearTwo.outer_solvable_of_equiv
        (GaloisField p k) e)
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · have := mulAut_suzukiGroup_zero_isSolvable
      exact Subgroup.isSolvable_quotient_of_centralizer_eq_bot_of_mulAut L hc
        (Group.isSolvable_of_isSolvable_injective
          (f := (MulAut.congr e).toMonoidHom) (MulAut.congr e).injective)
    · exact Subgroup.isSolvable_quotient_of_centralizer_eq_bot L hc (outer_suzuki_isSolvable hn e)

end CDCompact.OuterL2Sz
