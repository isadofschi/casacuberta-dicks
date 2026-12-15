/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Cond2
import CDCompact.OS.S6.U3EvenRep.Defs
import CDCompact.Shared.GroupTheory.Subgroup.Maximal

/-!
# `U3EvenRep.cond2_max`, `U3EvenRep.cond2_slv`

First clause (both families): an element `c ∈ M5` of order `3` lies in a conjugate of `M1`
(`k` even: `3 ∤ |G : M1| = q³ + 1`) or of `M3` (`k` odd: `3 ∤ |G : M3|`, since
`6|G : M3| = q³(q − 1)(q² − q + 1)` and `9 ∤ q² − q + 1`), by Sylow; `M1`, `M3` are solvable
coatoms of even order, hence maximal in `MAX` and in `SLV` (`G` is not solvable).

Second clause:
* `F = MAX`: `1 ≠ H ≤ M5` with `3 ∤ |H|` lies in `M5C`, has order prime to `6q(q²−1)`; for the
  even coatom `M ⊇ H`, L3 (local form `lr_coatom`) gives `3 ∣ |M ∩ N(H)|`, and
  `N(H) = M5`: take `K = M ∩ N(H)`.
* `F = SLV`, all `j = 1`: vacuous — a solvable `M ⊇ H` lies in a coatom, which by
  `rb_coatom_cases` is a conjugate of `M5` (no `M4 j` with `j ≥ 2`), of odd order.

Split off `FiniteSimpleGroups/U3/EvenRep/Cond2.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ}

/-- The first clause of `U3Cond2`, for any family in which the conjugates of `M1`, `M3` are
maximal. -/
lemma rb_cond2_first (S : U3EvenStd G k) (F : Set (Subgroup G))
    (h1 : ∀ g : G, Maximal (· ∈ F) (conjugateBy g S.M1)) (h3 : ∀ g : G, Maximal (· ∈ F) (conjugateBy g S.M3)) :
    ∃ c ∈ S.M5, orderOf c = 3 ∧ ∃ M, Maximal (· ∈ F) M ∧ Even (Nat.card M) ∧ c ∈ M := by
  obtain ⟨c, hc, hc3, g, hg | hg⟩ := rb_three_mem S
  · exact ⟨c, hc, hc3, _, h1 g, by rw [card_conjugateBy]; exact even_card_M1 S, hg⟩
  · exact ⟨c, hc, hc3, _, h3 g, by rw [card_conjugateBy]; exact even_card_M3 S, hg⟩

/-- **`U3EvenRep.cond2_max`** (recursion L3). -/
theorem cond2_max_of (S : U3EvenStd G k) :
    U3Cond2 S.M5 {H : Subgroup G | H ≠ ⊤} := by
  have := std_finite S
  refine ⟨rb_cond2_first S _
    (fun g => Subgroup.maximal_ne_top_iff.mpr (isCoatom_mapE.mpr S.M1_coatom))
    (fun g => Subgroup.maximal_ne_top_iff.mpr (isCoatom_mapE.mpr S.M3_coatom)), ?_⟩
  rintro H hH5 hH h3 ⟨M, hMmax, hMeven, hHM⟩
  have hM : IsCoatom M := Subgroup.maximal_ne_top_iff.mp hMmax
  have hHC := rb_le_of_index_three S.M5C_le S.M5C_normal (card_M5_eq S) hH5 h3
  have hc : Nat.Coprime (Nat.card H) (l3n k) :=
    (rb_coprime_M5C S).coprime_dvd_left (Subgroup.card_dvd_of_le hHC)
  have hLR := lr_coatom S hM hHM hH hc
  have hN := S.M5_normalizer H hHC hH
  exact ⟨M ⊓ Subgroup.normalizer (H : Set G), le_inf hHM Subgroup.le_normalizer, by rw [hN]; exact inf_le_right, hLR.1,
    M, hMmax, hMeven, inf_le_left⟩

/-- **`U3EvenRep.cond2_slv`**. -/
theorem cond2_slv_of (S : U3EvenStd G k) (hall : ∀ j, IsU3SubIndex k j → j = 1) :
    U3Cond2 S.M5 {H : Subgroup G | Group.IsSolvable H} := by
  have := std_finite S
  refine ⟨rb_cond2_first S _
    (fun g => rb_maximal_solvable S (isCoatom_mapE.mpr S.M1_coatom)
      (isSolvable_mapE.mpr S.M1_solvable))
    (fun g => rb_maximal_solvable S (isCoatom_mapE.mpr S.M3_coatom)
      (isSolvable_mapE.mpr S.M3_solvable)), ?_⟩
  rintro H hH5 hH h3 ⟨M, hMmax, hMeven, hHM⟩
  exfalso
  have hMtop : M ≠ ⊤ := by
    rintro rfl
    have : Group.IsSolvable (⊤ : Subgroup G) := hMmax.1
    exact rb_not_solvable S (Group.isSolvable_of_surjective
      (f := (Subgroup.topEquiv (G := G)).toMonoidHom) (Subgroup.topEquiv (G := G)).surjective)
  obtain ⟨C, hC, hMC⟩ := (eq_top_or_exists_le_coatom M).resolve_left hMtop
  have hHC := rb_le_of_index_three S.M5C_le S.M5C_normal (card_M5_eq S) hH5 h3
  have hc : Nat.Coprime (Nat.card H) (l3n k) :=
    (rb_coprime_M5C S).coprime_dvd_left (Subgroup.card_dvd_of_le hHC)
  rcases rb_coatom_cases S hC (hHM.trans hMC) hH hc with ⟨g, rfl⟩ | ⟨j, hj, h2, -⟩
  · have h2 : 2 ∣ Nat.card (conjugateBy g S.M5) :=
      (even_iff_two_dvd.mp hMeven).trans (Subgroup.card_dvd_of_le hMC)
    rw [card_conjugateBy] at h2
    exact (Nat.not_even_iff_odd.mpr (odd_card_M5 S)) (even_iff_two_dvd.mpr h2)
  · have := hall j hj; omega

end CDCompact.U3EvenRep
