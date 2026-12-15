/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import Mathlib
import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

/-!
# Data: sporadic groups and the Tits group ([OS02, §7])

The group-theoretic data used in [OS02, Lemma 7.1, Prop. 7.2]:

* `IsRegularBasis`, `PBasisData G`: regular `(A, B)`-bases and `p`-bases ([A2, §28]; [OS02, §7]);
* `FourSubgroupData G`: four subgroups with no witness-free simple quotient whose triple
  intersections generate `G` ([AS, (6.1)], [OS02, Prop. E.1]);
* no sporadic four-subgroup family is a hypothesis: the families for the Monster, `Fi₂₄'` and `B` are
  `MonsterM.fourSubgroupData`, `Fi24.fourSubgroupData`, `BabyM.fourSubgroupData` (model-free
  Coxeter-parabolic families);
  `TitsGroup`: TauCeti's carrier of `²F₄(2)'` (its family is proved,
  `Tits.fourSubgroupData` in `Sporadic/Tits/TitsFour.lean`, so the Tits group is no hypothesis).

The parts phrased with [OS02] notions (`IsOSInductiveFamily`, `SporadicTable5Data` of
[OS02, Table 5]) are in `OS/S7/SporadicData.lean`.
-/

open TauCeti
open scoped MatrixGroups

namespace CDCompact

variable {G : Type} [Group G]

/-! ### Regular bases and `p`-bases ([A2, §28]) -/

/-- `G_J = ⋂_{j ∈ J} G_j` (`G_∅ = G`). -/
def basisInter {n : ℕ} (Ks : Fin n → Subgroup G) (J : Set (Fin n)) : Subgroup G :=
  ⨅ j ∈ J, Ks j

/-- **Regular `(A, B)`-basis** ([A2, §28], as repeated in [OS02, §7]), for `A ≤ G` acting by
conjugation (the case `A ≤ Inn(G)` used in [OS02, Lemma 7.1]): `B` is `A`-invariant, contained in
every `G_i`, and
1. every subgroup `H ⊇ B` is `A`-conjugate to `G_J` for a unique `J`;
2. if `a(G_K) ⊆ G_J` (`a ∈ A`) then `G_K ⊆ G_J` and `a(G_K) = a'(G_K)` for some `a' ∈ N_A(G_J)`. -/
structure IsRegularBasis {n : ℕ} (A B : Subgroup G) (Ks : Fin n → Subgroup G) : Prop where
  invariant : ∀ a ∈ A, B.map (MulAut.conj a).toMonoidHom = B
  le : ∀ i, B ≤ Ks i
  orbit : ∀ H : Subgroup G, B ≤ H →
    ∃! J : Set (Fin n), ∃ a ∈ A, H = (basisInter Ks J).map (MulAut.conj a).toMonoidHom
  conj : ∀ (J K : Set (Fin n)), ∀ a ∈ A,
    (basisInter Ks K).map (MulAut.conj a).toMonoidHom ≤ basisInter Ks J →
    basisInter Ks K ≤ basisInter Ks J ∧
      ∃ a' ∈ A, (basisInter Ks J).map (MulAut.conj a').toMonoidHom = basisInter Ks J ∧
        (basisInter Ks K).map (MulAut.conj a').toMonoidHom =
          (basisInter Ks K).map (MulAut.conj a).toMonoidHom

/-- **A `p`-basis with three members in `F`** ([A2, §28, Thm. 1, pp. 7–36], [OS02, proof of
Prop. 7.2]). A `p`-basis is a regular `(N_G(B), B)`-basis for some `B` containing a Sylow
`p`-subgroup `T`, `p ∣ |G|`. (In [A2] it must also contain representatives of all maximal
subgroups containing `T`; this is not used in [OS02, Lemma 7.1] and is omitted.) Three distinct
members `G_r, G_s, G_t` are proper and none of their quotients is witness-free simple, hence
they lie in every `IsOSInductiveFamily` (`PBasisData.mem`; [OS02]: "at least three elements
already known not to have fixed point free actions"). -/
structure PBasisData (G : Type) [Group G] where
  p : ℕ
  prime : p.Prime
  dvd_card : p ∣ Nat.card G
  n : ℕ
  Ks : Fin n → Subgroup G
  B : Subgroup G
  T : Sylow p G
  T_le : (T : Subgroup G) ≤ B
  regular : IsRegularBasis (Subgroup.normalizer (B : Set G)) B Ks
  r : Fin n
  s : Fin n
  t : Fin n
  r_ne_s : r ≠ s
  r_ne_t : r ≠ t
  s_ne_t : s ≠ t
  /-- `K_r ≠ G`. -/
  ne_top_r : Ks r ≠ ⊤
  /-- `K_s ≠ G`. -/
  ne_top_s : Ks s ≠ ⊤
  /-- `K_t ≠ G`. -/
  ne_top_t : Ks t ≠ ⊤
  /-- No quotient of `K_r` is witness-free simple ([OS02, p. 49]; [A2]). -/
  noWitnessFreeQuotient_r :
    ∀ (N : Subgroup (Ks r)) [N.Normal], ¬ IsWitnessFreeSimple (Ks r ⧸ N)
  /-- No quotient of `K_s` is witness-free simple ([OS02, p. 49]; [A2]). -/
  noWitnessFreeQuotient_s :
    ∀ (N : Subgroup (Ks s)) [N.Normal], ¬ IsWitnessFreeSimple (Ks s ⧸ N)
  /-- No quotient of `K_t` is witness-free simple ([OS02, p. 49]; [A2]). -/
  noWitnessFreeQuotient_t :
    ∀ (N : Subgroup (Ks t)) [N.Normal], ¬ IsWitnessFreeSimple (Ks t ⧸ N)
  /-- **`B ⊇ N_G(T)`** (the Borel-type normalizer condition of [A2]'s `p`-bases).
  Since `B ≤ K_{rst}`, it makes `K_{rst}` self-normalizing and each `K_i`
  the only `G`-conjugate of itself containing `T`, which yields the non-conjugacy
  `K_s, K_t ≁ K_r` used in [OS02, Prop. 5.4]. It also forces
  `N_G(B) = B`, so that every member is a maximal subgroup of `G` containing `N_G(T)`.
  The group `Suz` is treated with a four-subgroup family instead of a `p`-basis. -/
  normalizer_le : Subgroup.normalizer ((T : Subgroup G) : Set G) ≤ B
  /-- **The index inequality (1) of [OS02, Lemma 7.1]** for `r, s, t`,
  `1/[K_rs : K_rst] + 1/[K_rt : K_rst] + 1/[K_st : K_rst] ≤ 1`
  (see [Atl], [A2], [OS02, Table 6]). -/
  index_ineq : ((1 : ℚ) / (Ks r ⊓ Ks s ⊓ Ks t).relIndex (Ks r ⊓ Ks s) +
    1 / (Ks r ⊓ Ks s ⊓ Ks t).relIndex (Ks r ⊓ Ks t) +
    1 / (Ks r ⊓ Ks s ⊓ Ks t).relIndex (Ks s ⊓ Ks t)) ≤ 1

/-! ### Carriers -/

/-- The TauCeti index of the Tits group `²F₄(2)'`. -/
def titsIndex : ValidLieTypeIndex := ⟨.tits, by simp⟩

/-- The TauCeti carrier of the Tits group `²F₄(2)'`. -/
abbrev TitsGroup : Type := titsIndex.Group

end CDCompact
